From: "Alexander Lebedev" <lebastr@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] colmap: fix pull request #67759
Date: Fri, 30 Aug 2019 12:01:11 +0000
Message-ID: <67759.patch.a911e0eba652@nixpkgs.nixlore.dev>
In-Reply-To: <67759@nixpkgs.nixlore.dev>
References: <67759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67759/commits/a911e0eba652264e6d4365b6cd6dc062d5224bb5
X-GitHub-Login: lebastr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../science/misc/colmap/default.nix           | 23 +++++++++++--------
 pkgs/top-level/all-packages.nix               |  2 +-
 2 files changed, 14 insertions(+), 11 deletions(-)

diff --git a/pkgs/applications/science/misc/colmap/default.nix b/pkgs/applications/science/misc/colmap/default.nix
index d488125a9f2f..beeae9f5db15 100644
--- a/pkgs/applications/science/misc/colmap/default.nix
+++ b/pkgs/applications/science/misc/colmap/default.nix
@@ -1,14 +1,14 @@
-{ stdenv, lib, fetchFromGitHub, cmake, boost, ceres-solver, eigen,
-  freeimage, glog, libGLU, glew, qt5,
+{ mkDerivation, lib, fetchFromGitHub, cmake, boost, ceres-solver, eigen,
+  freeimage, glog, libGLU, glew, qtbase,
   cudaSupport ? false, cudatoolkit ? null }:
 
 assert !cudaSupport || cudatoolkit != null;
 
-let boost_static = boost.override {enableStatic = true; };
+let boost_static = boost.override { enableStatic = true; };
 in 
-stdenv.mkDerivation rec {
+mkDerivation rec {
   version = "3.5";
-  name = "colmap-" + version;
+  pname = "colmap";
   src = fetchFromGitHub {
      owner = "colmap";
      repo = "colmap";
@@ -17,14 +17,17 @@ stdenv.mkDerivation rec {
   };
   
   buildInputs = [ boost_static ceres-solver eigen freeimage
-                  glog libGLU glew
-		  qt5.qtbase ] ++
-		  lib.optionals cudaSupport [ cudatoolkit ];
+                  eigen freeimage glog libGLU glew qtbase ] ++
+		  lib.optional cudaSupport cudatoolkit;
 
   nativeBuildInputs = [ cmake ];
 
-  meta = with stdenv.lib; {
-    description = "COLMAP is a general-purpose Structure-from-Motion (SfM) and Multi-View Stereo (MVS) pipeline with a graphical and command-line interface.";
+  meta = with lib; {
+    description = "COLMAP - Structure-From-Motion and Multi-View Stereo pipeline";
+    longDescription = ''
+       COLMAP is a general-purpose Structure-from-Motion (SfM) and Multi-View Stereo (MVS) pipeline
+       with a graphical and command-line interface.
+    '';
     homepage = https://colmap.github.io/index.html;
     license = licenses.bsd2;
     platforms = platforms.linux;
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 203690b55a4e..ed2882ec2586 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -7371,7 +7371,7 @@ in
 
   colm = callPackage ../development/compilers/colm { };
 
-  colmap = callPackage ../applications/science/misc/colmap { };
+  colmap = libsForQt5.callPackage ../applications/science/misc/colmap { };
   colmapWithCuda = colmap.override { cudaSupport = true; };
 
   chickenPackages_4 = callPackage ../development/compilers/chicken/4 { };
