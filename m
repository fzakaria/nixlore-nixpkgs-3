From: "Bignaux Ronan" <ronan@aimao.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] add better name and meta.platforms
Date: Mon, 05 Feb 2018 12:51:02 +0000
Message-ID: <34623.patch.cc90698468ae@nixpkgs.nixlore.dev>
In-Reply-To: <34623@nixpkgs.nixlore.dev>
References: <34623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34623/commits/cc90698468ae2cf4882d45c0c844fe9e949f9310
X-GitHub-Login: bignaux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/assaultcube/default.nix | 18 +++++++++++-------
 pkgs/games/assaultcube/launcher.sh |  2 +-
 2 files changed, 12 insertions(+), 8 deletions(-)

diff --git a/pkgs/games/assaultcube/default.nix b/pkgs/games/assaultcube/default.nix
index 2ab84f7a74e4..8fec56fa1b99 100644
--- a/pkgs/games/assaultcube/default.nix
+++ b/pkgs/games/assaultcube/default.nix
@@ -1,4 +1,4 @@
-{ fetchFromGitHub, stdenv, makeDesktopItem, enet, openal, pkgconfig, libogg,
+{ fetchFromGitHub, stdenv, makeDesktopItem, openal, pkgconfig, libogg,
   libvorbis, SDL, SDL_image, makeWrapper, zlib,
   client ? true, server ? true }:
 
@@ -7,12 +7,15 @@ with stdenv.lib;
 stdenv.mkDerivation rec {
 
   # master branch has legacy (1.2.0.2) protocol 1201 and gcc 6 fix.
-  name = "assaultcube";
+  pname = "assaultcube";
+  version = "01052017";
+  name = "${pname}-${version}";
 
   meta = {
     description = "Fast and fun first-person-shooter based on the Cube fps";
     homepage = http://assault.cubers.net;
     maintainers = [ maintainers.genesis ];
+    platforms = platforms.linux ++ platforms.darwin;
     license = stdenv.lib.licenses.zlib;
   };
 
@@ -24,18 +27,19 @@ stdenv.mkDerivation rec {
   };
 
   # ${branch} not accepted as a value ?
+  # TODO: write a functional BUNDLED_ENET option and restore it in deps.
   patches = [ ./assaultcube-next.patch ];
 
   nativeBuildInputs = [ pkgconfig ];
 
   # add optional for server only ?
-  buildInputs = [ makeWrapper enet openal SDL SDL_image libogg libvorbis zlib ];
+  buildInputs = [ makeWrapper openal SDL SDL_image libogg libvorbis zlib ];
 
   #makeFlags = [ "CXX=g++" ];
 
   targets = (optionalString server "server") + (optionalString client " client");
   buildPhase = ''
-    BUNDLED_ENET=NO make -C source/src ${targets}
+    make -C source/src ${targets}
   '';
 
   desktop = makeDesktopItem {
@@ -45,10 +49,10 @@ stdenv.mkDerivation rec {
     genericName = "First-person shooter";
     categories = "Application;Game;ActionGame;Shooter";
     icon = "assaultcube.png";
-    exec = "${name}";
+    exec = "${pname}";
   };
 
-  gamedatadir = "/share/games/${name}";
+  gamedatadir = "/share/games/${pname}";
 
   installPhase = ''
 
@@ -72,7 +76,7 @@ stdenv.mkDerivation rec {
 
     if (test -e source/src/ac_server) then
       cp source/src/ac_server $bindir
-      ln -s $bindir/${name} $bindir/${name}-server
+      ln -s $bindir/${pname} $bindir/${pname}-server
     fi
     '';
 }
diff --git a/pkgs/games/assaultcube/launcher.sh b/pkgs/games/assaultcube/launcher.sh
index 3dacf2e2bd03..331cb861f66c 100644
--- a/pkgs/games/assaultcube/launcher.sh
+++ b/pkgs/games/assaultcube/launcher.sh
@@ -9,7 +9,7 @@ case $(basename "$0") in
     BINARYPATH=@out@/bin/ac_server
     ;;
   assaultcube)
-    CUBE_OPTIONS="--home=${HOME}/.assaultcube_v1.2/ --init"
+    CUBE_OPTIONS="--home=${HOME}/.assaultcube/v1.2next --init"
     BINARYPATH=@out@/bin/ac_client
     ;;
   *) echo "$0" is not supported.
