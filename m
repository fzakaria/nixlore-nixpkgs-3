From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.cuda-core: 1.3.0 -> 1.3.1
Date: Sun, 13 Dec 2026 14:09:23 +0000
Message-ID: <601871.patch.1aa5bd979d2d@nixpkgs.nixlore.dev>
In-Reply-To: <601871@nixpkgs.nixlore.dev>
References: <601871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601871/commits/1aa5bd979d2d4f175d1934b5901eb62e7adf6e00
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/NVIDIA/cuda-python/compare/cuda-core-v1.3.0...cuda-core-v1.3.1

Changelog: https://nvidia.github.io/cuda-python/cuda-core/latest/release/1.3.1-notes.html
---
 pkgs/development/python-modules/cuda-core/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/cuda-core/default.nix b/pkgs/development/python-modules/cuda-core/default.nix
index 4f8b2220ff78..e4f8885511ab 100644
--- a/pkgs/development/python-modules/cuda-core/default.nix
+++ b/pkgs/development/python-modules/cuda-core/default.nix
@@ -35,7 +35,7 @@
 }:
 buildPythonPackage.override { stdenv = cudaPackages.backendStdenv; } (finalAttrs: {
   pname = "cuda-core";
-  version = "1.3.0";
+  version = "1.3.1";
   pyproject = true;
 
   src = fetchFromGitHub {
@@ -44,7 +44,7 @@ buildPythonPackage.override { stdenv = cudaPackages.backendStdenv; } (finalAttrs
     tag = "cuda-core-v${finalAttrs.version}";
     # The build requires the pinned CCCL submodule (cuda_core/third_party/cccl)
     fetchSubmodules = true;
-    hash = "sha256-6flY8rPwBH+t9KuCkQsulfXDX1ZPY/kxe1uxN0IjbQ0=";
+    hash = "sha256-OrTUzRta747/aJsXBGkncHs7gfiVAyOzhaFO0ZtKIas=";
   };
 
   sourceRoot = "${finalAttrs.src.name}/cuda_core";
