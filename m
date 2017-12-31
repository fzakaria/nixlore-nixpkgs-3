From: "Peter Hoeg" <peter@hoeg.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/8] qjoypad: 4.1.0 -> 4.3.0
Date: Sun, 31 Dec 2017 09:46:44 +0000
Message-ID: <33239.patch.2a96ebd022f7@nixpkgs.nixlore.dev>
In-Reply-To: <33239@nixpkgs.nixlore.dev>
References: <33239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33239/commits/2a96ebd022f77e0acc85acdf2443bd3604171ca1
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/qjoypad/default.nix | 41 ++++++++++++++++-------------
 pkgs/top-level/all-packages.nix     |  2 +-
 2 files changed, 24 insertions(+), 19 deletions(-)

diff --git a/pkgs/tools/misc/qjoypad/default.nix b/pkgs/tools/misc/qjoypad/default.nix
index 6a5e674b698b..9249eb92d1fe 100644
--- a/pkgs/tools/misc/qjoypad/default.nix
+++ b/pkgs/tools/misc/qjoypad/default.nix
@@ -1,19 +1,24 @@
-{ stdenv, fetchurl, pkgconfig, libX11, libXtst, qt4 }:
+{ stdenv, fetchFromGitHub, cmake, pkgconfig
+, libX11, libXtst, qtbase, qttools, qtx11extras }:
+
 stdenv.mkDerivation rec {
-  name = "qjoypad-4.1.0";
-  src = fetchurl {
-    url = "mirror://sourceforge/qjoypad/${name}.tar.gz";
-    sha256 = "1jlm7i26nfp185xrl41kz5z6fgvyj51bjpz48cg27xx64y40iamm";
+  name = "qjoypad-${version}";
+  version = "4.3.0";
+
+  src = fetchFromGitHub {
+    owner  = "panzi";
+    repo   = "qjoypad";
+    rev    = "v${version}";
+    sha256 = "0ps85ncqmy8jz3zzyv5f5z4564kkgcl799ri4kcz407mjyc4fvs6";
   };
-  nativeBuildInputs = [ pkgconfig ];
-  buildInputs = [ libX11 libXtst qt4 ];
-  patchPhase = ''
-    cd src
-    substituteInPlace config --replace /bin/bash /bin/sh
-    mkdir -p $out
-    export NIX_LDFLAGS="$NIX_LDFLAGS -rpath ${libX11}/lib"
-  '';
-  meta = {
+
+  nativeBuildInputs = [ cmake pkgconfig qttools ];
+
+  buildInputs = [ qtbase qtx11extras libXtst ];
+
+  enableParallelBuilding = true;
+
+  meta = with stdenv.lib; {
     description = "A program that lets you use gaming devices anywhere";
     longDescription = ''
       A simple Linux/QT program that lets you use your gaming devices
@@ -31,9 +36,9 @@ stdenv.mkDerivation rec {
       of gaming devices in Linux, and makes the Linux gaming
       experience just a little bit nicer.
     '';
-    homepage = http://qjoypad.sourceforge.net;
-    license = stdenv.lib.licenses.gpl2;
-    maintainers = with stdenv.lib.maintainers; [ astsmtl ];
-    platforms = with stdenv.lib.platforms; linux;
+    homepage = https://github.com/panzi/qjoypad;
+    license = licenses.gpl2;
+    maintainers = with maintainers; [ astsmtl ];
+    platforms = platforms.linux;
   };
 }
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index c89449d2d643..1cb5d427f4c5 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -4205,7 +4205,7 @@ with pkgs;
 
   qhull = callPackage ../development/libraries/qhull { };
 
-  qjoypad = callPackage ../tools/misc/qjoypad { };
+  qjoypad = libsForQt5.callPackage ../tools/misc/qjoypad { };
 
   qpdf = callPackage ../development/libraries/qpdf { };
 
