
import 'package:flutter/material.dart';

void main() {
  runApp(const PerfilStiven());
}

class PerfilStiven extends StatelessWidget {
  const PerfilStiven({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Perfil de Stiven',

      home: Scaffold(
        backgroundColor: const Color(0xFFE8F4F0),

        // Barra superior
        appBar: AppBar(
          backgroundColor: const Color(0xFF164B45),
          foregroundColor: Colors.white,
          centerTitle: true,
          leading: const Icon(Icons.badge),
          title: const Text(
            'Mi perfil estudiantil',
            style: TextStyle(fontSize: 18),
          ),
        ),

        // Contenido principal
        body: Center(
          child: Padding(
            padding: const EdgeInsets.all(8),

            // Tarjeta de perfil
            child: Container(
              constraints: const BoxConstraints(maxWidth: 390),
              padding: const EdgeInsets.all(12),

              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(16),
                border: Border.all(
                  color: const Color(0xFFC5DDD5),
                ),
                boxShadow: const [
                  BoxShadow(
                    color: Colors.black12,
                    blurRadius: 8,
                    offset: Offset(0, 3),
                  ),
                ],
              ),

              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [

                  // Encabezado con elementos superpuestos
                  Stack(
                    alignment: Alignment.topCenter,
                    children: [

                      Container(
                        width: double.infinity,
                        height: 70,
                        alignment: Alignment.topCenter,
                        padding: const EdgeInsets.only(top: 10),

                        decoration: BoxDecoration(
                          color: const Color(0xFF259486),
                          borderRadius: BorderRadius.circular(10),
                        ),

                        child: const Text(
                          'TECNOLOGÍA E INNOVACIÓN',
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 12,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),

                      // Icono tecnológico superpuesto
                      Padding(
                        padding: const EdgeInsets.only(top: 34),
                        child: Container(
                          width: 62,
                          height: 62,

                          decoration: BoxDecoration(
                            color: const Color(0xFF164B45),
                            borderRadius: BorderRadius.circular(14),
                            border: Border.all(
                              color: Colors.white,
                              width: 3,
                            ),
                          ),

                          child: const Icon(
                            Icons.laptop_mac,
                            size: 36,
                            color: Colors.white,
                          ),
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 8),

                  // Nombre completo del estudiante
                  const Text(
                    'Stiven Joseph Vallejo Ruales',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 21,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF164B45),
                    ),
                  ),

                  const SizedBox(height: 5),

                  // Carrera
                  const Text(
                    'Desarrollo de Software',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w500,
                      color: Color(0xFF259486),
                    ),
                  ),

                  const SizedBox(height: 6),

                  // Nivel académico
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 5,
                    ),

                    decoration: BoxDecoration(
                      color: const Color(0xFFE8F4F0),
                      borderRadius: BorderRadius.circular(8),
                    ),

                    child: const Text(
                      'Estudiante de nivel superior',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 11,
                        color: Color(0xFF164B45),
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ),

                  const SizedBox(height: 8),

                  // Descripción personal
                  const Padding(
                    padding: EdgeInsets.symmetric(horizontal: 4),
                    child: Text(
                      'Me interesa la tecnología y la creación de '
                      'soluciones informáticas. Mi objetivo es mejorar '
                      'mis habilidades en programación y desarrollo '
                      'de aplicaciones.',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 13,
                        height: 1.3,
                        color: Colors.black87,
                      ),
                    ),
                  ),

                  const SizedBox(height: 10),

                  // Fila de indicadores informativos
                  Row(
                    children: [

                      Expanded(
                        child: bloqueInformativo(
                          Icons.phone_android,
                          'Móvil',
                          'Desarrollo',
                        ),
                      ),

                      const SizedBox(width: 6),

                      Expanded(
                        child: bloqueInformativo(
                          Icons.code,
                          'Dart',
                          'Lenguaje',
                        ),
                      ),

                      const SizedBox(width: 6),

                      Expanded(
                        child: bloqueInformativo(
                          Icons.menu_book,
                          'Activo',
                          'Aprendizaje',
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  // Método para crear los bloques informativos
  Widget bloqueInformativo(
    IconData icono,
    String titulo,
    String descripcion,
  ) {
    return Container(
      height: 78,
      padding: const EdgeInsets.all(4),

      decoration: BoxDecoration(
        color: const Color(0xFFF1F8F5),
        borderRadius: BorderRadius.circular(8),
        border: Border.all(
          color: const Color(0xFFC5DDD5),
        ),
      ),

      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [

          Icon(
            icono,
            size: 24,
            color: const Color(0xFF259486),
          ),

          const SizedBox(height: 4),

          Text(
            titulo,
            textAlign: TextAlign.center,
            style: const TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.bold,
              color: Color(0xFF164B45),
            ),
          ),

          const SizedBox(height: 3),

          Text(
            descripcion,
            textAlign: TextAlign.center,
            style: const TextStyle(
              fontSize: 10,
              color: Colors.black54,
            ),
          ),
        ],
      ),
    );
  }
}
