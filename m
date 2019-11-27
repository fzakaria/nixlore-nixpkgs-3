From: "radraw" <38085567+radraw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] qjoypad: 4.1.0 -> 4.3.0
Date: Wed, 27 Nov 2019 12:46:59 +0000
Message-ID: <74330.patch.6fc6ef31eb4b@nixpkgs.nixlore.dev>
In-Reply-To: <74330@nixpkgs.nixlore.dev>
References: <74330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74330/commits/6fc6ef31eb4bec590f39b665e085c602abc7674f
X-GitHub-Login: radraw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/qjoypad/default.nix | 40 ++++++++++++++---------------
 pkgs/top-level/all-packages.nix     |  2 +-
 2 files changed, 21 insertions(+), 21 deletions(-)

diff --git a/pkgs/tools/misc/qjoypad/default.nix b/pkgs/tools/misc/qjoypad/default.nix
index 7fc578ec8579..c25b2f0dacbc 100644
--- a/pkgs/tools/misc/qjoypad/default.nix
+++ b/pkgs/tools/misc/qjoypad/default.nix
@@ -1,20 +1,20 @@
-{ lib, stdenv, fetchurl, pkg-config, libX11, libXtst, qt4 }:
-stdenv.mkDerivation rec {
-  name = "qjoypad-4.1.0";
-  src = fetchurl {
-    url = "mirror://sourceforge/qjoypad/${name}.tar.gz";
-    sha256 = "1jlm7i26nfp185xrl41kz5z6fgvyj51bjpz48cg27xx64y40iamm";
+{ lib, mkDerivation, fetchFromGitHub, cmake, pkgconfig, libX11, libXtst, qtbase, qttools, qtx11extras }:
+
+mkDerivation rec {
+  pname = "qjoypad";
+  version = "4.3.0";
+
+  src = fetchFromGitHub {
+    owner = "panzi";
+    repo = "qjoypad";
+    rev = "v${version}";
+    sha256 = "0ps85ncqmy8jz3zzyv5f5z4564kkgcl799ri4kcz407mjyc4fvs6";
   };
-  nativeBuildInputs = [ pkg-config ];
-  buildInputs = [ libX11 libXtst qt4 ];
-  NIX_LDFLAGS = "-lX11";
-  patchPhase = ''
-    cd src
-    substituteInPlace config --replace /bin/bash ${stdenv.shell}
-    mkdir -p $out
-    export NIX_LDFLAGS="$NIX_LDFLAGS -rpath ${libX11}/lib"
-  '';
-  meta = {
+
+  nativeBuildInputs = [ pkgconfig cmake ];
+  buildInputs = [ libX11 libXtst qtbase qttools qtx11extras ];
+  NIX_LDFLAGS = [ "-lX11" ];
+  meta = with lib; {
     description = "A program that lets you use gaming devices anywhere";
     longDescription = ''
       A simple Linux/QT program that lets you use your gaming devices
@@ -32,9 +32,9 @@ stdenv.mkDerivation rec {
       of gaming devices in Linux, and makes the Linux gaming
       experience just a little bit nicer.
     '';
-    homepage = "http://qjoypad.sourceforge.net";
-    license = lib.licenses.gpl2;
-    maintainers = with lib.maintainers; [ astsmtl ];
-    platforms = with lib.platforms; linux;
+    homepage = "https://github.com/panzi/qjoypad";
+    license = licenses.gpl2;
+    maintainers = with maintainers; [ astsmtl ];
+    platforms = with platforms; linux;
   };
 }
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 6290853c8961..0d3fb6029ce4 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -7425,7 +7425,7 @@ in
 
   qhull = callPackage ../development/libraries/qhull { };
 
-  qjoypad = callPackage ../tools/misc/qjoypad { };
+  qjoypad = libsForQt5.callPackage ../tools/misc/qjoypad { };
 
   qosmic = libsForQt5.callPackage ../applications/graphics/qosmic { };
 
