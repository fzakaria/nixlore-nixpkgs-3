From: "James Cook" <jcook@cs.berkeley.edu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] mesa: Use autoreconfHook.
Date: Wed, 24 Oct 2012 08:41:39 +0000
Message-ID: <171.patch.ebf80609bc8b@nixpkgs.nixlore.dev>
In-Reply-To: <171@nixpkgs.nixlore.dev>
References: <171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171/commits/ebf80609bc8b8dc7f1bb495dc0ba6fc58b0df537
X-GitHub-Login: falsifian
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/mesa/default.nix | 10 ++++------
 1 file changed, 4 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/libraries/mesa/default.nix b/pkgs/development/libraries/mesa/default.nix
index 0b30a2485407..3ccb40894bab 100644
--- a/pkgs/development/libraries/mesa/default.nix
+++ b/pkgs/development/libraries/mesa/default.nix
@@ -1,5 +1,5 @@
-{ stdenv, fetchurl, autoconf, automake, libtool, flex, bison, pkgconfig, libdrm, file, expat, makedepend
-, llvm
+{ stdenv, fetchurl, autoconf, automake, autoreconfHook, libtool
+, flex, bison, pkgconfig, libdrm, file, expat, makedepend, llvm
 , libXxf86vm, libXfixes, libXdamage, glproto, dri2proto, libX11, libxcb, libXext
 , libXt, udev, enableTextureFloats ? false
 , python, libxml2Python }:
@@ -29,14 +29,12 @@ stdenv.mkDerivation {
     # Texture floats are patented, see docs/patents.txt
     + stdenv.lib.optionalString enableTextureFloats " --enable-texture-float";
 
-  buildInputs = [ autoconf automake libtool expat libdrm libXxf86vm libXfixes libXdamage glproto dri2proto
-    llvm
+  buildInputs = [ autoconf automake autoreconfHook libtool
+    expat libdrm libXxf86vm libXfixes libXdamage glproto dri2proto llvm
     libxml2Python libX11 libXext libxcb libXt udev ];
 
   buildNativeInputs = [ pkgconfig python makedepend file flex bison ];
 
-  preConfigure = "./autogen.sh";
-
   enableParallelBuilding = true;
 
   passthru = { inherit libdrm; };
