import 'package:flutter/material.dart';

class ProfilPage extends StatelessWidget {
  const ProfilPage({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(20),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          const SizedBox(height: 20),

          // 🧑‍💻 Photo de profil
          const CircleAvatar(
            radius: 60,
            backgroundImage: AssetImage(
              'assets/profile.jpg',
            ), // ✔ tu changeras l’image
          ),

          const SizedBox(height: 20),

          // Nom d’utilisateur
          const Text(
            "WASSIM ",
            style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
          ),

          const SizedBox(height: 5),

          // Petit rôle / description
          const Text("Développeur ", style: TextStyle(fontSize: 16)),

          const SizedBox(height: 30),

          // 📌 Infos principales
          _buildInfoCard(
            icon: Icons.email,
            title: "Email",
            value: "wassimb@gmail.com",
          ),
          const SizedBox(height: 15),

          _buildInfoCard(
            icon: Icons.phone_android,
            title: "Téléphone",
            value: "+212 687830696",
          ),
          const SizedBox(height: 15),

          _buildInfoCard(
            icon: Icons.location_on,
            title: "Adresse",
            value: "Casablanca - Maroc",
          ),
          const SizedBox(height: 15),
        ],
      ),
    );
  }

  // 👇 Widget custom pour afficher les infos proprement
  static Widget _buildInfoCard({
    required IconData icon,
    required String title,
    required String value,
  }) {
    return Container(
      padding: const EdgeInsets.all(15),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(15),
        boxShadow: const [
          BoxShadow(color: Colors.black12, blurRadius: 6, offset: Offset(0, 3)),
        ],
      ),
      child: Row(
        children: [
          Icon(icon, size: 30, color: Colors.blueGrey),
          const SizedBox(width: 15),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(fontSize: 14, color: Colors.grey),
                ),
                const SizedBox(height: 3),
                Text(
                  value,
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
