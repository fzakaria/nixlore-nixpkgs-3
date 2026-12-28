From: "Connor Baker" <ConnorBaker01@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 33/34] python3Packages.cuda-tile: drop unused numba-cuda test dependency
Date: Mon, 28 Dec 2026 03:58:49 +0000
Message-ID: <608339.patch.015c67decc02@nixpkgs.nixlore.dev>
In-Reply-To: <608339@nixpkgs.nixlore.dev>
References: <608339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608339/commits/015c67decc0240747535880007446fc0ed5e8945
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261228035849.-NeQeHrhcCkC7kSjYL_1Uq5JkB9RcjqQzITEAhHC7UI@z>

Assisted-by: Freehand (OpenAI gpt-6.3-astra)
---
 pkgs/development/python-modules/cuda-tile/default.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/development/python-modules/cuda-tile/default.nix b/pkgs/development/python-modules/cuda-tile/default.nix
index 3006308bcb15..3f8a66679d56 100644
--- a/pkgs/development/python-modules/cuda-tile/default.nix
+++ b/pkgs/development/python-modules/cuda-tile/default.nix
@@ -21,7 +21,6 @@
   # tests
   cupy,
   llvm,
-  numba-cuda,
   numpy,
   pytest-benchmark,
   pytest-env,
@@ -133,7 +132,6 @@ buildPythonPackage.override { stdenv = cudaPackages.backendStdenv; } (finalAttrs
   nativeCheckInputs = [
     cupy
     llvm # FileCheck, for the MLIR tests
-    numba-cuda
     numpy
     pytest-benchmark
     pytest-env
