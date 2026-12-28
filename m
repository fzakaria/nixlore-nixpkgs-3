From: "Connor Baker" <ConnorBaker01@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 20/33] cudaPackages_13_5.raft: 26.08.00 -> 26.10.00
Date: Mon, 28 Dec 2026 03:58:36 +0000
Message-ID: <608339.patch.7d5f5171c901@nixpkgs.nixlore.dev>
In-Reply-To: <608339@nixpkgs.nixlore.dev>
References: <608339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608339/commits/7d5f5171c9013b9332ecb27fc99524cf5f7da4c9
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261228035836.Mcqe51naObAO0v2WvxAHBrfQe6l3XDUMhvj_LdRHjm0@z>

Assisted-by: Freehand (OpenAI gpt-6.3-astra)
---
 pkgs/development/cuda-modules/packages/raft.nix | 17 ++++++++++-------
 1 file changed, 10 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/cuda-modules/packages/raft.nix b/pkgs/development/cuda-modules/packages/raft.nix
index e0ddf7d499a0..d57e6f31561d 100644
--- a/pkgs/development/cuda-modules/packages/raft.nix
+++ b/pkgs/development/cuda-modules/packages/raft.nix
@@ -6,10 +6,8 @@
   cuda_cudart,
   cuda_nvcc,
   cuda_profiler_api,
-  cudaAtLeast,
   cudaMajorMinorVersion,
   cudaNamePrefix,
-  cudaOlder,
   fetchFromGitHub,
   fetchpatch,
   flags,
@@ -28,7 +26,7 @@
 backendStdenv.mkDerivation (finalAttrs: {
   name = "${cudaNamePrefix}-${finalAttrs.pname}-${finalAttrs.version}";
   pname = "raft";
-  version = "26.08.00";
+  version = if cudaMajorMinorVersion == "13.5" then "26.10.00" else "26.08.00";
 
   __structuredAttrs = true;
   strictDeps = true;
@@ -37,7 +35,10 @@ backendStdenv.mkDerivation (finalAttrs: {
     owner = "NVIDIA";
     repo = "raft";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-ugDqK4ZyfCU1eRkg6FJ/a4Yx/KI93xHyv0M3uOEuBbY=";
+    hash = lib.getAttr finalAttrs.version {
+      "26.10.00" = "sha256-61bHzgkuZGBYOC7wdQGRUiMouPVYCAA10YISqsOsEWE=";
+      "26.08.00" = "sha256-ugDqK4ZyfCU1eRkg6FJ/a4Yx/KI93xHyv0M3uOEuBbY=";
+    };
   };
 
   patches = [
@@ -121,9 +122,11 @@ backendStdenv.mkDerivation (finalAttrs: {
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
       # https://docs.rapids.ai/install#system-req
       {
