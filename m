From: "Nikolay Amiantov" <ab@fmap.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] openmw-tes3mp: make build parallel
Date: Tue, 25 Jul 2017 18:39:28 +0000
Message-ID: <27646.patch.5a763b10aac8@nixpkgs.nixlore.dev>
In-Reply-To: <27646@nixpkgs.nixlore.dev>
References: <27646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27646/commits/5a763b10aac8cac7382ca3b8d73c7e9b20316226
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/openmw/tes3mp.nix | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/games/openmw/tes3mp.nix b/pkgs/games/openmw/tes3mp.nix
index c8d5722d9600..275f6cc396e0 100644
--- a/pkgs/games/openmw/tes3mp.nix
+++ b/pkgs/games/openmw/tes3mp.nix
@@ -56,8 +56,9 @@ in stdenv.mkDerivation rec {
 
   dontUseCmakeConfigure = true;
 
-  buildInputs = [ cmake boost ffmpeg qtbase bullet mygui_ openscenegraph SDL2 unshield openal libXt
-    fakegit makeWrapper ncurses mesa_noglu ];
+  nativeBuildInputs = [ cmake makeWrapper fakegit ];
+  buildInputs = [ boost ffmpeg qtbase bullet mygui_ openscenegraph SDL2 unshield openal libXt
+    ncurses mesa_noglu ];
 
   buildPhase = ''
     mkdir dependencies keepers
@@ -71,7 +72,7 @@ in stdenv.mkDerivation rec {
     substituteInPlace tes3mp-deploy.sh \
       --replace "-DBUILD_OPENCS=OFF" "-DBUILD_OPENCS=OFF -DCMAKE_INSTALL_PREFIX=$out"
     patchShebangs tes3mp-deploy.sh
-    echo y | ./tes3mp-deploy.sh -i #-c 1
+    echo y | ./tes3mp-deploy.sh -i -c $NIX_BUILD_CORES
   '';
 
   installPhase = ''
