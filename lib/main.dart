import 'package:flutter/material.dart';

void main() => runApp(MaterialApp(home: BMI()));

class BMI extends StatefulWidget {
  @override
  _BMIState createState() => _BMIState();
}

class _BMIState extends State<BMI> {
  final h = TextEditingController(), w = TextEditingController();
  double bmi = 0;
  String msg = "";

  calc() {
    final height = double.tryParse(h.text) ?? 0;
    final weight = double.tryParse(w.text) ?? 0;
    if (height > 0 && weight > 0) {
      bmi = weight / ((height / 100) * (height / 100));
      msg = bmi < 18.5
          ? "Underweight"
          : bmi < 25
          ? "Normal Weight"
          : bmi < 30
          ? "Overweight"
          : "Obese";
      setState(() {});
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("BMI Calculator")),
      body: Padding(
        padding: EdgeInsets.all(20),
        child: Column(
          children: [
            TextField(
              controller: h,
              decoration: InputDecoration(labelText: "Height (cm)"),
            ),
            TextField(
              controller: w,
              decoration: InputDecoration(labelText: "Weight (kg)"),
            ),
            SizedBox(height: 20),
            ElevatedButton(onPressed: calc, child: Text("Calculate")),
            SizedBox(height: 20),
            Text(
              "BMI: ${bmi.toStringAsFixed(2)}",
              style: TextStyle(fontSize: 22),
            ),
            Text(msg, style: TextStyle(fontSize: 20)),
          ],
        ),
      ),
    );
  }
}
