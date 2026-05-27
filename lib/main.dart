import 'package:flutter/material.dart';
import 'color_circle.dart';
import 'color_value_changer.dart';

void main() {
  runApp(const ColorMixerApp());
}

class ColorMixerApp extends StatelessWidget {
  const ColorMixerApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'RGB Color Mixer',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.deepPurple,
        ),
      ),
      home: const ColorMixerScreen(),
    );
  }
}

class ColorMixerScreen extends StatefulWidget {
  const ColorMixerScreen({super.key});

  @override
  State<ColorMixerScreen> createState() => _ColorMixerScreenState();
}

class _ColorMixerScreenState extends State<ColorMixerScreen> {
  double redValue = 120;
  double greenValue = 80;
  double blueValue = 200;

  @override
  Widget build(BuildContext context) {
    Color selectedColor = Color.fromRGBO(
      redValue.toInt(),
      greenValue.toInt(),
      blueValue.toInt(),
      1,
    );

    return Scaffold(
      appBar: AppBar(
        title: const Text('RGB Color Mixer'),
        centerTitle: true,
        backgroundColor: selectedColor,
        foregroundColor: Colors.white,
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Column(
            children: [
              const SizedBox(height: 20),

              const Text(
                'Create Your Own Color',
                style: TextStyle(
                  fontSize: 26,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 10),

              const Text(
                'Adjust the RGB sliders below to mix a color.',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 16,
                  color: Colors.grey,
                ),
              ),

              const SizedBox(height: 30),

              ColorCircle(color: selectedColor),

              const SizedBox(height: 30),

              Card(
                elevation: 3,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(18),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(18),
                  child: Column(
                    children: [
                      ColorValueChanger(
                        label: 'Red',
                        value: redValue,
                        activeColor: Colors.red,
                        onChanged: (newValue) {
                          setState(() {
                            redValue = newValue;
                          });
                        },
                      ),

                      ColorValueChanger(
                        label: 'Green',
                        value: greenValue,
                        activeColor: Colors.green,
                        onChanged: (newValue) {
                          setState(() {
                            greenValue = newValue;
                          });
                        },
                      ),

                      ColorValueChanger(
                        label: 'Blue',
                        value: blueValue,
                        activeColor: Colors.blue,
                        onChanged: (newValue) {
                          setState(() {
                            blueValue = newValue;
                          });
                        },
                      ),
                    ],
                  ),
                ),
              ),

              const SizedBox(height: 25),

              Container(
                padding: const EdgeInsets.all(15),
                decoration: BoxDecoration(
                  color: Colors.grey.shade100,
                  borderRadius: BorderRadius.circular(15),
                  border: Border.all(color: Colors.grey.shade300),
                ),
                child: Text(
                  'RGB(${redValue.toInt()}, ${greenValue.toInt()}, ${blueValue.toInt()})',
                  style: const TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
