From: "Connor Baker" <ConnorBaker01@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 19/34] cudaPackages_13_5.rmm: 26.08.00 -> 26.10.00
Date: Mon, 28 Dec 2026 03:58:35 +0000
Message-ID: <608339.patch.81af060859f1@nixpkgs.nixlore.dev>
In-Reply-To: <608339@nixpkgs.nixlore.dev>
References: <608339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608339/commits/81af060859f12e62911ac303fb80d2d11c557847
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261228035835.q5mHBbpS94RjGDbFSjNJ6ACpIhqHULVtfcjhXOnQTnk@z>

Assisted-by: Freehand (OpenAI gpt-6.3-astra)
---
 pkgs/development/cuda-modules/packages/rmm.nix | 17 ++++++++++-------
 1 file changed, 10 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/cuda-modules/packages/rmm.nix b/pkgs/development/cuda-modules/packages/rmm.nix
index 5a68baa66ee7..1acd56749cf9 100644
--- a/pkgs/development/cuda-modules/packages/rmm.nix
+++ b/pkgs/development/cuda-modules/packages/rmm.nix
@@ -5,10 +5,8 @@
   cmake,
   cuda_cudart,
   cuda_nvcc,
-  cudaAtLeast,
   cudaMajorMinorVersion,
   cudaNamePrefix,
-  cudaOlder,
   fetchFromGitHub,
   flags,
   gitUpdater,
@@ -23,7 +21,7 @@
 backendStdenv.mkDerivation (finalAttrs: {
   name = "${cudaNamePrefix}-${finalAttrs.pname}-${finalAttrs.version}";
   pname = "rmm";
-  version = "26.08.00";
+  version = if cudaMajorMinorVersion == "13.5" then "26.10.00" else "26.08.00";
 
   __structuredAttrs = true;
   strictDeps = true;
@@ -32,7 +30,10 @@ backendStdenv.mkDerivation (finalAttrs: {
     owner = "rapidsai";
     repo = "rmm";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-NcTUF//6t/1+x2X1X4izPQpeC0BXHnulvgLMn/1ya3M=";
+    hash = lib.getAttr finalAttrs.version {
+      "26.10.00" = "sha256-DAOKxn/2MtMJyHxH2pL0hAoWGIvu+HtIFDNpPsUco2k=";
+      "26.08.00" = "sha256-NcTUF//6t/1+x2X1X4izPQpeC0BXHnulvgLMn/1ya3M=";
+    };
   };
 
   sourceRoot = "${finalAttrs.src.name}/cpp";
@@ -93,9 +94,11 @@ backendStdenv.mkDerivation (finalAttrs: {
     };
     platformAssertions = [
       {
-        # rapids-cmake 26.08 finds CCCL with `EXACT`, so the CCCL 3.5.0 shipped with CUDA 13.5 is rejected.
-        message = "RAPIDS 26.08 requires CCCL 3.4.3, shipped with CUDA 13.4 (found ${cudaMajorMinorVersion})";
-        assertion = cudaAtLeast "13.4" && cudaOlder "13.5";
+        message = "RAPIDS requires CUDA 13.4 (CCCL 3.4.3) or 13.5 (CCCL 3.5.0) (found ${cudaMajorMinorVersion})";
+        assertion = lib.elem cudaMajorMinorVersion [
+          "13.4"
+          "13.5"
+        ];
       }
     ];
   };
