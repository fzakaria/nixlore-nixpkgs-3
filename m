From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 027/100] python3Packages.cuda-core: 1.3.0 -> 1.3.1
Date: Mon, 28 Dec 2026 00:55:03 +0000
Message-ID: <608285.patch.1aa5bd979d2d@nixpkgs.nixlore.dev>
In-Reply-To: <608285@nixpkgs.nixlore.dev>
References: <608285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608285/commits/1aa5bd979d2d4f175d1934b5901eb62e7adf6e00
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
