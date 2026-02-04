import 'package:flutter/material.dart';

class AddMembersPage extends StatefulWidget {
  const AddMembersPage({super.key});

  @override
  State<AddMembersPage> createState() => _AddMembersPageState();
}

class _AddMembersPageState extends State<AddMembersPage> {
  final TextEditingController countController = TextEditingController();
  final TextEditingController memberController = TextEditingController();

  final List<String> members = [];
  int? maxMembers;
  String? errorText;

  void setMemberCount() {
    int? count = int.tryParse(countController.text);
    if (count == null || count <= 0) {
      setState(() => errorText = "Enter valid member count");
      return;
    }
    setState(() {
      maxMembers = count;
      members.clear();
      errorText = null;
    });
  }

  void addMember() {
    String name = memberController.text.trim();

    if (maxMembers == null) {
      setState(() => errorText = "Set member count first");
      return;
    }

    if (members.length >= maxMembers!) {
      setState(() => errorText = "❌ Member limit reached");
      return;
    }

    if (name.isEmpty) {
      setState(() => errorText = "Name cannot be empty");
      return;
    }

    if (members.contains(name)) {
      setState(() => errorText = "❌ Member already exists");
      return;
    }

    setState(() {
      members.add(name);
      memberController.clear();
      errorText = null;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Team Members")),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            TextField(
              controller: countController,
              keyboardType: TextInputType.number,
              decoration: InputDecoration(
                labelText: "Number of Members",
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
            ),
            const SizedBox(height: 10),

            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: setMemberCount,
                child: const Text("Set Members"),
              ),
            ),

            if (maxMembers != null)
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 10),
                child: Text(
                  "Added: ${members.length} / $maxMembers",
                  style: const TextStyle(fontWeight: FontWeight.bold),
                ),
              ),

            const Divider(height: 30),

            TextField(
              controller: memberController,
              decoration: InputDecoration(
                labelText: "Member Name",
                errorText: errorText,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
            ),
            const SizedBox(height: 10),

            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: addMember,
                child: const Text("Add Member"),
              ),
            ),

            const SizedBox(height: 20),
            const Text("Team List",
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),

            Expanded(
              child: ListView.builder(
                itemCount: members.length,
                itemBuilder: (context, index) {
                  return ListTile(
                    leading: const Icon(Icons.person),
                    title: Text(members[index]),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
