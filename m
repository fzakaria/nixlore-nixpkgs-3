From: "repparw" <ubritos@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] openmpi: fix CUDA detection by linking against the driver stub
Date: Wed, 16 Dec 2026 17:30:38 +0000
Message-ID: <603291.patch.c5208fb32224@nixpkgs.nixlore.dev>
In-Reply-To: <603291@nixpkgs.nixlore.dev>
References: <603291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603291/commits/c5208fb32224c9608ec8a47863592a8382986960
X-GitHub-Login: repparw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes: https://github.com/NixOS/nixpkgs/issues/423154
Assisted-by: OpenAI Codex (GPT-6.3-astra)
---
 pkgs/by-name/op/openmpi/package.nix | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/op/openmpi/package.nix b/pkgs/by-name/op/openmpi/package.nix
index 4a66205e170f..0deea9c1d621 100644
--- a/pkgs/by-name/op/openmpi/package.nix
+++ b/pkgs/by-name/op/openmpi/package.nix
@@ -141,7 +141,10 @@ stdenv.mkDerivation (finalAttrs: {
     # https://www.open-mpi.org/faq/?category=buildcuda
     # NOTE: Open MPI requires the header files specifically, which are in the `include` output.
     (lib.withFeatureAs cudaSupport "cuda" (lib.getOutput "include" cudaPackages.cuda_cudart))
-    (lib.withFeatureAs cudaSupport "cuda-libdir" "${lib.getLib cudaPackages.cuda_cudart}/lib")
+    # Configure checks for cuMemFree in libcuda, provided at build time by the driver stub.
+    (lib.withFeatureAs cudaSupport "cuda-libdir"
+      "${lib.getOutput "stubs" cudaPackages.cuda_cudart}/lib/stubs"
+    )
     (lib.enableFeature cudaSupport "dlopen")
     (lib.withFeatureAs rocmSupport "rocm" rocmPackages.clr)
     (lib.withFeatureAs fabricSupport "psm2" (lib.getDev libpsm2))
@@ -261,6 +264,10 @@ stdenv.mkDerivation (finalAttrs: {
 
       # Create an mpi.pc symlink for scalapack
       ln -s $dev/lib/pkgconfig/ompi.pc $dev/lib/pkgconfig/mpi.pc
+    ''
+    + lib.optionalString cudaSupport ''
+      # Configure can silently disable CUDA even with --with-cuda.
+      grep -Fx '#define MPIX_CUDA_AWARE_SUPPORT 1' "$dev/include/openmpi/mpiext/mpiext_cuda_c.h"
     '';
 
   postFixup = ''
