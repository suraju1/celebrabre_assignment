import 'package:flutter/material.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  bool isDarkMode = false;

  String text = "text to edit me !";
  bool isEditing = false;
  final controller = TextEditingController();

  double posX = 100;
  double posY = 100;

  double fontSize = 24;
  FontWeight fontWeight = FontWeight.normal;
  FontStyle fontStyle = FontStyle.normal;

  List<String> history = [];
  int currentIndex = -1;

  void toggleFontWeight() {
    setState(() {
      fontWeight = fontWeight == FontWeight.normal
          ? FontWeight.bold
          : FontWeight.normal;
    });
  }

  void toggleFontStyle() {
    setState(() {
      fontStyle = fontStyle == FontStyle.normal
          ? FontStyle.italic
          : FontStyle.normal;
    });
  }

  void saveText(String newText) {
    if (currentIndex == -1 || newText != history[currentIndex]) {
      history = history.sublist(0, currentIndex + 1);
      history.add(newText);
      currentIndex = history.length - 1;
    }
  }

  void showPrevious() {
    if (currentIndex > 0) {
      setState(() {
        currentIndex--;
        text = history[currentIndex];
      });
    }
  }

  void showNext() {
    if (currentIndex < history.length - 1) {
      setState(() {
        currentIndex++;
        text = history[currentIndex];
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData.light(),
      darkTheme: ThemeData.dark(),
      themeMode: isDarkMode ? ThemeMode.dark : ThemeMode.light,
      home: Scaffold(
        body: Stack(
          children: [
            GestureDetector(
              onTap: () {
                if (!isEditing) {
                  setState(() {
                    isEditing = true;
                    controller.text = text;
                  });
                }
              },
            ),

            Positioned(
              left: posX,
              top: posY,
              child: GestureDetector(
                onPanUpdate: (details) {
                  setState(() {
                    posX += details.delta.dx;
                    posY += details.delta.dy;
                  });
                },
                onTap: () {
                  setState(() {
                    isEditing = true;
                    controller.text = text;
                  });
                },
                child: isEditing
                    ? SizedBox(
                        width: 200,
                        child: TextField(
                          controller: controller,
                          autofocus: true,
                          onSubmitted: (value) {
                            setState(() {
                              text = value;
                              isEditing = false;
                            });
                            saveText(value);
                          },
                        ),
                      )
                    : Text(
                        text,
                        style: TextStyle(
                          fontSize: fontSize,
                          fontWeight: fontWeight,
                          fontStyle: fontStyle,
                        ),
                      ),
              ),
            ),

            Positioned(
              top: 40,
              left: 40,
              child: Row(
                children: [
                  IconButton(
                    onPressed: showPrevious,
                    icon: const Icon(Icons.undo, size: 50),
                  ),
                  const SizedBox(width: 20),
                  IconButton(
                    onPressed: showNext,
                    icon: const Icon(Icons.redo, size: 50),
                  ),

                  const SizedBox(width: 140),
                  IconButton(
                    onPressed: () {
                      setState(() {
                        isDarkMode = !isDarkMode;
                      });
                    },
                    icon: Icon(isDarkMode ? Icons.light_mode : Icons.dark_mode),
                  ),
                ],
              ),
            ),

            Positioned(
              bottom: 40,
              left: 0,
              right: 0,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  ElevatedButton(
                    style: ElevatedButton.styleFrom(backgroundColor: Colors.blue),
                    onPressed: toggleFontWeight,
                    child: Text(
                      fontWeight == FontWeight.bold
                          ? "Font: Bold"
                          : "Font: Normal",style: TextStyle(color: Colors.white),
                    ),
                  ),
                  ElevatedButton(
                    style: ElevatedButton.styleFrom(backgroundColor: Colors.blue),
                    onPressed: toggleFontStyle,
                    child: Text(
                      fontStyle == FontStyle.italic
                          ? "Style: Italic"
                          : "Style: Normal",style: TextStyle(color: Colors.white),
                    ),
                  ),
                ],
              ),
            ),

            Positioned(
              right: 20,
              top: 300,
              bottom: 300,
              child: RotatedBox(
                quarterTurns: -1,
                child: Slider(
                  thumbColor: Colors.blueAccent,
                  activeColor: Colors.blue,
                  value: fontSize,
                  min: 10,
                  max: 50,
                  divisions: 20,
                 // label: "Font Size: ${fontSize.toInt()}",
                  onChanged: (value) {
                    setState(() {
                      fontSize = value;
                    });
                  },
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
