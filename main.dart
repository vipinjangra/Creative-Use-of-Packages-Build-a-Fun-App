import 'package:flutter/material.dart';
import 'dart:convert';
import 'package:http/http.dart' as http;

void main() {
  runApp(DogApp());
}

class DogApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: "Random Dog App",
      home: DogHomePage(),
    );
  }
}

class DogHomePage extends StatefulWidget {
  @override
  _DogHomePageState createState() => _DogHomePageState();
}

class _DogHomePageState extends State<DogHomePage> {

  String imageUrl = "";

  // Fetch random dog image from API
  Future<void> fetchDogImage() async {

    final response = await http.get(
      Uri.parse("https://dog.ceo/api/breeds/image/random"),
    );

    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);

      setState(() {
        imageUrl = data["message"];
      });
    }
  }

  @override
  void initState() {
    super.initState();
    fetchDogImage();
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      appBar: AppBar(
        title: Text("Random Dog Generator 🐶"),
      ),

      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [

            imageUrl == ""
                ? CircularProgressIndicator()
                : ClipRRect(
              borderRadius: BorderRadius.circular(15),
              child: Image.network(
                imageUrl,
                height: 300,
                width: 300,
                fit: BoxFit.cover,
              ),
            ),

            SizedBox(height: 20),

            ElevatedButton(
              onPressed: fetchDogImage,
              child: Text("Show Another Dog"),
            )
          ],
        ),
      ),
    );
  }
}
