From: "Tuomas Tynkkynen" <tuomas@tuxera.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 070/100] megaglest: Fix build
Date: Tue, 16 Aug 2016 22:19:54 +0000
Message-ID: <17783.patch.39d442868cb3@nixpkgs.nixlore.dev>
In-Reply-To: <17783@nixpkgs.nixlore.dev>
References: <17783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17783/commits/39d442868cb33ee85671cfcc400b16b5209efdfd
X-GitHub-Login: RamKromberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm guessing SDL propagated all this previously.
---
 pkgs/games/megaglest/default.nix | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/games/megaglest/default.nix b/pkgs/games/megaglest/default.nix
index a514cec7edcb..b2a1fd499dff 100644
--- a/pkgs/games/megaglest/default.nix
+++ b/pkgs/games/megaglest/default.nix
@@ -1,14 +1,14 @@
-{ stdenv, fetchgit, cmake, git, curl, SDL, xercesc, openal, lua
+{ stdenv, fetchgit, cmake, pkgconfig, git, curl, SDL, xercesc, openal, lua, vlc
 , libjpeg, wxGTK, cppunit, ftgl, glew, libogg, libvorbis, buildEnv, libpng
-, fontconfig, freetype, xorg, makeWrapper, bash, which, gnome3, mesa_glu
-, mesa_drivers }:
+, fontconfig, freetype, xorg, makeWrapper, bash, which, gnome3, mesa_glu, glib
+}:
 let
   version = "3.9.2";
   lib-env = buildEnv {
     name = "megaglest-lib-env";
     paths = [ SDL xorg.libSM xorg.libICE xorg.libX11 xorg.libXext
       xercesc openal libvorbis lua libjpeg libpng curl fontconfig ftgl freetype
-      stdenv.cc.cc glew mesa_glu mesa_drivers wxGTK ];
+      stdenv.cc.cc glew mesa_glu wxGTK ];
   };
   path-env = buildEnv {
     name = "megaglest-path-env";
@@ -24,8 +24,8 @@ stdenv.mkDerivation {
     sha256 = "1406ns1533x5678d91s2xxxv19q7r238zsaxr37c6mv5jrx7s5jv";
   };
 
-  buildInputs = [ cmake git curl SDL xercesc openal lua libjpeg wxGTK
-    cppunit ftgl glew libogg libvorbis makeWrapper mesa_glu mesa_drivers ];
+  buildInputs = [ cmake pkgconfig git curl SDL xercesc openal lua libpng libjpeg vlc wxGTK
+    glib cppunit fontconfig freetype ftgl glew libogg libvorbis makeWrapper mesa_glu ];
 
   configurePhase = ''
     cmake -DCMAKE_INSTALL_PREFIX=$out -DBUILD_MEGAGLEST_TESTS=ON
