From: "Evils" <evils.devils@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 15/20] prusa-slicer: gtk2 -> gtk3 also fix the file chooser
Date: Sat, 09 Nov 2019 23:19:36 +0000
Message-ID: <73145.patch.954613492646@nixpkgs.nixlore.dev>
In-Reply-To: <73145@nixpkgs.nixlore.dev>
References: <73145@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73145/commits/954613492646f7a827db36fffe715b8517c29133
X-GitHub-Login: lopsided98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

remaining issues
in nix-shell --pure
  fails with a "Switching prusaSlicer to language en_US failed" popup
  and "dbind-WARNING AT-SPI: error retrieving accessibility bus address"
---
 pkgs/applications/misc/prusa-slicer/default.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/misc/prusa-slicer/default.nix b/pkgs/applications/misc/prusa-slicer/default.nix
index f3cd6fdb0f62..2b99816d7599 100644
--- a/pkgs/applications/misc/prusa-slicer/default.nix
+++ b/pkgs/applications/misc/prusa-slicer/default.nix
@@ -1,6 +1,6 @@
-{ stdenv, lib, fetchFromGitHub, makeWrapper, cmake, pkgconfig
+{ stdenv, lib, fetchFromGitHub, makeWrapper, cmake, pkgconfig, wrapGAppsHook
 , boost, cereal, curl, eigen, expat, glew, libpng, tbb, wxGTK30
-, gtest, nlopt, xorg, makeDesktopItem
+, gtest, nlopt, xorg, makeDesktopItem, gnome3
 }:
 let
   nloptVersion = if lib.hasAttr "version" nlopt
@@ -17,6 +17,7 @@ stdenv.mkDerivation rec {
     cmake
     makeWrapper
     pkgconfig
+    wrapGAppsHook
   ];
 
   buildInputs = [
@@ -66,6 +67,7 @@ stdenv.mkDerivation rec {
   cmakeFlags = [
     "-DSLIC3R_FHS=1"
     "-DSLIC3R_WX_STABLE=1"  # necessary when compiling against wxGTK 3.0
+    "-DSLIC3R_GTK=3"
   ];
 
   postInstall = ''
