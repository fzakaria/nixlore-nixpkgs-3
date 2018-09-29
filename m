From: "Brandon Elam Barker" <beb82@cornell.edu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fceux: adding optional gtk ui
Date: Sat, 29 Sep 2018 23:21:17 +0000
Message-ID: <47543.patch.54e7e2b35ca9@nixpkgs.nixlore.dev>
In-Reply-To: <47543@nixpkgs.nixlore.dev>
References: <47543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47543/commits/54e7e2b35ca952435c49fc0de488a9d7696e9573
X-GitHub-Login: bbarker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/misc/emulators/fceux/default.nix | 14 ++++++++++----
 1 file changed, 10 insertions(+), 4 deletions(-)

diff --git a/pkgs/misc/emulators/fceux/default.nix b/pkgs/misc/emulators/fceux/default.nix
index 70cf32d54cc2..70bfbd8c4757 100644
--- a/pkgs/misc/emulators/fceux/default.nix
+++ b/pkgs/misc/emulators/fceux/default.nix
@@ -1,6 +1,12 @@
-{stdenv, fetchurl, scons, zlib, SDL, lua5_1, pkgconfig}:
+{ stdenv, fetchurl, scons, zlib, SDL, lua5_1, pkgconfig
+  , enableGtk ? false, gtk2 ? null
+}:
 
-stdenv.mkDerivation {
+assert enableGtk -> gtk2 != null;
+
+let
+  bool2str = bval: if bval then "true" else "false";
+in stdenv.mkDerivation {
   name = "fceux-2.2.3";
 
   src = fetchurl {
@@ -10,7 +16,7 @@ stdenv.mkDerivation {
 
   nativeBuildInputs = [ pkgconfig ];
   buildInputs = [
-    scons zlib SDL lua5_1
+    scons zlib SDL lua5_1 enableGtk gtk2
   ];
 
   phases = "unpackPhase buildPhase";
@@ -24,7 +30,7 @@ stdenv.mkDerivation {
     export CC="gcc"
     export CXX="g++"
     mkdir -p "$out" "$out/share/applications" "$out/share/pixmaps"
-    scons --prefix="$out" OPENGL=false GTK=false CREATE_AVI=false LOGO=false install
+    scons --prefix="$out" OPENGL=false GTK=${bool2str enableGtk} CREATE_AVI=false LOGO=false install
   '';
 
   meta = {
