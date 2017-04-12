From: "Maksim Bronsky" <maks.bronsky@web.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] added macOS compatibility to portmidi-3.17, java situation is unchanged
Date: Wed, 12 Apr 2017 21:13:11 +0000
Message-ID: <24855.patch.730a93a6aede@nixpkgs.nixlore.dev>
In-Reply-To: <24855@nixpkgs.nixlore.dev>
References: <24855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24855/commits/730a93a6aede9eab6385c9d5e353ebb6cabd865c
X-GitHub-Login: plumps
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../libraries/portmidi/default.nix            | 38 ++++++++++++++++---
 pkgs/top-level/all-packages.nix               |  5 ++-
 2 files changed, 36 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/libraries/portmidi/default.nix b/pkgs/development/libraries/portmidi/default.nix
index 5318df445170..002ca02cc485 100644
--- a/pkgs/development/libraries/portmidi/default.nix
+++ b/pkgs/development/libraries/portmidi/default.nix
@@ -1,4 +1,6 @@
-{ stdenv, fetchurl, unzip, cmake, /*jdk,*/ alsaLib }:
+{ stdenv, fetchurl, unzip, cmake, /*jdk,*/ alsaLib, apple_sdk, openjdk7, CF, Carbon, CoreServices, CoreAudio, CoreMIDI }:
+
+with stdenv.lib;
 
 stdenv.mkDerivation rec {
   name = "portmidi-${version}";
@@ -23,11 +25,11 @@ stdenv.mkDerivation rec {
   ];
 
   # XXX: This is to deactivate Java support.
-  patches = stdenv.lib.singleton (fetchurl rec {
+  patches = singleton (fetchurl rec {
     url = "https://raw.github.com/Rogentos/argent-gentoo/master/media-libs/"
         + "portmidi/files/portmidi-217-cmake-libdir-java-opts.patch";
     sha256 = "1jbjwan61iqq9fqfpq2a4fd30k3clg7a6j0gfgsw87r8c76kqf6h";
-  });
+  }) ++ optional stdenv.isDarwin ./darwin.patch;
 
   postPatch = ''
     sed -i -e 's|/usr/local/|'"$out"'|' -e 's|/usr/share/|'"$out"'/share/|' \
@@ -44,14 +46,38 @@ stdenv.mkDerivation rec {
     ln -s libportmidi.so "$out/lib/libporttime.so"
   '';
 
-  buildInputs = [ unzip cmake /*jdk*/ alsaLib ];
+  preConfigure = optional stdenv.isDarwin (''
+    substituteInPlace ./CMakeLists.txt --replace "i386 ppc x86_64" "x86_64"
+    substituteInPlace ./pm_common/CMakeLists.txt --replace "/Developer/SDKs/MacOSX10.5.sdk" \
+      "${apple_sdk.sdk}"
+
+  '' +
+  concatMapStrings
+  (path:
+  ''
+    substituteInPlace ./${path}/CMakeLists.txt --replace "CoreAudio.framework" \
+      "${CoreAudio}/Library/Frameworks/CoreAudio.framework"
+    substituteInPlace ./${path}/CMakeLists.txt --replace "CoreFoundation.framework" \
+      "${CF}/Library/Frameworks/CoreFoundation.framework"
+    substituteInPlace ./${path}/CMakeLists.txt --replace "CoreMIDI.framework" \
+      "${CoreMIDI}/Library/Frameworks/CoreMIDI.framework"
+    substituteInPlace ./${path}/CMakeLists.txt --replace "CoreServices.framework" \
+      "${CoreServices}/Library/Frameworks/CoreServices.framework"
+  '') [ "pm_common" "pm_dylib" ]);
+
+  buildInputs = [ unzip cmake /*jdk*/ ]
+                ++ optional stdenv.isLinux alsaLib
+                ++ optionals stdenv.isDarwin [ Carbon CoreAudio CoreServices CoreMIDI ];
+
+  NIX_LDFLAGS = optionalString stdenv.isDarwin
+    "-framework CoreAudio -framework CoreServices -framework CoreMIDI";
 
   hardeningDisable = [ "format" ];
 
   meta = {
     homepage = "http://portmedia.sourceforge.net/portmidi/";
     description = "Platform independent library for MIDI I/O";
-    license = stdenv.lib.licenses.mit;
-    platforms = stdenv.lib.platforms.linux;
+    license = licenses.mit;
+    platforms = platforms.linux ++ platforms.darwin;
   };
 }
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 1fe64af36d74..a8f5ab1c216c 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -9391,7 +9391,10 @@ with pkgs;
     inherit (darwin.apple_sdk.frameworks) AudioToolbox AudioUnit CoreAudio CoreServices Carbon;
   };
 
-  portmidi = callPackage ../development/libraries/portmidi {};
+  portmidi = callPackage ../development/libraries/portmidi {
+    inherit (darwin.apple_sdk.frameworks) Carbon CoreAudio CoreServices CoreMIDI;
+    inherit (darwin) apple_sdk CF;
+  };
 
   prison = callPackage ../development/libraries/prison { };
 
