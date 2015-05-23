From: "Matthias Beyer" <mail@beyermatthias.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] Update: neovim
Date: Sat, 23 May 2015 18:17:29 +0000
Message-ID: <7956.patch.83e34b07f845@nixpkgs.nixlore.dev>
In-Reply-To: <7956@nixpkgs.nixlore.dev>
References: <7956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7956/commits/83e34b07f84531b0c49e6899ba4e5325147f8e1b
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/neovim/default.nix | 10 +++++++---
 1 file changed, 7 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/editors/neovim/default.nix b/pkgs/applications/editors/neovim/default.nix
index 1c1c050b0000..76f918610dbe 100644
--- a/pkgs/applications/editors/neovim/default.nix
+++ b/pkgs/applications/editors/neovim/default.nix
@@ -1,5 +1,6 @@
 { stdenv, fetchgit, fetchurl, unzip, callPackage, ncurses, gettext, pkgconfig,
-cmake, pkgs, lpeg, lua, luajit, luaMessagePack, luabitop }:
+cmake, pkgs, lpeg, lua, luajit, luaMessagePack, luabitop, libtermkey,
+libvterm, unibilium }:
 
 stdenv.mkDerivation rec {
   name = "neovim-nightly";
@@ -8,8 +9,8 @@ stdenv.mkDerivation rec {
 
   src = fetchgit {
     url = "https://github.com/neovim/neovim";
-    rev = "68fcd8b696dae33897303c9f8265629a31afbf17";
-    sha256 = "0hxkcy641jpn4qka44gfvhmb6q3dkjx6lvn9748lcl2gx2d36w4i";
+    rev = "8c27b0dd45731b1eb70edeafd9729b4d25b07f87";
+    sha256 = "5df4ed304451cab35619c5b8c55fe165997f2a3f4aacb68706f77222daa8cd18";
   };
 
   libmsgpack = stdenv.mkDerivation rec {
@@ -46,6 +47,9 @@ stdenv.mkDerivation rec {
     luaMessagePack
     luabitop
     libmsgpack
+    libtermkey
+    libvterm
+    unibilium
   ];
   nativeBuildInputs = [ gettext ];
 
