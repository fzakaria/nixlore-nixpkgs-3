From: "Florian Franzen" <Florian.Franzen@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] soqt: 1.5.0 -> 20190306
Date: Sat, 09 Mar 2019 14:15:26 +0000
Message-ID: <57121.patch.36abe89232b4@nixpkgs.nixlore.dev>
In-Reply-To: <57121@nixpkgs.nixlore.dev>
References: <57121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57121/commits/36abe89232b45006a98c14f12df7a84f6aba6a22
X-GitHub-Login: FlorianFranzen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/soqt/default.nix   | 28 +++++++------
 .../libraries/soqt/interface_include.patch    | 40 +++++++++++++++++++
 2 files changed, 55 insertions(+), 13 deletions(-)
 create mode 100644 pkgs/development/libraries/soqt/interface_include.patch

diff --git a/pkgs/development/libraries/soqt/default.nix b/pkgs/development/libraries/soqt/default.nix
index 9769596621b1..4f4bde889317 100644
--- a/pkgs/development/libraries/soqt/default.nix
+++ b/pkgs/development/libraries/soqt/default.nix
@@ -1,24 +1,26 @@
-{ fetchurl, stdenv, coin3d, qt4, pkgconfig }:
+{ fetchhg, stdenv, cmake, doxygen, coin3d, qt5 }:
 
 stdenv.mkDerivation rec {
   name = "soqt-${version}";
-  version = "1.5.0";
+  version = "20190306";
 
-  src = fetchurl {
-    url = "https://bitbucket.org/Coin3D/coin/downloads/SoQt-${version}.tar.gz";
-    sha256 = "14dbh8ynzjcgwgxjc6530c5plji7vn62kbdf447w0dp53564p8zn";
+  src = fetchhg {
+    url = "https://bitbucket.org/Coin3D/soqt";
+    rev = "67a51c8fddbd9b93b855d0b24448f512b7a3bdda";
+    sha256 = "0b3hmjgylx37145nqd067qci564xbqr5w2wv9a2gv2zz86n8k8p9";
+    fetchSubrepos = true;
   };
 
-  buildInputs = [ coin3d qt4 ];
+  patches = [ ./interface_include.patch ];
 
-  nativeBuildInputs = [ pkgconfig ];
+  nativeBuildInputs = [ cmake doxygen ];
+  buildInputs = [ coin3d qt5.qtbase ];
 
-  meta = {
-    homepage = https://bitbucket.org/Coin3D/coin/wiki/Home;
-    license = stdenv.lib.licenses.gpl2Plus;
+  meta = with stdenv.lib; {
     description = "Glue between Coin high-level 3D visualization library and Qt";
-
-    maintainers = [ stdenv.lib.maintainers.viric ];
-    platforms = stdenv.lib.platforms.linux;
+    homepage = https://bitbucket.org/Coin3D/coin/wiki/Home;
+    license = licenses.gpl2Plus;
+    maintainers = [ maintainers.viric maintainers.FlorianFranzen ];
+    platforms = platforms.linux;
   };
 }
diff --git a/pkgs/development/libraries/soqt/interface_include.patch b/pkgs/development/libraries/soqt/interface_include.patch
new file mode 100644
index 000000000000..666264ab3b15
--- /dev/null
+++ b/pkgs/development/libraries/soqt/interface_include.patch
@@ -0,0 +1,40 @@
+diff -r 67a51c8fddbd CMakeLists.txt
+--- a/CMakeLists.txt	Wed Mar 06 10:39:29 2019 +0100
++++ b/CMakeLists.txt	Thu Mar 07 16:38:00 2019 +0100
+@@ -106,11 +106,13 @@
+   string(REGEX REPLACE "^[0-9]+\\.([0-9])+\\.[0-9]+.*" "\\1" QT_VERSION_MINOR "${Qt5Core_VERSION_STRING}")
+   string(REGEX REPLACE "^[0-9]+\\.[0-9]+\\.([0-9]+).*" "\\1" QT_VERSION_PATCH "${Qt5Core_VERSION_STRING}")
+   set(PACKAGE_ADDITIONAL_REQUIREMENTS "Qt5Core, Qt5Gui, Qt5OpenGL, Qt5Widgets")
++  set(QT_INTERFACE_INCLUDES ${Qt5Core_INCLUDE_DIRS})
+ else()
+   set(QT_USE_IMPORTED_TARGETS ON)
+   find_package(Qt4 COMPONENTS QtCore QtGui QtOpenGL REQUIRED)
+   include(${QT_USE_FILE})
+   set(PACKAGE_ADDITIONAL_REQUIREMENTS "QtCore, QtGui, QtOpenGL")
++  set(QT_INTERFACE_INCLUDES ${QT_QTCORE_INCLUDE_DIR})
+ endif()
+ 
+ find_package(X11)
+diff -r 67a51c8fddbd src/CMakeLists.txt
+--- a/src/CMakeLists.txt	Wed Mar 06 10:39:29 2019 +0100
++++ b/src/CMakeLists.txt	Thu Mar 07 16:38:00 2019 +0100
+@@ -207,15 +207,16 @@
+   target_include_directories(${PROJECT_NAME} INTERFACE $<INSTALL_INTERFACE:${CMAKE_INSTALL_INCLUDEDIR}>)
+ endif()
+ 
+-target_link_libraries(${PROJECT_NAME} Coin::Coin ${QT_LIBRARIES} ${OPENGL_LIBRARIES})
++target_include_directories(${PROJECT_NAME} PUBLIC ${Coin_INCLUDE_DIR} ${QT_INTERFACE_INCLUDES} ${OPENGL_INCLUDE_DIR})
++target_link_libraries(${PROJECT_NAME} PUBLIC Coin::Coin ${QT_LIBRARIES} ${OPENGL_LIBRARIES})
+ 
+ if(X11_FOUND)
+   target_include_directories(${PROJECT_NAME} PUBLIC ${X11_INCLUDE_DIR})
+-  target_link_libraries(${PROJECT_NAME} ${X11_LIBRARIES})
++  target_link_libraries(${PROJECT_NAME} PUBLIC ${X11_LIBRARIES})
+ endif()
+ if(X11_Xi_FOUND)
+   target_include_directories(${PROJECT_NAME} PUBLIC ${X11_Xi_INCLUDE_DIR})
+-  target_link_libraries(${PROJECT_NAME} ${X11_Xi_LIB})
++  target_link_libraries(${PROJECT_NAME} PUBLIC ${X11_Xi_LIB})
+ endif()
+ 
+ # Add a target to generate API documentation with Doxygen
