From: "C0DEHERO" <codehero@nerdpol.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] minetest: update 0.4.4 -> 0.4.12
Date: Sun, 17 May 2015 02:59:44 +0000
Message-ID: <7864.patch.b5a40f0bab06@nixpkgs.nixlore.dev>
In-Reply-To: <7864@nixpkgs.nixlore.dev>
References: <7864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7864/commits/b5a40f0bab067a9dfa07d532fd95899c23f19591
X-GitHub-Login: PyroLagus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/minetest/default.nix | 24 ++++++++++++------------
 1 file changed, 12 insertions(+), 12 deletions(-)

diff --git a/pkgs/games/minetest/default.nix b/pkgs/games/minetest/default.nix
index 6c53bc3fdb3c..806bf19bf76d 100644
--- a/pkgs/games/minetest/default.nix
+++ b/pkgs/games/minetest/default.nix
@@ -1,18 +1,18 @@
-{ stdenv, fetchgit, cmake, irrlicht3843, libpng, bzip2,
-  libjpeg, libXxf86vm, mesa, openal, libvorbis, x11 }:
+{ stdenv, fetchgit, cmake, irrlicht, libpng, bzip2, curl, libogg, jsoncpp,
+  libjpeg, libXxf86vm, mesa, openal, libvorbis, x11, sqlite }:
 
 let
-  version = "0.4.4";
+  version = "0.4.12";
   sources = {
     src = fetchgit {
-      url = "https://github.com/celeron55/minetest.git";
-      rev = "ab06fca4bed26f3dc97d5e5cff437d075d7acff8";
-      sha256 = "033gajwxgs8dqxb8684waaav28s0qd6cd4rlzfldwgdbkwam9cb1";
+      url = "https://github.com/minetest/minetest.git";
+      rev = "7993a403f2c17a215e4895ba1848aaf69bb61980";
+      sha256 = "04v6fd9r9by8g47xbjzkhkgac5zpik01idngbbx2in4fxrg3ac7c";
     };
     data = fetchgit {
-      url = "https://github.com/celeron55/minetest_game.git";
-      rev = "3928eccf74af0288d12ffb14f8222fae479bc06b";
-      sha256 = "1gw2267bnqwfpnm7iq014y1vkb1v3nhpg1dmg9vgm9z5yja2blif";
+      url = "https://github.com/minetest/minetest_game.git";
+      rev = "03c00a831d5c2fd37096449bee49557879068af1";
+      sha256 = "1qqhlfz296rmi3mmlvq1rwv7hq5w964w1scry095xaih7y11ycmk";
     };
   };
 in stdenv.mkDerivation {
@@ -21,12 +21,12 @@ in stdenv.mkDerivation {
   src = sources.src;
 
   cmakeFlags = [
-    "-DIRRLICHT_INCLUDE_DIR=${irrlicht3843}/include/irrlicht"
+    "-DIRRLICHT_INCLUDE_DIR=${irrlicht}/include/irrlicht"
   ];
 
   buildInputs = [
-    cmake irrlicht3843 libpng bzip2 libjpeg
-    libXxf86vm mesa openal libvorbis x11
+    cmake irrlicht libpng bzip2 libjpeg curl libogg jsoncpp
+    libXxf86vm mesa openal libvorbis x11 sqlite
   ];
 
   postInstall = ''
