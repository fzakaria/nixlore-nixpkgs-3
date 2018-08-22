From: =?utf-8?q?Andr=C3=A9-Patrick_Bubel?= <code@apb.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] simgear: Use version 3.4 of OpenSceneGraph
Date: Wed, 22 Aug 2018 21:51:46 +0000
Message-ID: <45487.patch.2be9f3517135@nixpkgs.nixlore.dev>
In-Reply-To: <45487@nixpkgs.nixlore.dev>
References: <45487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45487/commits/2be9f3517135af5f3605d21042d85f3172b65d40
X-GitHub-Login: Moredread
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Simgear doesn't build with OpenSceneGraph 3.5 or later.
---
 pkgs/development/libraries/simgear/default.nix | 15 +++++++++++++--
 1 file changed, 13 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/simgear/default.nix b/pkgs/development/libraries/simgear/default.nix
index 28b96d17aa60..67436ad6b112 100644
--- a/pkgs/development/libraries/simgear/default.nix
+++ b/pkgs/development/libraries/simgear/default.nix
@@ -1,9 +1,20 @@
-{ stdenv, fetchurl, plib, freeglut, xproto, libX11, libXext, xextproto, libXi
+{ stdenv, fetchurl, fetchFromGitHub, plib, freeglut, xproto, libX11, libXext, xextproto, libXi
 , inputproto, libICE, libSM, libXt, libXmu, libGLU_combined, boost, zlib, libjpeg, freealut
 , openscenegraph, openal, expat, cmake, apr
 , curl
 }:
 
+let
+  openscenegraph-git = openscenegraph.overrideAttrs (oldAttrs: {
+    name = "openscenegraph-3.4.1";
+    src = fetchFromGitHub {
+      owner = "openscenegraph";
+      repo = "OpenSceneGraph";
+      rev = "OpenSceneGraph-3.4.1";
+      sha256 = "1fbzg1ihjpxk6smlq80p3h3ggllbr16ihd2fxpfwzam8yr8yxip9";
+    };
+  });
+in
 stdenv.mkDerivation rec {
   name = "simgear-${version}";
   version = "2017.3.1";
@@ -16,7 +27,7 @@ stdenv.mkDerivation rec {
 
   buildInputs = [ plib freeglut xproto libX11 libXext xextproto libXi inputproto
                   libICE libSM libXt libXmu libGLU_combined boost zlib libjpeg freealut
-                  openscenegraph openal expat cmake apr curl ];
+                  openscenegraph-git openal expat cmake apr curl ];
 
   enableParallelBuilding = true;
 
