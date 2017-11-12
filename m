From: "Anthony Cowley" <acowley@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] qt59: darwin compatibility
Date: Sun, 12 Nov 2017 20:43:52 +0000
Message-ID: <31570.patch.f260946fb189@nixpkgs.nixlore.dev>
In-Reply-To: <31570@nixpkgs.nixlore.dev>
References: <31570@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31570/commits/f260946fb1891a0ee56fe8755feea4c44e28d5f5
X-GitHub-Login: acowley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../libraries/qt-5/5.9/default.nix            |  2 +-
 .../libraries/qt-5/modules/qtbase.nix         | 21 ++++++++++++-------
 2 files changed, 15 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/libraries/qt-5/5.9/default.nix b/pkgs/development/libraries/qt-5/5.9/default.nix
index 879f7f198c92..d1ec2d39f26d 100644
--- a/pkgs/development/libraries/qt-5/5.9/default.nix
+++ b/pkgs/development/libraries/qt-5/5.9/default.nix
@@ -67,7 +67,7 @@ let
         inherit (srcs.qtbase) src version;
         patches = patches.qtbase;
         inherit bison cups harfbuzz mesa;
-        withGtk3 = true; inherit dconf gtk3;
+        withGtk3 = !stdenv.isDarwin; inherit dconf gtk3;
         inherit developerBuild decryptSslTraffic;
       };
 
diff --git a/pkgs/development/libraries/qt-5/modules/qtbase.nix b/pkgs/development/libraries/qt-5/modules/qtbase.nix
index 902d4f01bf8b..e148bbe4c62a 100644
--- a/pkgs/development/libraries/qt-5/modules/qtbase.nix
+++ b/pkgs/development/libraries/qt-5/modules/qtbase.nix
@@ -135,10 +135,17 @@ stdenv.mkDerivation {
           -e 's#sdk_val=$(/usr/bin/xcrun -sdk $sdk -find $(echo $val | cut -d \x27 \x27 -f 1))##' \
           -e 's#val=$(echo $sdk_val $(echo $val | cut -s -d \x27 \x27 -f 2-))##' \
           ./configure
-          substituteInPlace ./mkspecs/common/mac.conf \
-              --replace "/System/Library/Frameworks/OpenGL.framework/" "${darwin.apple_sdk.frameworks.OpenGL}/Library/Frameworks/OpenGL.framework/"
-          substituteInPlace ./mkspecs/common/mac.conf \
-              --replace "/System/Library/Frameworks/AGL.framework/" "${darwin.apple_sdk.frameworks.AGL}/Library/Frameworks/AGL.framework/"
+      substituteInPlace ./mkspecs/common/mac.conf \
+        --replace "/System/Library/Frameworks/OpenGL.framework/" "${darwin.apple_sdk.frameworks.OpenGL}/Library/Frameworks/OpenGL.framework/"
+      substituteInPlace ./mkspecs/common/mac.conf \
+        --replace "/System/Library/Frameworks/AGL.framework/" "${darwin.apple_sdk.frameworks.AGL}/Library/Frameworks/AGL.framework/"
+
+      # Recent Qt releases use SDK (and Objective-C) features beyond
+      # the 10.10 available in nixpkgs
+      substituteInPlace ./src/plugins/platforms/cocoa/qcocoawindow.mm \
+        --replace "NSEnumerator<NSWindow*>" "NSEnumerator"
+      substituteInPlace ./src/plugins/bearer/corewlan/qcorewlanengine.mm \
+        --replace "NSArray<NSString *>" "NSArray"
      '';
      # Note on the above: \x27 is a way if including a single-quote
      # character in the sed string arguments.
@@ -304,18 +311,18 @@ stdenv.mkDerivation {
       "-system-libjpeg"
       "-system-libpng"
       # gold linker of binutils 2.28 generates duplicate symbols
-      # TODO: remove for newer version of binutils 
+      # TODO: remove for newer version of binutils
       "-no-use-gold-linker"
     ]
     ++ lib.optional withGtk3 "-gtk"
-    ++ lib.optional (builtins.compareVersions version "5.9.0" >= 0) "-inotify"
-
+    ++ lib.optional (builtins.compareVersions version "5.9.0" >= 0 && !stdenv.isDarwin) "-inotify"
     ++ lib.optionals stdenv.isDarwin [
       "-platform macx-clang"
       "-no-use-gold-linker"
       "-no-fontconfig"
       "-qt-freetype"
       "-qt-libpng"
+      "-qt-harfbuzz"
     ];
 
   enableParallelBuilding = true;
