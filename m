From: "repparw" <ubritos@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] colmapWithCuda: enable CUDA in Ceres for dense bundle adjustment
Date: Wed, 23 Dec 2026 17:31:07 +0000
Message-ID: <606553.patch.85c9a57af0b1@nixpkgs.nixlore.dev>
In-Reply-To: <606553@nixpkgs.nixlore.dev>
References: <606553@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606553/commits/85c9a57af0b11faec3c2866fbd825372d45cca49
X-GitHub-Login: repparw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Related-to: https://github.com/NixOS/nixpkgs/issues/571610
Assisted-by: OpenAI Codex (GPT-6.3-astra)
---
 pkgs/by-name/co/colmap/package.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/co/colmap/package.nix b/pkgs/by-name/co/colmap/package.nix
index 32ea1b0886e2..7e02068916e8 100644
--- a/pkgs/by-name/co/colmap/package.nix
+++ b/pkgs/by-name/co/colmap/package.nix
@@ -43,11 +43,13 @@ assert lib.assertMsg (casparSupport -> cudaSupport) "colmap: casparSupport requi
 
 let
   stdenv' = if cudaSupport then cudaPackages.backendStdenv else stdenv;
+  ceres =
+    if cudaSupport then ceres-solver.override { inherit cudaSupport cudaPackages; } else ceres-solver;
 
   depsAlsoForPycolmap = [
     boost
     eigen
-    ceres-solver
+    ceres
     openimageio
     glog
     libGLU
@@ -146,7 +148,7 @@ stdenv'.mkDerivation (finalAttrs: {
 
   buildInputs = [
     boost
-    ceres-solver
+    ceres
     eigen
     openimageio
     glog
