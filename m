From: "Evils" <evils.devils@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/20] rigsofrods: wxGTK30 withGtk2 = true
Date: Sat, 09 Nov 2019 23:19:34 +0000
Message-ID: <73145.patch.c69b60ac68a2@nixpkgs.nixlore.dev>
In-Reply-To: <73145@nixpkgs.nixlore.dev>
References: <73145@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73145/commits/c69b60ac68a264b4780d82f8a051fd08fa7eb725
X-GitHub-Login: lopsided98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/rigsofrods/default.nix | 4 ++--
 pkgs/top-level/all-packages.nix   | 1 +
 2 files changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/games/rigsofrods/default.nix b/pkgs/games/rigsofrods/default.nix
index 09550339f83d..21fde7b8be98 100644
--- a/pkgs/games/rigsofrods/default.nix
+++ b/pkgs/games/rigsofrods/default.nix
@@ -1,5 +1,5 @@
 { fetchFromGitHub, stdenv, wxGTK30, freeimage, cmake, zziplib, libGLU_combined, boost,
-  pkgconfig, libuuid, openal, ogre, ois, curl, gtk2, mygui, unzip,
+  pkgconfig, libuuid, openal, ogre, ois, curl, mygui, unzip,
   angelscript, ogrepaged, mysocketw, libxcb
   }:
 
@@ -27,7 +27,7 @@ stdenv.mkDerivation rec {
 
   nativeBuildInputs = [ pkgconfig ];
   buildInputs = [ wxGTK30 freeimage cmake zziplib libGLU_combined boost
-    libuuid openal ogre ois curl gtk2 mygui unzip angelscript
+    libuuid openal ogre ois curl wxGTK30.gtk mygui unzip angelscript
     ogrepaged mysocketw libxcb ];
 
   meta = {
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 9a9eeb3c70d7..6d5ff0c56850 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -22929,6 +22929,7 @@ in
     mygui = mygui.override {
       withOgre = true;
     };
+    wxGTK30 = wxGTK30.override { withGtk2 = true; };
   };
 
   riko4 = callPackage ../games/riko4 { };
