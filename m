From: =?utf-8?q?Andr=C3=A9-Patrick_Bubel?= <code@apb.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] slic3r-prusa3d: 1.39.2 -> 1.40.0-beta
Date: Sun, 27 May 2018 19:58:03 +0000
Message-ID: <41151.patch.0abf6b36415a@nixpkgs.nixlore.dev>
In-Reply-To: <41151@nixpkgs.nixlore.dev>
References: <41151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41151/commits/0abf6b36415ab35a1aedac6de3ef639dbbe97ac0
X-GitHub-Login: Moredread
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We need to fix the library installation path, as PERL_VENDORLIB and
PERL_VENDORARCH are set incorrectly. This can be seen when running cmake.
---
 pkgs/applications/misc/slic3r/prusa3d.nix | 13 +++++++++----
 1 file changed, 9 insertions(+), 4 deletions(-)

diff --git a/pkgs/applications/misc/slic3r/prusa3d.nix b/pkgs/applications/misc/slic3r/prusa3d.nix
index 371bf26fe6c8..755a3d26421b 100644
--- a/pkgs/applications/misc/slic3r/prusa3d.nix
+++ b/pkgs/applications/misc/slic3r/prusa3d.nix
@@ -1,6 +1,6 @@
 { stdenv, fetchFromGitHub, makeWrapper, which, cmake, perl, perlPackages,
   boost, tbb, wxGTK30, pkgconfig, gtk3, fetchurl, gtk2, bash, libGLU,
-  glew, eigen }:
+  glew, eigen, curl }:
 let
   AlienWxWidgets = perlPackages.buildPerlPackage rec {
     name = "Alien-wxWidgets-0.69";
@@ -33,12 +33,13 @@ let
 in
 stdenv.mkDerivation rec {
   name = "slic3r-prusa-edition-${version}";
-  version = "1.39.2";
+  version = "1.40.0-beta";
 
   enableParallelBuilding = true;
 
   buildInputs = [
     cmake
+    curl
     perl
     makeWrapper
     eigen
@@ -73,6 +74,10 @@ stdenv.mkDerivation rec {
 
   prePatch = ''
     sed -i 's|"/usr/include/asm-generic/ioctls.h"|<asm-generic/ioctls.h>|g' xs/src/libslic3r/GCodeSender.cpp
+    # We need to fix the library installation path, as PERL_VENDORLIB and
+    # PERL_VENDORARCH are set incorrectly. This can be seen when running cmake.
+    sed -i 's|''${PERL_VENDORARCH}|lib/slic3r-prusa3d|g' xs/CMakeLists.txt
+    sed -i 's|''${PERL_VENDORLIB}|lib/slic3r-prusa3d|g' xs/CMakeLists.txt
   '';
 
   postInstall = ''
@@ -82,14 +87,14 @@ stdenv.mkDerivation rec {
 
     # it seems we need to copy the icons...
     mkdir -p $out/bin/var
-    cp ../resources/icons/* $out/bin/var/
+    cp -r ../resources/icons/* $out/bin/var/
     cp -r ../resources $out/bin/
   '';
 
   src = fetchFromGitHub {
     owner = "prusa3d";
     repo = "Slic3r";
-    sha256 = "0vbqkmd2yqi469ijqm4wyzjmq9w1kwiy8av1kchm4429z5hpmxcd";
+    sha256 = "0yzj56kahcdxbmhx2kg0izcnjbwmlrwch0ir2c5f3ks30ph20rck";
     rev = "version_${version}";
   };
 
