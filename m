From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.transformer-engine: 2.21.0 -> 2.22.0
Date: Sat, 19 Dec 2026 17:00:25 +0000
Message-ID: <604728.patch.8e3af1339747@nixpkgs.nixlore.dev>
In-Reply-To: <604728@nixpkgs.nixlore.dev>
References: <604728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604728/commits/8e3af1339747d63050af5807fd74fcb19ac442b3
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/NVIDIA/TransformerEngine/compare/v2.21.0...v2.22.0

Changelog: https://github.com/NVIDIA/TransformerEngine/releases/tag/v2.22.0
---
 .../transformer-engine/cuda-libs-paths.patch        | 13 +++++++------
 .../python-modules/transformer-engine/default.nix   | 11 +++++++----
 2 files changed, 14 insertions(+), 10 deletions(-)

diff --git a/pkgs/development/python-modules/transformer-engine/cuda-libs-paths.patch b/pkgs/development/python-modules/transformer-engine/cuda-libs-paths.patch
index 4a56aeea0770..0111a4c33e20 100644
--- a/pkgs/development/python-modules/transformer-engine/cuda-libs-paths.patch
+++ b/pkgs/development/python-modules/transformer-engine/cuda-libs-paths.patch
@@ -1,11 +1,12 @@
 diff --git a/transformer_engine/common/__init__.py b/transformer_engine/common/__init__.py
-index e47a6f11..7245456e 100644
+index 1c55083f..e93097de 100644
 --- a/transformer_engine/common/__init__.py
 +++ b/transformer_engine/common/__init__.py
-@@ -253,77 +253,7 @@ def _cuda_runtime_major(cuda_runtime: ctypes.CDLL) -> Optional[int]:
+@@ -314,78 +314,7 @@ def _cuda_runtime_major(cuda_runtime: ctypes.CDLL) -> Optional[int]:
+ @functools.lru_cache(maxsize=None)
  def _nvidia_cudart_include_dir(cuda_major_version: int) -> str:
      """Returns the include directory for cuda_runtime.h if exists in python environment."""
- 
+-
 -    # This is primarily here to support editable installs. cuda_runtime.cpp handles the
 -    # resolution for install via wheel or when using the shared library ABI directly.
 -
@@ -81,7 +82,7 @@ index e47a6f11..7245456e 100644
  
  
  @functools.lru_cache(maxsize=None)
-@@ -393,18 +323,9 @@ if "NVTE_PROJECT_BUILDING" not in os.environ or bool(int(os.getenv("NVTE_RELEASE
+@@ -501,18 +430,9 @@ if "NVTE_PROJECT_BUILDING" not in os.environ or bool(int(os.getenv("NVTE_RELEASE
      # `_load_cuda_library` is used for packages that must be loaded
      # during runtime. Both system and pypi packages are searched
      # and an error is thrown if not found.
@@ -101,5 +102,5 @@ index e47a6f11..7245456e 100644
 +    _NVRTC_LIB_CTYPES = ctypes.CDLL("@libnvrtc_so@", mode=ctypes.RTLD_GLOBAL)
 +    _CURAND_LIB_CTYPES = ctypes.CDLL("@libcurand_so@", mode=ctypes.RTLD_GLOBAL)
  
-     _TE_LIB_CTYPES = _load_core_library()
- 
+     # Prepare CuTeDSL backend for on-demand compilation via TVM-FFI if user enables it.
+     if os.environ.get("NVTE_ENABLE_CUTEDSL_BACKEND", "0") != "0":
diff --git a/pkgs/development/python-modules/transformer-engine/default.nix b/pkgs/development/python-modules/transformer-engine/default.nix
index 2220943f2774..72d409bb60c3 100644
--- a/pkgs/development/python-modules/transformer-engine/default.nix
+++ b/pkgs/development/python-modules/transformer-engine/default.nix
@@ -15,7 +15,6 @@
   # build-system
   cmake,
   ninja,
-  nvidia-cudnn-frontend,
   pybind11,
   setuptools,
   # jax-only
@@ -29,6 +28,7 @@
 
   # dependencies
   importlib-metadata,
+  nvidia-cudnn-frontend,
   packaging,
   pydantic,
   # pytorch-only:
@@ -99,7 +99,7 @@ let
 in
 buildPythonPackage.override { stdenv = backendStdenv; } (finalAttrs: {
   pname = "transformer-engine";
-  version = "2.21.0";
+  version = "2.22.0";
   pyproject = true;
 
   src = fetchFromGitHub {
@@ -108,7 +108,7 @@ buildPythonPackage.override { stdenv = backendStdenv; } (finalAttrs: {
     tag = "v${finalAttrs.version}";
     # Their CMakeLists.txt does not easily let us inject dependencies
     fetchSubmodules = true;
-    hash = "sha256-vncBah8PBZGxnVI5XcWTHFZiHQHaQ1Sjo1ZI+9di4kk=";
+    hash = "sha256-bevqzm7abqIV0PNVhSnlGF84m4ZKLonxoHx1ZxgOdPg=";
   };
 
   patches = optionals cudaSupport [
@@ -130,7 +130,7 @@ buildPythonPackage.override { stdenv = backendStdenv; } (finalAttrs: {
     ''
       substituteInPlace pyproject.toml \
         --replace-fail "pybind11[global]" "pybind11" \
-        --replace-fail '"pip", "torch>=2.1", "jax>=0.5.0", "flax>=0.7.1",' ""
+        --replace-fail '"pip", "torch>=2.8", "jax>=0.5.3", "flax>=0.7.1",' ""
     ''
     # Hardcode the path to the output store path that transformer_engine will use to import
     # - libtransformer_engine.so
@@ -259,6 +259,9 @@ buildPythonPackage.override { stdenv = backendStdenv; } (finalAttrs: {
     packaging
     pydantic
   ]
+  ++ optionals (withJax || withPytorch) [
+    nvidia-cudnn-frontend
+  ]
   ++ optionals withJax [
     flax
     jax
