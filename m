From: "Matthew Bauer" <mjbauer95@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/8] arrayfire: remove mkl
Date: Tue, 31 Mar 2020 18:58:43 +0000
Message-ID: <83888.patch.98fb0ede7038@nixpkgs.nixlore.dev>
In-Reply-To: <83888@nixpkgs.nixlore.dev>
References: <83888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83888/commits/98fb0ede70388016a664e4d9b6543a95a79dd221
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is unfree.
---
 pkgs/development/libraries/arrayfire/default.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/arrayfire/default.nix b/pkgs/development/libraries/arrayfire/default.nix
index e637aab48b22..9dd4b1b93a9d 100644
--- a/pkgs/development/libraries/arrayfire/default.nix
+++ b/pkgs/development/libraries/arrayfire/default.nix
@@ -1,5 +1,5 @@
 { stdenv, fetchurl, fetchFromGitHub, cmake, pkgconfig
-, opencl-clhpp, ocl-icd, fftw, fftwFloat, mkl
+, opencl-clhpp, ocl-icd, fftw, fftwFloat
 , blas, lapack, boost, mesa, libGLU, libGL
 , freeimage, python, clfft, clblas
 , doxygen, buildDocs ? false
@@ -46,7 +46,6 @@ stdenv.mkDerivation rec {
 
   buildInputs = [
     opencl-clhpp fftw fftwFloat
-    mkl
     blas lapack
     libGLU libGL
     mesa freeimage
