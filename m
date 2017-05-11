From: =?utf-8?q?Ole_J=C3=B8rgen_Br=C3=B8nner?= <olejorgenb@yahoo.no>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] sgtpuzzles: fix broken gtk3 file dialog
Date: Thu, 11 May 2017 00:38:22 +0000
Message-ID: <25694.patch.76d842813802@nixpkgs.nixlore.dev>
In-Reply-To: <25694@nixpkgs.nixlore.dev>
References: <25694@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25694/commits/76d84281380259a9ed532c89a8757d5effe97ffd
X-GitHub-Login: olejorgenb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

XDG_DATA_DIRS need to be set for file dialog to work
---
 pkgs/games/sgt-puzzles/default.nix | 10 ++++++++--
 1 file changed, 8 insertions(+), 2 deletions(-)

diff --git a/pkgs/games/sgt-puzzles/default.nix b/pkgs/games/sgt-puzzles/default.nix
index 6718b3b0b5e6..0ebfbe71be92 100644
--- a/pkgs/games/sgt-puzzles/default.nix
+++ b/pkgs/games/sgt-puzzles/default.nix
@@ -1,8 +1,8 @@
-{stdenv, gtk3, pkgconfig, libX11, perl, fetchurl, automake115x, autoconf}:
+{stdenv, gtk3, makeWrapper, pkgconfig, libX11, perl, fetchurl, automake115x, autoconf}:
 let
   version = "20170228.1f613ba";
   buildInputs = [
-    gtk3 pkgconfig libX11 perl automake115x autoconf
+    gtk3 pkgconfig libX11 perl automake115x autoconf makeWrapper
   ];
 in
 stdenv.mkDerivation {
@@ -18,6 +18,12 @@ stdenv.mkDerivation {
     cp gamedesc.txt LICENCE README "$out/share/doc/sgtpuzzles"
     cp LICENCE "$out/share/doc/sgtpuzzles/LICENSE"
   '';
+  # gtk3 file dialog needs XDG_DATA_DIRS set correctly
+  preFixup = ''
+    for FILE in "$out"/bin/*; do
+      wrapProgram "$FILE" --prefix XDG_DATA_DIRS : "$GSETTINGS_SCHEMAS_PATH"
+    done
+  '';
   # SGT Puzzles use generic names like net, map, etc.
   # Create symlinks with sgt-puzzle- prefix for possibility of
   # disambiguation
