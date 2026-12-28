From: "Connor Baker" <ConnorBaker01@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/34] python3Packages.cuda-tile: 1.7.0 -> 1.9.0
Date: Mon, 28 Dec 2026 03:58:30 +0000
Message-ID: <608339.patch.4ccc5d6b4d65@nixpkgs.nixlore.dev>
In-Reply-To: <608339@nixpkgs.nixlore.dev>
References: <608339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608339/commits/4ccc5d6b4d6588d7f2d3ffb26a92b9078b5033f0
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261228035830.rES4UdBi4hJS3ZGlS0i3WOz1Zpt_2fPwKlozRpvu0jQ@z>

Assisted-by: Freehand (OpenAI gpt-6.3-astra)
---
 .../python-modules/cuda-tile/default.nix      | 12 ++++-------
 .../xla_ffi-include-python-first.patch        | 21 -------------------
 2 files changed, 4 insertions(+), 29 deletions(-)
 delete mode 100644 pkgs/development/python-modules/cuda-tile/xla_ffi-include-python-first.patch

diff --git a/pkgs/development/python-modules/cuda-tile/default.nix b/pkgs/development/python-modules/cuda-tile/default.nix
index 0913a3a60dfc..4705509ababc 100644
--- a/pkgs/development/python-modules/cuda-tile/default.nix
+++ b/pkgs/development/python-modules/cuda-tile/default.nix
@@ -41,7 +41,7 @@ let
     else
       "${addDriverRunpath.driverLink}/lib";
 
-  # https://github.com/NVIDIA/cutile-python/blob/v1.7.0/cmake/FetchXLAHeaders.cmake#L5-L6
+  # https://github.com/NVIDIA/cutile-python/blob/v1.9.0/cmake/FetchXLAHeaders.cmake#L5-L6
   xla = fetchFromGitHub {
     owner = "openxla";
     repo = "xla";
@@ -51,20 +51,16 @@ let
 in
 buildPythonPackage.override { stdenv = cudaPackages.backendStdenv; } (finalAttrs: {
   pname = "cuda-tile";
-  version = "1.7.0";
+  version = "1.9.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "NVIDIA";
     repo = "cutile-python";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-mO5VOusQg6wYzrvkD9SB74O6g5fOnyEdCIIKBkjC7s4=";
+    hash = "sha256-KvyVHVN37N9dBNAP+jZUgEbJJFB5m/L9ovy/dIPEnQ8=";
   };
 
-  patches = [
-    ./xla_ffi-include-python-first.patch
-  ];
-
   postPatch = ''
     substituteInPlace pyproject.toml \
       --replace-fail "setuptools==84.0.0" "setuptools"
@@ -188,7 +184,7 @@ buildPythonPackage.override { stdenv = cudaPackages.backendStdenv; } (finalAttrs
     description = "Programming model for writing parallel kernels for NVIDIA GPUs";
     homepage = "https://docs.nvidia.com/cuda/cutile-python/";
     downloadPage = "https://github.com/NVIDIA/cutile-python";
-    changelog = "https://docs.nvidia.com/cuda/cutile-python/generated/release_notes.html";
+    changelog = "https://github.com/NVIDIA/cutile-python/blob/${finalAttrs.src.tag}/CHANGELOG.md";
     license = lib.licenses.asl20;
     maintainers = with lib.maintainers; [
       GaetanLepage
diff --git a/pkgs/development/python-modules/cuda-tile/xla_ffi-include-python-first.patch b/pkgs/development/python-modules/cuda-tile/xla_ffi-include-python-first.patch
deleted file mode 100644
index dbd23d81d14f..000000000000
--- a/pkgs/development/python-modules/cuda-tile/xla_ffi-include-python-first.patch
+++ /dev/null
@@ -1,21 +0,0 @@
-Include Python.h before any glibc header in xla_ffi.cpp
-
-g++ defines _GNU_SOURCE, so glibc 2.44's features.h now defines
-_POSIX_C_SOURCE/_XOPEN_SOURCE. xla_ffi.cpp includes c_api.h (-> stdint.h ->
-features.h) before py.h/Python.h, so Python's pyconfig.h then redefines
-those macros, which the project's -Werror turns into a build failure.
-
-Include Python.h first so pyconfig.h sets the macros before features.h,
-which #undefs before redefining them.
-
---- a/cext/xla_ffi.cpp
-+++ b/cext/xla_ffi.cpp
-@@ -2,6 +2,8 @@
- //
- // SPDX-License-Identifier: Apache-2.0
- 
-+#include <Python.h>
-+
- #ifdef _WIN32
- 
- #include "xla/ffi/api/c_api.h"
