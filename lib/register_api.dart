import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:http/http.dart'as http;

class RegisterApi extends StatefulWidget {
  const RegisterApi({super.key});

  @override
  State<RegisterApi> createState() => _RegisterApiState();
}

class _RegisterApiState extends State<RegisterApi> {
  TextEditingController namecontroller=TextEditingController();
  TextEditingController emailcontroller=TextEditingController();
  TextEditingController passwordcontroller=TextEditingController();

  register() async {
    setState(() {
      isloading = true;
    });

    try {
      String link = "https://etalk.mtai.live/api/user/register"; // Added https:

      // Response ko variable me store karein
      var response = await http.post(
        Uri.parse(link),
        body: {
          "name": namecontroller.text,
          "email": emailcontroller.text,
          "password": passwordcontroller.text,
          'confirmpassword': passwordcontroller.text,
          'fcm_token': 'fcm_token'
        },
      );

      // Status code check karein
      if (response.statusCode == 200 || response.statusCode == 201) {
        var data = jsonDecode(response.body);
        print("Success: ${data.toString()}");

        // Success hone par loading khatam
        setState(() {
          isloading = false;
        });

        // Yahan aap Navigation ya Success message dikha sakte hain
      } else {
        // Agar server error de (e.g. 400 ya 500)
        setState(() {
          isloading = false;
        });
        print("Server Error: ${response.statusCode}");
      }

    } catch (e) {
      setState(() {
        isloading = false;
      });
      print("Exception caught: $e");
    }
  }

  bool isloading=false;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(children: [
        TextFormField(controller: namecontroller,),
        TextFormField(controller: emailcontroller,),
        TextFormField(controller: passwordcontroller,),
        TextButton(onPressed: (){
          register();
        }, child: Text("Register")),
      ],),
    );
  }
}
