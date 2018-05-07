From: =?utf-8?q?Josef_Kemetm=C3=BCller?= <josef.kemetmueller@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] qt5.qtwebengine: Fix darwin build
Date: Mon, 07 May 2018 22:50:58 +0000
Message-ID: <40149.patch.c929349d8f3f@nixpkgs.nixlore.dev>
In-Reply-To: <40149@nixpkgs.nixlore.dev>
References: <40149@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40149/commits/c929349d8f3f2c48e814be728d190b0bcc8f8b1a
X-GitHub-Login: knedlsepp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The build failed with the following error before:

```
Could not resolve SDK product version for 'macosx'.
Building Qt WebEngine requires a macOS SDK version of 10.11 or newer.
Current version is .
QtWebEngine will not be built.
```
---
 .../libraries/qt-5/modules/qtwebengine.nix            | 11 +++++++++--
 1 file changed, 9 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/qt-5/modules/qtwebengine.nix b/pkgs/development/libraries/qt-5/modules/qtwebengine.nix
index 0637c323f62b..5a6de4cf936f 100644
--- a/pkgs/development/libraries/qt-5/modules/qtwebengine.nix
+++ b/pkgs/development/libraries/qt-5/modules/qtwebengine.nix
@@ -13,6 +13,7 @@
 , systemd
 , enableProprietaryCodecs ? true
 , gn, darwin, openbsm
+, xcbuild
 , lib, stdenv # lib.optional, needsPax
 }:
 
@@ -24,8 +25,9 @@ qtModule {
   name = "qtwebengine";
   qtInputs = [ qtdeclarative qtquickcontrols qtlocation qtwebchannel ];
   nativeBuildInputs = [
-    bison coreutils flex git gperf ninja pkgconfig python2 which gn
+    bison coreutils flex git gperf ninja pkgconfig python2 which gn xcbuild
   ];
+  dontUseXcbuild = true;
   doCheck = true;
   outputs = [ "bin" "dev" "out" ];
 
@@ -64,7 +66,12 @@ qtModule {
     + optionalString stdenv.isDarwin ''
       # Remove annoying xcode check
       substituteInPlace mkspecs/features/platform.prf \
-        --replace "lessThan(QMAKE_XCODE_VERSION, 7.3)" false
+        --replace "lessThan(QMAKE_XCODE_VERSION, 7.3)" false \
+        --replace "/usr/bin/xcodebuild" "xcodebuild"
+
+      substituteInPlace src/3rdparty/chromium/build/mac_toolchain.py \
+        --replace "/usr/bin/xcode-select" "xcode-select"
+
       substituteInPlace src/core/config/mac_osx.pri \
         --replace /usr ${stdenv.cc} \
         --replace "isEmpty(QMAKE_MAC_SDK_VERSION)" false
