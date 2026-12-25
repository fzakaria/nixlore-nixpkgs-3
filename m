From: "repparw" <ubritos@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] cudaPackages.cuda_cudart: expose CRT headers to host compilers on CUDA 12
Date: Fri, 25 Dec 2026 22:27:10 +0000
Message-ID: <607420.patch.7b48f5a4b864@nixpkgs.nixlore.dev>
In-Reply-To: <607420@nixpkgs.nixlore.dev>
References: <607420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607420/commits/7b48f5a4b864cb94a08039c11819f653a5d88728
X-GitHub-Login: repparw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261225222710.dRLSP_Vkqj268Hj5jJ8PyJ0RXn1xH9Lp3jEonZ7i4sQ@z>

Fixes: https://github.com/NixOS/nixpkgs/issues/279872
Assisted-by: OpenAI Codex (GPT-6.3-astra)
---
 .../cuda-modules/packages/cuda_cudart.nix     | 48 ++++++++++++-------
 1 file changed, 30 insertions(+), 18 deletions(-)

diff --git a/pkgs/development/cuda-modules/packages/cuda_cudart.nix b/pkgs/development/cuda-modules/packages/cuda_cudart.nix
index a186f5a7f59d..17c5dc8d8c4e 100644
--- a/pkgs/development/cuda-modules/packages/cuda_cudart.nix
+++ b/pkgs/development/cuda-modules/packages/cuda_cudart.nix
@@ -1,8 +1,7 @@
-# TODO(@connorbaker): cuda_cudart.dev depends on crt/host_config.h, which is from
-# (getDev cuda_nvcc). It would be nice to be able to encode that.
 {
   _cuda,
   addDriverRunpath,
+  backendStdenv,
   buildRedist,
   cccl,
   cuda_compat,
@@ -11,7 +10,21 @@
   cudaAtLeast,
   lib,
   pkg-config,
+  runCommand,
 }:
+let
+  # Before CUDA 13 the CRT headers ship with NVCC. Copy just those headers
+  # so a host compiler can use cuda_runtime_api.h without pulling in NVCC.
+  crtHeaders =
+    if cudaAtLeast "13.0" then
+      lib.getOutput "include" cuda_crt
+    else
+      runCommand "${cuda_nvcc.name}-crt-headers" { meta.license = cuda_nvcc.meta.license; } ''
+        mkdir -p "$out/include"
+        cp -r ${cuda_nvcc}/include/crt "$out/include/"
+        cp ${cuda_nvcc}/LICENSE "$out/"
+      '';
+in
 buildRedist (finalAttrs: {
   redistName = "cuda";
   pname = "cuda_cudart";
@@ -35,22 +48,11 @@ buildRedist (finalAttrs: {
   # When cuda_compat is available, propagate it.
   # NOTE: `cuda_compat` can be disabled by setting the package to `null`. This is useful in cases where
   # the host OS has a recent enough CUDA driver that the compatibility library isn't needed.
-  propagatedBuildInputs =
-    # TODO(@SomeoneSerge): Consider propagating `crt/host_config.h`, but only
-    # once we managed to split out `cuda_nvcc`'s headers into a separate output
-    #
-    # TODO(@connorbaker): Check that the dependency offset for this is correct.
-    #
-    # [ (lib.getInclude cuda_nvcc) ]
-
-    # TODO(@connorbaker): From CUDA 13.0, crt/host_config.h is in cuda_crt
-    lib.optionals (cudaAtLeast "13.0") [ (lib.getOutput "include" cuda_crt) ]
-    # Add the dependency on CCCL's include directory.
-    # - nv/target
-    # TODO(@connorbaker): Check that the dependency offset for this is correct.
-    ++ [ (lib.getOutput "include" cccl) ]
-    # NOTE: cuda_compat may be null or unavailable
-    ++ lib.optionals (cuda_compat.meta.available or false) [ cuda_compat ];
+  propagatedBuildInputs = [
+    crtHeaders
+    (lib.getOutput "include" cccl) # nv/target
+  ]
+  ++ lib.optionals (cuda_compat.meta.available or false) [ cuda_compat ];
 
   allowFHSReferences = false;
 
@@ -106,6 +108,16 @@ buildRedist (finalAttrs: {
   # "Never again", cf. https://github.com/NixOS/nixpkgs/pull/457424
   disallowedRequisites = [ (lib.getBin cuda_nvcc) ];
 
+  passthru.tests.host-headers = backendStdenv.mkDerivation {
+    name = "${finalAttrs.finalPackage.name}-host-headers";
+    strictDeps = true;
+    buildInputs = [ finalAttrs.finalPackage ];
+    buildCommand = ''
+      echo '#include <cuda_runtime_api.h>' | $CXX -x c++ -fsyntax-only -
+      touch "$out"
+    '';
+  };
+
   meta = {
     description = "CUDA Runtime";
     pkgConfigModules = [
