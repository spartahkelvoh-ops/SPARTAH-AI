import 'package:flutter/material.dart';
void main() { runApp(SpartahApp()); }
class SpartahApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(title: 'Spartah AI', home: HomePage());
  }
}
class HomePage extends StatefulWidget {
  @override
  _HomePageState createState() => _HomePageState();
}
class _HomePageState extends State<HomePage> {
  final c = TextEditingController();
  String r = 'Type a message, I check Real or Fake';
  void check() {
    String t = c.text.toLowerCase();
    if (t.isEmpty) { setState(() { r = 'Type something first'; }); return; }
    if (t.contains('win') || t.contains('free') || t.contains('click') || t.contains('send money') || t.contains('mpesa')) {
      setState(() { r = 'FAKE - Scam signs found. Do NOT send money.'; });
    } else if (t.contains('hello') || t.contains('hi')) {
      setState(() { r = 'REAL - Looks safe. Hi, I am Spartah AI.'; });
    } else {
      setState(() { r = 'REAL - No scam signs. Be careful still.'; });
    }
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('SPARTAH AI - Real or Fake We Know')),
      body: Padding(padding: EdgeInsets.all(16), child: Column(children: [
        TextField(controller: c, decoration: InputDecoration(hintText: 'Paste message here...', border: OutlineInputBorder())),
        SizedBox(height: 12),
        ElevatedButton(onPressed: check, child: Text('CHECK NOW')),
        SizedBox(height: 20),
        Text(r, style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
      ])),
    );
  }
}
