From: "Nikolay Amiantov" <ab@fmap.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 72/83] dolphinEmuMaster: use wxGTKDev_2
Date: Thu, 12 Apr 2018 15:56:36 +0000
Message-ID: <38858.patch.696c81739526@nixpkgs.nixlore.dev>
In-Reply-To: <38858@nixpkgs.nixlore.dev>
References: <38858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38858/commits/696c8173952630bf74e82753dd1447a028169986
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/misc/emulators/dolphin-emu/master.nix | 44 +++++++++++-----------
 pkgs/top-level/all-packages.nix            |  1 -
 2 files changed, 22 insertions(+), 23 deletions(-)

diff --git a/pkgs/misc/emulators/dolphin-emu/master.nix b/pkgs/misc/emulators/dolphin-emu/master.nix
index 5d4e22fefae3..9529fed8bc2b 100644
--- a/pkgs/misc/emulators/dolphin-emu/master.nix
+++ b/pkgs/misc/emulators/dolphin-emu/master.nix
@@ -1,15 +1,12 @@
-{ stdenv, fetchFromGitHub, pkgconfig, cmake, bluez, ffmpeg, libao, libGLU_combined, gtk2, glib
+{ stdenv, lib, fetchFromGitHub, pkgconfig, cmake, bluez, ffmpeg, libao, libGL, glib
 , pcre, gettext, libpthreadstubs, libXrandr, libXext, libXxf86vm, libXinerama, libSM, readline
-, openal, libXdmcp, portaudio, libusb, libevdev
-, libpulseaudio ? null
-, curl
-
+, openal, libXdmcp, portaudio, libusb, libevdev, miniupnpc, sfml, mbedtls
+, curl, wxGTKDev_2, libpng, hidapi
+, alsaLib, libpulseaudio
 , qt5
+
 # - Inputs used for Darwin
 , CoreBluetooth, cf-private, ForceFeedback, IOKit, OpenGL
-, wxGTK
-, libpng
-, hidapi
 
 # options
 , dolphin-wxgui ? true
@@ -20,7 +17,7 @@ assert dolphin-wxgui || dolphin-qtgui;
 assert !(dolphin-wxgui && dolphin-qtgui);
 
 stdenv.mkDerivation rec {
-  name = "dolphin-emu-20180430";
+  name = "dolphin-emu-2018-04-30";
   src = fetchFromGitHub {
     owner = "dolphin-emu";
     repo = "dolphin";
@@ -28,24 +25,27 @@ stdenv.mkDerivation rec {
     sha256 = "17fv3vz0nc5jax1bbl4wny1kzsshbbhms82dxd8rzcwwvd2ad1g7";
   };
 
-  cmakeFlags = [
-    "-DGTK2_GLIBCONFIG_INCLUDE_DIR=${glib.out}/lib/glib-2.0/include"
-    "-DGTK2_GDKCONFIG_INCLUDE_DIR=${gtk2.out}/lib/gtk-2.0/include"
-    "-DGTK2_INCLUDE_DIRS=${gtk2.dev}/include/gtk-2.0"
-    "-DENABLE_LTO=True"
-  ] ++ stdenv.lib.optionals (!dolphin-qtgui)  [ "-DENABLE_QT2=False" ]
-    ++ stdenv.lib.optionals stdenv.isDarwin [ "-DOSX_USE_DEFAULT_SEARCH_PATH=True" ];
+  cmakeFlags =
+    [ "-DENABLE_LTO=True" ]
+    ++ lib.optional (!dolphin-qtgui) "-DENABLE_QT2=False"
+    ++ lib.optional stdenv.isDarwin "-DOSX_USE_DEFAULT_SEARCH_PATH=True"
+    ++ lib.optionals dolphin-wxgui [
+      "-DGTK2_GLIBCONFIG_INCLUDE_DIR=${glib.out}/lib/glib-2.0/include"
+      "-DGTK2_GDKCONFIG_INCLUDE_DIR=${wxGTKDev_2.gtk.out}/lib/gtk-2.0/include"
+      "-DGTK2_INCLUDE_DIRS=${wxGTKDev_2.gtk.dev}/include/gtk-2.0"
+    ];
 
   enableParallelBuilding = true;
 
   nativeBuildInputs = [ cmake pkgconfig ];
 
-  buildInputs = [ curl ffmpeg libao libGLU_combined gtk2 glib pcre
+  buildInputs = [ curl ffmpeg libao libGL glib pcre miniupnpc sfml
                   gettext libpthreadstubs libXrandr libXext libXxf86vm libXinerama libSM readline openal
-                  libXdmcp portaudio libusb libpulseaudio libpng hidapi
-                ] ++ stdenv.lib.optionals stdenv.isDarwin [ wxGTK CoreBluetooth cf-private ForceFeedback IOKit OpenGL ]
-                  ++ stdenv.lib.optionals stdenv.isLinux  [ bluez libevdev  ]
-                  ++ stdenv.lib.optionals dolphin-qtgui [ qt5.qtbase ];
+                  libXdmcp portaudio libusb libpng hidapi
+                ] ++ lib.optionals stdenv.isDarwin [ CoreBluetooth cf-private ForceFeedback IOKit OpenGL ]
+                  ++ lib.optionals stdenv.isLinux [ alsaLib libpulseaudio bluez libevdev ]
+                  ++ lib.optionals dolphin-wxgui [ wxGTKDev_2 wxGTKDev_2.gtk ]
+                  ++ lib.optional dolphin-qtgui qt5.qtbase;
 
   # - Change install path to Applications relative to $out
   # - Allow Dolphin to use nix-provided libraries instead of building them
@@ -55,7 +55,7 @@ stdenv.mkDerivation rec {
     sed -i -e 's,if(NOT APPLE),if(true),g' CMakeLists.txt
   '';
 
-  preInstall = stdenv.lib.optionalString stdenv.isDarwin ''
+  preInstall = lib.optionalString stdenv.isDarwin ''
     mkdir -p "$out/Applications"
   '';
 
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index e29d95218241..c2a55dd919ea 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2024,7 +2024,6 @@ with pkgs;
   dolphinEmuMaster = callPackage ../misc/emulators/dolphin-emu/master.nix {
     inherit (darwin.apple_sdk.frameworks) CoreBluetooth ForceFeedback IOKit OpenGL;
     inherit (darwin) cf-private;
-    wxGTK = wxGTK31;
   };
 
   doomseeker = qt5.callPackage ../applications/misc/doomseeker { };
