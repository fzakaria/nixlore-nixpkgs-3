From: "Graham Christensen" <graham@grahamc.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 010/100] arrayfire: python -> python2
Date: Sat, 11 Jan 2020 23:12:34 +0000
Message-ID: <77535.patch.d09dc7e3d6fa@nixpkgs.nixlore.dev>
In-Reply-To: <77535@nixpkgs.nixlore.dev>
References: <77535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77535/commits/d09dc7e3d6fa4989eb634fd440afc25a6e219d90
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/arrayfire/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/arrayfire/default.nix b/pkgs/development/libraries/arrayfire/default.nix
index 21e93a8cd492..d6ec9b48fcfd 100644
--- a/pkgs/development/libraries/arrayfire/default.nix
+++ b/pkgs/development/libraries/arrayfire/default.nix
@@ -1,7 +1,7 @@
 { stdenv, fetchurl, fetchFromGitHub, cmake, pkgconfig
 , cudatoolkit, opencl-clhpp, ocl-icd, fftw, fftwFloat, mkl
 , blas, openblas, boost, mesa, libGLU, libGL
-, freeimage, python, clfft, clblas
+, freeimage, python2, clfft, clblas
 , doxygen, buildDocs ? false
 }:
 
@@ -44,7 +44,7 @@ in stdenv.mkDerivation rec {
   nativeBuildInputs = [
     cmake
     pkgconfig
-    python
+    python2
   ];
 
   buildInputs = [
