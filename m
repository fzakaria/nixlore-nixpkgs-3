From: "Connor Baker" <ConnorBaker01@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 29/33] python3Packages.cupy: 14.2.0 -> 14.3.0
Date: Mon, 28 Dec 2026 03:58:45 +0000
Message-ID: <608339.patch.9fde98a38b11@nixpkgs.nixlore.dev>
In-Reply-To: <608339@nixpkgs.nixlore.dev>
References: <608339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608339/commits/9fde98a38b11fdd2fa176dfdd5066b14f6478795
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261228035845.JUnYgkTJbRjm31dTBiqgdVEanDYo_vV4K80E1IcB2eg@z>

Assisted-by: Freehand (OpenAI gpt-6.3-astra)
---
 .../python-modules/cupy/default.nix           | 99 ++++++++++++++-----
 .../cupy/link-static-libraries.patch          | 14 +--
 2 files changed, 79 insertions(+), 34 deletions(-)

diff --git a/pkgs/development/python-modules/cupy/default.nix b/pkgs/development/python-modules/cupy/default.nix
index 8d68a027f657..7750a6d1b486 100644
--- a/pkgs/development/python-modules/cupy/default.nix
+++ b/pkgs/development/python-modules/cupy/default.nix
@@ -5,7 +5,8 @@
   fetchFromGitHub,
 
   # build-system
-  cython,
+  cython_3_2,
+  packaging,
   setuptools,
 
   # nativeBuildInputs
@@ -13,13 +14,31 @@
   writableTmpDirAsHomeHook,
 
   # dependencies
-  numpy,
+  cuda-bindings,
+  cuda-core,
   cuda-pathfinder,
+  numpy,
+  nvmath-python,
 }:
-
+let
+  useCudaPython = cudaPackages.cudaAtLeast "13.5" && !nvmath-python.meta.broken;
+  cudaLibraries = lib.mapAttrs (name: pkg: "${lib.getLib pkg}/lib/lib${name}.so") (
+    with cudaPackages;
+    {
+      cublas = libcublas;
+      cusolver = libcusolver;
+      cusparse = libcusparse;
+      curand = libcurand;
+      inherit nccl;
+      cutensor = libcutensor;
+      cutensorMg = libcutensor;
+      cusparseLt = libcusparse_lt;
+    }
+  );
+in
 buildPythonPackage.override { stdenv = cudaPackages.backendStdenv; } (finalAttrs: {
   pname = "cupy";
-  version = "14.2.0";
+  version = "14.3.0";
   pyproject = true;
 
   src = fetchFromGitHub {
@@ -27,7 +46,7 @@ buildPythonPackage.override { stdenv = cudaPackages.backendStdenv; } (finalAttrs
     repo = "cupy";
     tag = "v${finalAttrs.version}";
     fetchSubmodules = true;
-    hash = "sha256-EYje+FnIVIsd+rVrCkwXXyLp6jnPTTFpuRRri88XK0k=";
+    hash = "sha256-ZzxP9XeThiiuJLuM7/TluKCig8l2Ofcfib5CqpX3Z6o=";
   };
 
   patches = [
@@ -37,15 +56,8 @@ buildPythonPackage.override { stdenv = cudaPackages.backendStdenv; } (finalAttrs
   ];
 
   postPatch =
-    # Relax cython constraint
-    ''
-      substituteInPlace pyproject.toml \
-        --replace-fail \
-          '"Cython>=3.2,<3.3",' \
-          '"Cython>=3.2",'
-    ''
     # Inject absolute path to nvcc instead of relying on runtime discovery heuristics
-    + ''
+    ''
       substituteInPlace cupy/_environment.py \
         --replace-fail \
           "nvcc_path = os.environ.get('NVCC', None)" \
@@ -53,19 +65,45 @@ buildPythonPackage.override { stdenv = cudaPackages.backendStdenv; } (finalAttrs
     ''
     # Inject absolute path to CUDA libraries which get disovered at runtime
     + ''
-      substituteInPlace cupy/_core/core.pyx \
+      substituteInPlace cupy/_core/core.pyx cupy/cuda/jitify.pyx cupy/fft/_callback.pyx \
         --replace-fail \
-          "_cuda_include_dir = find_nvidia_header_directory('cudart')" \
-          "_cuda_include_dir = '${lib.getInclude cudaPackages.cuda_cudart}/include'"
+          "find_nvidia_header_directory('cudart')" \
+          "'${lib.getInclude cudaPackages.cuda_cudart}/include'"
 
       substituteInPlace cupy/cuda/__init__.py \
         --replace-fail \
           "from cuda import pathfinder" \
           "from ctypes import CDLL" \
+        --replace-fail \
+          'pathfinder.load_nvidia_dynamic_lib("nvrtc")' \
+          'CDLL("${lib.getLib cudaPackages.cuda_nvrtc}/lib/libnvrtc.so")' \
+        --replace-fail \
+          "except pathfinder.DynamicLibNotFoundError as e:" \
+          "except OSError as e:" \
         --replace-fail \
           'pathfinder.load_nvidia_dynamic_lib("cufft")' \
           'CDLL("${lib.getLib cudaPackages.libcufft}/lib/libcufft.so")'
 
+      substituteInPlace cupy_backends/cuda/libs/__init__.py \
+        --replace-fail \
+          "from cuda import pathfinder as _pathfinder" \
+          "from ctypes import CDLL as _CDLL" \
+        --replace-fail \
+          "_pathfinder.load_nvidia_dynamic_lib(pathfinder_name)" \
+          'if pathfinder_name in ("cusparse", "cusolver"):
+                          _CDLL("${lib.getLib cudaPackages.libnvjitlink}/lib/libnvJitLink.so")
+                      _CDLL(${builtins.toJSON cudaLibraries}[pathfinder_name])' \
+        --replace-fail \
+          "except _pathfinder.DynamicLibNotFoundError as e:" \
+          "except OSError as e:"
+
+      substituteInPlace cupy/fft/_fft_nvmath.py \
+        --replace-fail \
+          "from nvmath.bindings import cufft as nvmath_cufft" \
+          'from ctypes import CDLL
+      CDLL("${lib.getLib cudaPackages.libcufft}/lib/libcufft.so")
+      from nvmath.bindings import cufft as nvmath_cufft'
+
       substituteInPlace cupy/cuda/cufft.pyx \
         --replace-fail \
           "from cuda import pathfinder" \
@@ -88,16 +126,15 @@ buildPythonPackage.override { stdenv = cudaPackages.backendStdenv; } (finalAttrs
           "handle = loaded_dl._handle_uint" \
           "handle = loaded_dl._handle"
 
+      substituteInPlace cupy_backends/cuda/libs/{_cnvrtc.pxi,cusolver.pyx,cusparse.pyx} \
+        --replace-fail "from cuda import pathfinder" "from ctypes import CDLL" \
+        --replace-fail "loaded_dl._handle_uint" "loaded_dl._handle"
       substituteInPlace cupy_backends/cuda/libs/_cnvrtc.pxi \
-        --replace-fail \
-          "from cuda import pathfinder" \
-          "from ctypes import CDLL" \
-        --replace-fail \
-          "loaded_dl = pathfinder.load_nvidia_dynamic_lib('nvrtc')" \
-          "loaded_dl = CDLL('${lib.getLib cudaPackages.cuda_nvrtc}/lib/libnvrtc.so')" \
-        --replace-fail \
-          "handle = loaded_dl._handle_uint" \
-          "handle = loaded_dl._handle"
+        --replace-fail "pathfinder.load_nvidia_dynamic_lib('nvrtc')" "CDLL('${lib.getLib cudaPackages.cuda_nvrtc}/lib/libnvrtc.so')"
+      substituteInPlace cupy_backends/cuda/libs/cusolver.pyx \
+        --replace-fail "pathfinder.load_nvidia_dynamic_lib('cusolver')" "CDLL('${cudaLibraries.cusolver}')"
+      substituteInPlace cupy_backends/cuda/libs/cusparse.pyx \
+        --replace-fail "pathfinder.load_nvidia_dynamic_lib('cusparse')" "CDLL('${cudaLibraries.cusparse}')"
 
       substituteInPlace cupy/cuda/compiler.py \
         --replace-fail \
@@ -106,6 +143,8 @@ buildPythonPackage.override { stdenv = cudaPackages.backendStdenv; } (finalAttrs
     '';
 
   env = {
+    CUPY_USE_CUDA_PYTHON = if useCudaPython then "1" else "0";
+    CUPY_INCLUDE_PATH = "${lib.getInclude cudaPackages.cuda_cudart}/include";
     LDFLAGS = toString [
       # Fake libcuda.so (the real one is deployed impurely)
       "-L${lib.getOutput "stubs" cudaPackages.cuda_cudart}/lib/stubs"
@@ -125,7 +164,8 @@ buildPythonPackage.override { stdenv = cudaPackages.backendStdenv; } (finalAttrs
   enableParallelBuilding = true;
 
   build-system = [
-    cython
+    cython_3_2
+    packaging
     setuptools
   ];
 
@@ -157,6 +197,11 @@ buildPythonPackage.override { stdenv = cudaPackages.backendStdenv; } (finalAttrs
   dependencies = [
     cuda-pathfinder
     numpy
+  ]
+  ++ lib.optionals useCudaPython [
+    cuda-bindings
+    cuda-core
+    nvmath-python
   ];
 
   pythonImportsCheck = [
@@ -170,7 +215,7 @@ buildPythonPackage.override { stdenv = cudaPackages.backendStdenv; } (finalAttrs
 
   meta = {
     description = "NumPy-compatible matrix library accelerated by CUDA";
-    homepage = "https://cupy.chainer.org/";
+    homepage = "https://cupy.dev/";
     changelog = "https://github.com/cupy/cupy/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.mit;
     platforms = [
diff --git a/pkgs/development/python-modules/cupy/link-static-libraries.patch b/pkgs/development/python-modules/cupy/link-static-libraries.patch
index 6615ba50b3af..a6c2e80a36c6 100644
--- a/pkgs/development/python-modules/cupy/link-static-libraries.patch
+++ b/pkgs/development/python-modules/cupy/link-static-libraries.patch
@@ -4,15 +4,15 @@ finds them in the (nix) `buildInputs`.
 
 --- a/install/cupy_builder/cupy_setup_build.py
 +++ b/install/cupy_builder/cupy_setup_build.py
-@@ -423,10 +423,7 @@
+@@ -406,10 +406,7 @@
+             continue
 
          s = copy.deepcopy(settings)
-         if not no_cuda:
--            s['libraries'] = module.libraries
--            s['extra_objects'] = [
--                _find_static_library(name) for name in module.static_libraries
--            ]
-+            s['libraries'] = module.static_libraries + module.libraries
+-        s['libraries'] = module.libraries
+-        s['extra_objects'] = [
+-            _find_static_library(name) for name in module.static_libraries
+-        ]
++        s['libraries'] = module.static_libraries + module.libraries
 
          compile_args = s.setdefault('extra_compile_args', [])
          link_args = s.setdefault('extra_link_args', [])
