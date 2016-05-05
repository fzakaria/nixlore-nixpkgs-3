From: "Sven Keidel" <svenkeidel@googlemail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Move fonts directory to brogues share directory
Date: Thu, 05 May 2016 19:12:43 +0000
Message-ID: <15244.patch.024289001211@nixpkgs.nixlore.dev>
In-Reply-To: <15244@nixpkgs.nixlore.dev>
References: <15244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15244/commits/024289001211b0cd5b06ad9ce7fcf9b94b071b9e
X-GitHub-Login: svenkeidel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/brogue/default.nix | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/games/brogue/default.nix b/pkgs/games/brogue/default.nix
index 0c89c84b1d32..c401809b5a69 100644
--- a/pkgs/games/brogue/default.nix
+++ b/pkgs/games/brogue/default.nix
@@ -12,7 +12,7 @@ stdenv.mkDerivation rec {
   prePatch = ''
     sed -i Makefile -e 's,LIBTCODDIR=.*,LIBTCODDIR=${libtcod},g' \
                     -e 's,sdl-config,${SDL}/bin/sdl-config,g'
-    sed -i src/platform/tcod-platform.c -e "s,fonts/font,$out/bin/fonts/font,g"
+    sed -i src/platform/tcod-platform.c -e "s,fonts/font,$out/share/brogue/fonts/font,g"
     make clean
     rm -rf src/libtcod*
   '';
@@ -20,8 +20,9 @@ stdenv.mkDerivation rec {
   buildInputs = [ SDL ncurses binutils libtcod ];
 
   installPhase = ''
-    mkdir -p $out/bin
-    cp -r bin/* $out/bin/
+    install -m 555 -D bin/brogue $out/bin/brogue
+    mkdir -p $out/share/brogue
+    cp -r bin/fonts $out/share/brogue/
   '';
 
   meta = with stdenv.lib; {
