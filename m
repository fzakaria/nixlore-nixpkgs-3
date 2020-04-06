From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/9] guvcview: enable to build with both qt5 and gtk3
Date: Mon, 06 Apr 2020 07:38:52 +0000
Message-ID: <84449.patch.6aaab573e276@nixpkgs.nixlore.dev>
In-Reply-To: <84449@nixpkgs.nixlore.dev>
References: <84449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84449/commits/6aaab573e276e05712ed9552835d4b7cb4232695
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/guvcview/default.nix | 34 +++++++++++++++++----
 1 file changed, 28 insertions(+), 6 deletions(-)

diff --git a/pkgs/os-specific/linux/guvcview/default.nix b/pkgs/os-specific/linux/guvcview/default.nix
index fa525170056c..0efdbcede483 100644
--- a/pkgs/os-specific/linux/guvcview/default.nix
+++ b/pkgs/os-specific/linux/guvcview/default.nix
@@ -3,7 +3,6 @@
 , fetchurl
 , intltool
 , pkgconfig
-, gtk3
 , portaudio
 , SDL2
 , ffmpeg
@@ -12,9 +11,17 @@
 , libv4l
 , alsaLib
 , gsl
-, wrapGAppsHook
+, libpng
+, sfml
 , pulseaudioSupport ? config.pulseaudio or stdenv.isLinux
 , libpulseaudio ? null
+, useQt ? false
+, qt5 ? null
+, wrapQtAppsHook ? null
+# can be turned off if used as a library
+, useGtk ? true
+, gtk3 ? null
+, wrapGAppsHook ? null
 }:
 
 assert pulseaudioSupport -> libpulseaudio != null;
@@ -31,20 +38,35 @@ stdenv.mkDerivation rec {
   nativeBuildInputs = [
     intltool
     pkgconfig
-    wrapGAppsHook
-  ];
+  ]
+    ++ stdenv.lib.optionals (useGtk) [ wrapGAppsHook ]
+    ++ stdenv.lib.optionals (useQt) [ wrapQtAppsHook ]
+  ;
 
   buildInputs = [
     SDL2
     alsaLib
     ffmpeg
-    gtk3
     libusb1
     libv4l
     portaudio
     udev
     gsl
-  ] ++ stdenv.lib.optional pulseaudioSupport libpulseaudio;
+    libpng
+    sfml
+  ] 
+    ++ stdenv.lib.optionals (pulseaudioSupport) [ libpulseaudio ]
+    ++ stdenv.lib.optionals (useGtk) [ gtk3 ]
+    ++ stdenv.lib.optionals (useQt) [
+      qt5.qtbase
+    ]
+  ;
+  configureFlags = [
+    "--enable-sfml"
+  ]
+    ++ stdenv.lib.optionals (useGtk) [ "--enable-gtk3" ]
+    ++ stdenv.lib.optionals (useQt) [ "--enable-qt5" ]
+  ;
 
   meta = with stdenv.lib; {
     description = "A simple interface for devices supported by the linux UVC driver";
