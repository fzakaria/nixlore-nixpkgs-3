From: "Matthew Bauer" <mjbauer95@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] 0ad: add macos support
Date: Wed, 23 May 2018 03:35:25 +0000
Message-ID: <40958.patch.d6111ba7d37b@nixpkgs.nixlore.dev>
In-Reply-To: <40958@nixpkgs.nixlore.dev>
References: <40958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40958/commits/d6111ba7d37bc7890a8a19231cec939b67936f85
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../tools/misc/premake/default.nix            |  2 +-
 pkgs/games/0ad/data.nix                       |  2 +-
 pkgs/games/0ad/default.nix                    |  7 +++--
 pkgs/games/0ad/game.nix                       | 28 ++++++++-----------
 4 files changed, 18 insertions(+), 21 deletions(-)

diff --git a/pkgs/development/tools/misc/premake/default.nix b/pkgs/development/tools/misc/premake/default.nix
index 770c80710953..fe20e52da5cf 100644
--- a/pkgs/development/tools/misc/premake/default.nix
+++ b/pkgs/development/tools/misc/premake/default.nix
@@ -26,7 +26,7 @@ stdenv.mkDerivation {
     homepage = http://industriousone.com/premake;
     description = "A simple build configuration and project generation tool using lua";
     license = stdenv.lib.licenses.bsd3;
-    platforms = platforms.linux;
+    platforms = platforms.unix;
     maintainers = [ maintainers.bjornfor ];
   };
 }
diff --git a/pkgs/games/0ad/data.nix b/pkgs/games/0ad/data.nix
index 20921a61b8c1..637a9423889d 100644
--- a/pkgs/games/0ad/data.nix
+++ b/pkgs/games/0ad/data.nix
@@ -19,7 +19,7 @@ stdenv.mkDerivation rec {
     description = "A free, open-source game of ancient warfare -- data files";
     homepage = "https://play0ad.com/";
     license = licenses.cc-by-sa-30;
-    platforms = platforms.linux;
+    platforms = platforms.all;
     hydraPlatforms = [];
   };
 }
diff --git a/pkgs/games/0ad/default.nix b/pkgs/games/0ad/default.nix
index d53942766bb2..f95e423cd2c2 100644
--- a/pkgs/games/0ad/default.nix
+++ b/pkgs/games/0ad/default.nix
@@ -1,10 +1,13 @@
-{ wxGTK, newScope }:
+{ wxGTK, newScope, darwin }:
 
 let
   callPackage = newScope self;
 
   self = {
-    zeroad-unwrapped = callPackage ./game.nix { inherit wxGTK; };
+    zeroad-unwrapped = callPackage ./game.nix {
+      inherit wxGTK;
+      inherit (darwin.apple_sdk.frameworks) CoreServices;
+    };
 
     zeroad-data = callPackage ./data.nix { };
 
diff --git a/pkgs/games/0ad/game.nix b/pkgs/games/0ad/game.nix
index 0cf1b6f5e671..2d738ffcb101 100644
--- a/pkgs/games/0ad/game.nix
+++ b/pkgs/games/0ad/game.nix
@@ -2,8 +2,9 @@
 , pkgconfig, spidermonkey_38, boost, icu, libxml2, libpng, libsodium
 , libjpeg, zlib, curl, libogg, libvorbis, enet, miniupnpc
 , openal, libGLU_combined, xproto, libX11, libXcursor, nspr, SDL2
-, gloox, nvidia-texture-tools
+, gloox, nvidia-texture-tools, premake5
 , withEditor ? true, wxGTK ? null
+, CoreServices
 }:
 
 assert withEditor -> wxGTK != null;
@@ -17,14 +18,15 @@ stdenv.mkDerivation rec {
     sha256 = "0qz1sg4n5y766qwgi63drrrx6k17kk0rcnn9a4a9crllk2vf78fg";
   };
 
-  nativeBuildInputs = [ python2 perl pkgconfig ];
+  nativeBuildInputs = [ python2 perl pkgconfig premake5 ];
 
   buildInputs = [
     spidermonkey_38 boost icu libxml2 libpng libjpeg
     zlib curl libogg libvorbis enet miniupnpc openal
     libGLU_combined xproto libX11 libXcursor nspr SDL2 gloox
     nvidia-texture-tools libsodium
-  ] ++ lib.optional withEditor wxGTK;
+  ] ++ lib.optional withEditor wxGTK
+    ++ lib.optionals stdenv.isDarwin [ CoreServices ];
 
   NIX_CFLAGS_COMPILE = [
     "-I${xproto}/include/X11"
@@ -40,35 +42,27 @@ stdenv.mkDerivation rec {
   '';
 
   configurePhase = ''
-    # Delete shipped libraries which we don't need.
-    rm -rf libraries/source/{enet,miniupnpc,nvtt,spidermonkey}
-
     # Workaround invalid pkgconfig name for mozjs
     mkdir pkgconfig
     ln -s ${spidermonkey_38}/lib/pkgconfig/* pkgconfig/mozjs-38.pc
     PKG_CONFIG_PATH="$PWD/pkgconfig:$PKG_CONFIG_PATH"
 
     # Update Makefiles
-    pushd build/workspaces
-    ./update-workspaces.sh \
+    (cd build/premake && premake5 \
+      --file="premake5.lua" \
+      --outpath="../.." \
       --with-system-nvtt \
       --with-system-mozjs38 \
-      ${lib.optionalString withEditor "--enable-atlas"} \
+      ${lib.optionalString withEditor "--atlas"} \
       --bindir="$out"/bin \
       --libdir="$out"/lib/0ad \
       --without-tests \
-      -j $NIX_BUILD_CORES
-    popd
-
-    # Move to the build directory.
-    pushd build/workspaces/gcc
+      gmake)
   '';
 
   enableParallelBuilding = true;
 
   installPhase = ''
-    popd
-
     # Copy executables.
     install -Dm755 binaries/system/pyrogenesis "$out"/bin/0ad
     ${lib.optionalString withEditor ''
@@ -93,6 +87,6 @@ stdenv.mkDerivation rec {
       gpl2 lgpl21 mit cc-by-sa-30
       licenses.zlib # otherwise masked by pkgs.zlib
     ];
-    platforms = subtractLists platforms.i686 platforms.linux;
+    platforms = platforms.unix;
   };
 }
