From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cudaPackages.cuda-bindings: 12.9.7 -> 12.9.11
Date: Sun, 13 Dec 2026 14:27:16 +0000
Message-ID: <601876.patch.f0c181b213b8@nixpkgs.nixlore.dev>
In-Reply-To: <601876@nixpkgs.nixlore.dev>
References: <601876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601876/commits/f0c181b213b8a7da27de929ab8404e792bde451c
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/NVIDIA/cuda-python/compare/v12.9.7...v12.9.11

Changelog: https://github.com/NVIDIA/cuda-python/compare/v12.9.7...v12.9.11
---
 .../python-modules/cuda-bindings/12_9.nix     |  14 +-
 .../python-modules/cuda-bindings/default.nix  |  16 +-
 .../patch-nvidia-libs-paths_12_9.patch        | 179 +++++++++++-------
 3 files changed, 133 insertions(+), 76 deletions(-)

diff --git a/pkgs/development/python-modules/cuda-bindings/12_9.nix b/pkgs/development/python-modules/cuda-bindings/12_9.nix
index 9578583e75b4..275f0ac4556d 100644
--- a/pkgs/development/python-modules/cuda-bindings/12_9.nix
+++ b/pkgs/development/python-modules/cuda-bindings/12_9.nix
@@ -3,11 +3,15 @@
   cudaLibPaths,
 }:
 {
-  version = "12.9.7";
-  sourceHash = "sha256-782NIynBe3YiBozwt6c/K60wOXwEJlRllLXyC9+XQLc=";
+  version = "12.9.11";
+  # The CUDA 12 bindings moved to their own source root in 12.9.11
+  # https://github.com/NVIDIA/cuda-python/pull/3172
+  sourceDir = "cuda_bindings_12";
+  sourceHash = "sha256-2ITFNF/DqrXORH9wVzlBQZIelqebPniR2uqW2RnSMRQ=";
 
   nvidiaLibsPatch = replaceVars ./patch-nvidia-libs-paths_12_9.patch {
     inherit (cudaLibPaths)
+      libcuda
       libcudart
       libcufile
       libnvfatbin
@@ -23,6 +27,12 @@
     "cuda.bindings.nvml"
   ];
 
+  disabledTestPaths = [
+    # Tests the build backend from the source tree, which preCheck removes, causing:
+    #   FileNotFoundError: [Errno 2] No such file or directory: '.../cuda/bindings/cydriver.pxd'
+    "tests/test_build_hooks.py"
+  ];
+
   disabledTests = [
     # sysfs cpu topology is not available in the sandbox, causing:
     #   cuda.bindings.nvml.UnknownError: Unknown Error
diff --git a/pkgs/development/python-modules/cuda-bindings/default.nix b/pkgs/development/python-modules/cuda-bindings/default.nix
index f3f449d0155e..771eab72f246 100644
--- a/pkgs/development/python-modules/cuda-bindings/default.nix
+++ b/pkgs/development/python-modules/cuda-bindings/default.nix
@@ -74,6 +74,11 @@ let
     .${cudaVersion} or (throw "Unsupported cuda-bindings version: ${cudaVersion}");
 
   inherit (cudaPackages) cudaOlder cudaAtLeast;
+
+  # Since 12.9.11 (CUDA 12) and 13.4 (CUDA 13), bindings are pre-generated (headers are no longer
+  # parsed at build time), libcuda is loaded from driver_linux.pyx and the project is licensed under
+  # Apache-2.0
+  hasPregeneratedBindings = cudaVersion == "12.9" || cudaAtLeast "13.4";
 in
 buildPythonPackage (finalAttrs: {
   pname = "cuda-bindings";
@@ -107,8 +112,8 @@ buildPythonPackage (finalAttrs: {
   sourceRoot = "${finalAttrs.src.name}/${versionSpecificAttrs.sourceDir or "cuda_bindings"}";
 
   postPatch =
-    # Since 13.4, libcuda is loaded from driver_linux.pyx, handled by nvidiaLibsPatch
-    lib.optionalString (cudaOlder "13.4") ''
+    # With pre-generated bindings, libcuda is loaded from driver_linux.pyx, handled by nvidiaLibsPatch
+    lib.optionalString (!hasPregeneratedBindings) ''
       substituteInPlace cuda/bindings/_internal/nvjitlink_linux.pyx \
         --replace-fail \
           "handle = dlopen('libcuda.so.1'" \
@@ -134,8 +139,7 @@ buildPythonPackage (finalAttrs: {
   ++ lib.optionals (cudaAtLeast "13.3") [
     cuda-pathfinder
   ]
-  # Since 13.4, bindings are pre-generated and headers are no longer parsed at build time
-  ++ lib.optionals (cudaOlder "13.4") [
+  ++ lib.optionals (!hasPregeneratedBindings) [
     pyclibrary
   ];
 
@@ -239,8 +243,8 @@ buildPythonPackage (finalAttrs: {
     homepage = "https://github.com/NVIDIA/cuda-python/tree/main/cuda_bindings";
     changelog = "https://nvidia.github.io/cuda-python/cuda-bindings/latest/release/${finalAttrs.version}-notes.html";
     license =
-      # Relicensed from the NVIDIA Software License to Apache-2.0 in 13.4
-      if cudaAtLeast "13.4" then lib.licenses.asl20 else lib.licenses.nvidiaCudaPython;
+      # Relicensed from the NVIDIA Software License to Apache-2.0 in 12.9.11 and 13.4
+      if hasPregeneratedBindings then lib.licenses.asl20 else lib.licenses.nvidiaCudaPython;
     maintainers = with lib.maintainers; [ GaetanLepage ];
   };
 })
diff --git a/pkgs/development/python-modules/cuda-bindings/patch-nvidia-libs-paths_12_9.patch b/pkgs/development/python-modules/cuda-bindings/patch-nvidia-libs-paths_12_9.patch
index 708fc169f13c..7da57d5e6f4f 100644
--- a/pkgs/development/python-modules/cuda-bindings/patch-nvidia-libs-paths_12_9.patch
+++ b/pkgs/development/python-modules/cuda-bindings/patch-nvidia-libs-paths_12_9.patch
@@ -1,17 +1,17 @@
-diff --git a/cuda_bindings/cuda/bindings/_internal/cufile_linux.pyx b/cuda_bindings/cuda/bindings/_internal/cufile_linux.pyx
-index 78ea77b283..0b875a6cd3 100644
---- a/cuda_bindings/cuda/bindings/_internal/cufile_linux.pyx
-+++ b/cuda_bindings/cuda/bindings/_internal/cufile_linux.pyx
-@@ -9,7 +9,7 @@ import threading
+diff --git a/cuda_bindings_12/cuda/bindings/_internal/cufile_linux.pyx b/cuda_bindings_12/cuda/bindings/_internal/cufile_linux.pyx
+index 0db971bae4c..b9335f3ad88 100644
+--- a/cuda_bindings_12/cuda/bindings/_internal/cufile_linux.pyx
++++ b/cuda_bindings_12/cuda/bindings/_internal/cufile_linux.pyx
+@@ -59,7 +59,7 @@ cdef object _cyb_symbol_lock = _cyb_threading.Lock()
+ from libc.stdint cimport uintptr_t
  
  from .utils import FunctionNotFoundError, NotSupportedError
- 
 -from cuda.pathfinder import load_nvidia_dynamic_lib
 +from ctypes import CDLL
  
- import cython
  
-@@ -95,7 +95,7 @@ cdef void* __cuFileSetParameterString = NULL
+ ###############################################################################
+@@ -182,7 +182,7 @@ cpdef _inspect_function_pointer(str name):
  
  
  cdef void* load_library() except* with gil:
@@ -20,20 +20,48 @@ index 78ea77b283..0b875a6cd3 100644
      return <void*>handle
  
  
-diff --git a/cuda_bindings/cuda/bindings/_internal/nvfatbin_linux.pyx b/cuda_bindings/cuda/bindings/_internal/nvfatbin_linux.pyx
-index f5a9bbd218..8271f7aa20 100644
---- a/cuda_bindings/cuda/bindings/_internal/nvfatbin_linux.pyx
-+++ b/cuda_bindings/cuda/bindings/_internal/nvfatbin_linux.pyx
-@@ -9,7 +9,7 @@ from libc.stdint cimport intptr_t, uintptr_t
- import threading
+diff --git a/cuda_bindings_12/cuda/bindings/_internal/driver_linux.pyx b/cuda_bindings_12/cuda/bindings/_internal/driver_linux.pyx
+index 03499e872d5..b9bde487b57 100644
+--- a/cuda_bindings_12/cuda/bindings/_internal/driver_linux.pyx
++++ b/cuda_bindings_12/cuda/bindings/_internal/driver_linux.pyx
+@@ -59,7 +59,7 @@ cdef object _cyb_symbol_lock = _cyb_threading.Lock()
+ from libc.stdint cimport uintptr_t
+ 
  from .utils import FunctionNotFoundError, NotSupportedError
+-from cuda.pathfinder import load_nvidia_dynamic_lib
++from ctypes import CDLL
+ 
+ 
+ ###############################################################################
+@@ -2540,7 +2540,13 @@ cpdef _inspect_function_pointer(str name):
+ 
+ 
+ cdef void* load_library() except* with gil:
+-    cdef uintptr_t handle = load_nvidia_dynamic_lib("cuda")._handle_uint
++    # Search like the dynamic linker would for a library with the driver link in its RUNPATH: LD_LIBRARY_PATH
++    # first (e.g. a host driver exposed by nixglhost or a container runtime), then the configured path.
++    cdef uintptr_t handle
++    try:
++        handle = CDLL("libcuda.so.1")._handle
++    except OSError:
++        handle = CDLL("@libcuda@/libcuda.so.1")._handle
+     return <void*>handle
+ 
+ 
+diff --git a/cuda_bindings_12/cuda/bindings/_internal/nvfatbin_linux.pyx b/cuda_bindings_12/cuda/bindings/_internal/nvfatbin_linux.pyx
+index 8458c8cd633..484fa97bba6 100644
+--- a/cuda_bindings_12/cuda/bindings/_internal/nvfatbin_linux.pyx
++++ b/cuda_bindings_12/cuda/bindings/_internal/nvfatbin_linux.pyx
+@@ -57,7 +57,7 @@ cdef object _cyb_symbol_lock = _cyb_threading.Lock()
+ from libc.stdint cimport uintptr_t
  
+ from .utils import FunctionNotFoundError, NotSupportedError
 -from cuda.pathfinder import load_nvidia_dynamic_lib
 +from ctypes import CDLL
  
  
  ###############################################################################
-@@ -73,7 +73,7 @@ cdef void* __nvFatbinAddTileIR = NULL
+@@ -141,7 +141,7 @@ cpdef _inspect_function_pointer(str name):
  
  
  cdef void* load_library() except* with gil:
@@ -42,20 +70,20 @@ index f5a9bbd218..8271f7aa20 100644
      return <void*>handle
  
  
-diff --git a/cuda_bindings/cuda/bindings/_internal/nvjitlink_linux.pyx b/cuda_bindings/cuda/bindings/_internal/nvjitlink_linux.pyx
-index d676aac372..ed3c000566 100644
---- a/cuda_bindings/cuda/bindings/_internal/nvjitlink_linux.pyx
-+++ b/cuda_bindings/cuda/bindings/_internal/nvjitlink_linux.pyx
-@@ -9,7 +9,7 @@ from libc.stdint cimport intptr_t, uintptr_t
- import threading
- from .utils import FunctionNotFoundError, NotSupportedError
+diff --git a/cuda_bindings_12/cuda/bindings/_internal/nvjitlink_linux.pyx b/cuda_bindings_12/cuda/bindings/_internal/nvjitlink_linux.pyx
+index c8273905e51..a3d9fd85a7a 100644
+--- a/cuda_bindings_12/cuda/bindings/_internal/nvjitlink_linux.pyx
++++ b/cuda_bindings_12/cuda/bindings/_internal/nvjitlink_linux.pyx
+@@ -60,7 +60,7 @@ cdef object _cyb_symbol_lock = _cyb_threading.Lock()
+ from libc.stdint cimport uintptr_t
  
+ from .utils import FunctionNotFoundError, NotSupportedError
 -from cuda.pathfinder import load_nvidia_dynamic_lib
 +from ctypes import CDLL
  
  
  ###############################################################################
-@@ -76,7 +76,7 @@ cdef void* __nvJitLinkVersion = NULL
+@@ -152,7 +152,7 @@ cpdef _inspect_function_pointer(str name):
  
  
  cdef void* load_library() except* with gil:
@@ -64,20 +92,20 @@ index d676aac372..ed3c000566 100644
      return <void*>handle
  
  
-diff --git a/cuda_bindings/cuda/bindings/_internal/nvml_linux.pyx b/cuda_bindings/cuda/bindings/_internal/nvml_linux.pyx
-index 51f6e8205b..1dd64a6d5e 100644
---- a/cuda_bindings/cuda/bindings/_internal/nvml_linux.pyx
-+++ b/cuda_bindings/cuda/bindings/_internal/nvml_linux.pyx
-@@ -10,7 +10,7 @@ import threading
+diff --git a/cuda_bindings_12/cuda/bindings/_internal/nvml_linux.pyx b/cuda_bindings_12/cuda/bindings/_internal/nvml_linux.pyx
+index d44f0d69c8b..4c80e1bcec3 100644
+--- a/cuda_bindings_12/cuda/bindings/_internal/nvml_linux.pyx
++++ b/cuda_bindings_12/cuda/bindings/_internal/nvml_linux.pyx
+@@ -57,7 +57,7 @@ cdef object _cyb_symbol_lock = _cyb_threading.Lock()
+ from libc.stdint cimport uintptr_t
  
  from .utils import FunctionNotFoundError, NotSupportedError
- 
 -from cuda.pathfinder import load_nvidia_dynamic_lib
 +from ctypes import CDLL
  
  
  ###############################################################################
-@@ -414,7 +414,13 @@ cdef void* __nvmlGpuInstanceSetVgpuSchedulerState_v2 = NULL
+@@ -873,7 +873,13 @@ cpdef _inspect_function_pointer(str name):
  
  
  cdef void* load_library() except* with gil:
@@ -92,42 +120,42 @@ index 51f6e8205b..1dd64a6d5e 100644
      return <void*>handle
  
  
-diff --git a/cuda_bindings/cuda/bindings/_internal/nvrtc_linux.pyx b/cuda_bindings/cuda/bindings/_internal/nvrtc_linux.pyx
-index d3eb62be13..6d5d093c1b 100644
---- a/cuda_bindings/cuda/bindings/_internal/nvrtc_linux.pyx
-+++ b/cuda_bindings/cuda/bindings/_internal/nvrtc_linux.pyx
-@@ -9,7 +9,7 @@ from libc.stdint cimport intptr_t, uintptr_t
- import threading
- from .utils import FunctionNotFoundError, NotSupportedError
+diff --git a/cuda_bindings_12/cuda/bindings/_internal/nvrtc_linux.pyx b/cuda_bindings_12/cuda/bindings/_internal/nvrtc_linux.pyx
+index 17c276a36b0..bbb82164dbe 100644
+--- a/cuda_bindings_12/cuda/bindings/_internal/nvrtc_linux.pyx
++++ b/cuda_bindings_12/cuda/bindings/_internal/nvrtc_linux.pyx
+@@ -57,7 +57,7 @@ cdef object _cyb_symbol_lock = _cyb_threading.Lock()
+ from libc.stdint cimport uintptr_t
  
+ from .utils import FunctionNotFoundError, NotSupportedError
 -from cuda.pathfinder import load_nvidia_dynamic_lib
 +from ctypes import CDLL
  
+ 
  ###############################################################################
- # Extern
-@@ -82,7 +82,7 @@ cdef void* __nvrtcGetPCHHeapSizeRequired = NULL
- cdef void* __nvrtcSetFlowCallback = NULL
+@@ -165,7 +165,7 @@ cpdef _inspect_function_pointer(str name):
+ 
  
  cdef void* load_library() except* with gil:
 -    cdef uintptr_t handle = load_nvidia_dynamic_lib("nvrtc")._handle_uint
 +    cdef uintptr_t handle = CDLL("@libnvrtc@/lib/libnvrtc.so")._handle
      return <void*>handle
  
- cdef int _init_nvrtc() except -1 nogil:
-diff --git a/cuda_bindings/cuda/bindings/_internal/nvvm_linux.pyx b/cuda_bindings/cuda/bindings/_internal/nvvm_linux.pyx
-index 03ade4f939..0385da3087 100644
---- a/cuda_bindings/cuda/bindings/_internal/nvvm_linux.pyx
-+++ b/cuda_bindings/cuda/bindings/_internal/nvvm_linux.pyx
-@@ -9,7 +9,7 @@ from libc.stdint cimport intptr_t, uintptr_t
- import threading
- from .utils import FunctionNotFoundError, NotSupportedError
  
+diff --git a/cuda_bindings_12/cuda/bindings/_internal/nvvm_linux.pyx b/cuda_bindings_12/cuda/bindings/_internal/nvvm_linux.pyx
+index 64109ec6573..0b42f7feaa4 100644
+--- a/cuda_bindings_12/cuda/bindings/_internal/nvvm_linux.pyx
++++ b/cuda_bindings_12/cuda/bindings/_internal/nvvm_linux.pyx
+@@ -57,7 +57,7 @@ cdef object _cyb_symbol_lock = _cyb_threading.Lock()
+ from libc.stdint cimport uintptr_t
+ 
+ from .utils import FunctionNotFoundError, NotSupportedError
 -from cuda.pathfinder import load_nvidia_dynamic_lib
 +from ctypes import CDLL
  
  
  ###############################################################################
-@@ -76,7 +76,7 @@ cdef void* __nvvmLLVMVersion = NULL
+@@ -145,7 +145,7 @@ cpdef _inspect_function_pointer(str name):
  
  
  cdef void* load_library() except* with gil:
@@ -136,31 +164,46 @@ index 03ade4f939..0385da3087 100644
      return <void*>handle
  
  
-diff --git a/cuda_bindings/cuda/bindings/cyruntime.pyx.in b/cuda_bindings/cuda/bindings/cyruntime.pyx.in
-index 5cd65fbd96..fbbcffbbb7 100644
---- a/cuda_bindings/cuda/bindings/cyruntime.pyx.in
-+++ b/cuda_bindings/cuda/bindings/cyruntime.pyx.in
-@@ -1874,7 +1874,7 @@ cdef cudaError_t cudaGraphicsVDPAURegisterOutputSurface(cudaGraphicsResource** r
- {{if True}}
+diff --git a/cuda_bindings_12/cuda/bindings/_internal/runtime_linux.pyx b/cuda_bindings_12/cuda/bindings/_internal/runtime_linux.pyx
+index 1e51d09a274..89b6f033e78 100644
+--- a/cuda_bindings_12/cuda/bindings/_internal/runtime_linux.pyx
++++ b/cuda_bindings_12/cuda/bindings/_internal/runtime_linux.pyx
+@@ -9,11 +9,19 @@ import os
  
  from libc.stdint cimport uintptr_t
+ 
 -from cuda.pathfinder import load_nvidia_dynamic_lib
 +from ctypes import CDLL
- {{if 'Windows' == platform.system()}}
- cimport cuda.bindings._lib.windll as windll
- {{else}}
-@@ -1884,11 +1884,11 @@ cimport cuda.bindings._lib.dlfcn as dlfcn
- cdef cudaError_t getLocalRuntimeVersion(int* runtimeVersion) except ?cudaErrorCallRequiresNewerDriver nogil:
-     # Load
+ cimport cuda.bindings._lib.dlfcn as dlfcn
+ cimport cuda.bindings._internal.runtime_ptds as ptds
+ cimport cython
+ 
++try:
++    CDLL("libcuda.so.1")
++except OSError:
++    try:
++        CDLL("@libcuda@/libcuda.so.1")
++    except OSError:
++        pass
++
+ 
+ ###############################################################################
+ # Per-thread default stream dispatch
+@@ -50,14 +58,14 @@ include "../_lib/cyruntime/cyruntime.pxi"
+ cdef cudaError_t _getLocalRuntimeVersion(int* runtimeVersion) except ?cudaErrorCallRequiresNewerDriver nogil:
+     # Load cudart dynamically to read its embedded version number.
      with gil:
 -        loaded_dl = load_nvidia_dynamic_lib("cudart")
-+        loaded_dl = CDLL("@libcudart@/lib/libcudart.so")
-         {{if 'Windows' == platform.system()}}
--        handle = <uintptr_t>loaded_dl._handle_uint
-+        handle = <uintptr_t>loaded_dl._handle
-         {{else}}
 -        handle = <void *><uintptr_t>loaded_dl._handle_uint
++        loaded_dl = CDLL("@libcudart@/lib/libcudart.so")
 +        handle = <void *><uintptr_t>loaded_dl._handle
-         {{endif}}
  
-     {{if 'Windows' == platform.system()}}
+     cdef void* __cudaRuntimeGetVersion = dlfcn.dlsym(handle, 'cudaRuntimeGetVersion')
+ 
+     if __cudaRuntimeGetVersion == NULL:
+         with gil:
+-            raise RuntimeError(f'Function "cudaRuntimeGetVersion" not found in {loaded_dl.abs_path}')
++            raise RuntimeError(f'Function "cudaRuntimeGetVersion" not found in {loaded_dl._name}')
+ 
+     # We explicitly do *NOT* cleanup the library handle here, acknowledging
+     # that, yes, the handle leaks. The reason is that there's a
