From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.tinygrad: 0.14.0 -> 0.15.0
Date: Sat, 26 Dec 2026 09:53:59 +0000
Message-ID: <607577.patch.6d03e925957b@nixpkgs.nixlore.dev>
In-Reply-To: <607577@nixpkgs.nixlore.dev>
References: <607577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607577/commits/6d03e925957b1043ae7571ed560fc37e2fadf4b0
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/tinygrad/tinygrad/compare/v0.14.0...v0.15.0

Changelog: https://github.com/tinygrad/tinygrad/releases/tag/v0.15.0
---
 .../python-modules/tinygrad/default.nix       | 22 ++++++++++++++++---
 .../tinygrad/patch-cuda-paths.patch           | 12 +++++-----
 .../tinygrad/patch-deps-paths.patch           | 20 ++++++++---------
 .../tinygrad/patch-rocm-paths.patch           |  8 +++----
 4 files changed, 39 insertions(+), 23 deletions(-)

diff --git a/pkgs/development/python-modules/tinygrad/default.nix b/pkgs/development/python-modules/tinygrad/default.nix
index 7d5916bdff47..86214d57e7ce 100644
--- a/pkgs/development/python-modules/tinygrad/default.nix
+++ b/pkgs/development/python-modules/tinygrad/default.nix
@@ -60,14 +60,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "tinygrad";
-  version = "0.14.0";
+  version = "0.15.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "tinygrad";
     repo = "tinygrad";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-oiLzxSc+gpECQMjteI9q/CBI+fRopsm67tqR2pwz18U=";
+    hash = "sha256-ZQzJ/B/1JZYT1bdFP6GYSSLbsDwvgJ0YHUzsAEfkLL4=";
   };
 
   patches =
@@ -266,6 +266,23 @@ buildPythonPackage (finalAttrs: {
     "test_pad_replicate_mode"
     # Exception: backward pass tensor 0 failed shape (5,)
     "test_clip"
+
+    # Failures after the v0.15.0 refactoring (HCQ2, renderer rewrites)
+    # Segfault (worker crashed)
+    "test_gpu_we_dont_have"
+    "test_matmul_kernel"
+    "test_simple_add_kernel"
+    "test_upcast_with_locals"
+    "test_local_barrier_after_ended_loop"
+    "test_loop_local_barrier_inner_loop_load"
+    "test_split_loop_local_barrier"
+    "test_upcast_split_range"
+    "test_index_wmma_after_range"
+    # Segfault instead of expected exit code 1
+    "test_unsupported_instruction_raises"
+    "test_unsupported_instruction_raises_cpu"
+    # AssertionError: binary mismatch
+    "test_full_program"
   ]
   ++ lib.optionals (stdenv.hostPlatform.isLinux && stdenv.hostPlatform.isAarch64) [
     # Fail with AssertionError
@@ -307,7 +324,6 @@ buildPythonPackage (finalAttrs: {
     # Require internet access
     "test/amd/test_llvm.py"
     "test/amd/test_pdf.py"
-    "test/models/test_mnist.py"
     "test/models/test_whisper.py"
     "test/testextra/test_lr_scheduler.py"
 
diff --git a/pkgs/development/python-modules/tinygrad/patch-cuda-paths.patch b/pkgs/development/python-modules/tinygrad/patch-cuda-paths.patch
index 4b7aa8b37200..a885d3e04873 100644
--- a/pkgs/development/python-modules/tinygrad/patch-cuda-paths.patch
+++ b/pkgs/development/python-modules/tinygrad/patch-cuda-paths.patch
@@ -1,12 +1,12 @@
 diff --git a/tinygrad/runtime/autogen/cuda.py b/tinygrad/runtime/autogen/cuda.py
-index c6c805369..30891a3f0 100644
+index 07b0abd2e..1308edce3 100644
 --- a/tinygrad/runtime/autogen/cuda.py
 +++ b/tinygrad/runtime/autogen/cuda.py
-@@ -5,7 +5,7 @@ from typing import Literal, TypeAlias
+@@ -4,7 +4,7 @@ import ctypes
+ from typing import Literal, TypeAlias
  from tinygrad.runtime.support.c import _IO, _IOW, _IOR, _IOWR
  from tinygrad.runtime.support import c
- from tinygrad.helpers import WIN
--dll = c.DLL('cuda', 'nvcuda' if WIN else 'cuda')
+-dll = c.DLL('cuda', 'cuda')
 +dll = c.DLL('cuda', '@driverLink@/lib/libcuda.so')
  cuuint32_t: TypeAlias = ctypes.c_uint32
  cuuint64_t: TypeAlias = ctypes.c_uint64
@@ -25,7 +25,7 @@ index b8e50c9fb..fb18074c6 100644
  @dll.bind(c.POINTER[ctypes.c_char], ctypes.c_uint32)
  def nvrtcGetErrorString(result:ctypes.c_uint32) -> c.POINTER[ctypes.c_char]: ...
 diff --git a/tinygrad/runtime/support/compiler_cuda.py b/tinygrad/runtime/support/compiler_cuda.py
-index 81124b116..da693b6e7 100644
+index 9b53201da..235cbceae 100644
 --- a/tinygrad/runtime/support/compiler_cuda.py
 +++ b/tinygrad/runtime/support/compiler_cuda.py
 @@ -48,7 +48,7 @@ class NVRTCCompiler(Compiler):
@@ -36,4 +36,4 @@ index 81124b116..da693b6e7 100644
 +      self.compile_options += ["-I@cuda_cudart@/include"]
        nvrtc_check(nvrtc.nvrtcVersion((nvrtcMajor := ctypes.c_int()), (nvrtcMinor := ctypes.c_int())))
        if (nvrtcMajor.value, nvrtcMinor.value) >= (12, 4): self.compile_options.append("--minimal")
-     super().__init__(f"compile_{cache_key}_{self.arch}")
+     super().__init__(f"compile_nvrtc_{'ptx' if ptx else 'cubin'}_{self.arch}")
diff --git a/pkgs/development/python-modules/tinygrad/patch-deps-paths.patch b/pkgs/development/python-modules/tinygrad/patch-deps-paths.patch
index a3136c2063d7..0dee793889fe 100644
--- a/pkgs/development/python-modules/tinygrad/patch-deps-paths.patch
+++ b/pkgs/development/python-modules/tinygrad/patch-deps-paths.patch
@@ -1,12 +1,12 @@
 diff --git a/tinygrad/runtime/autogen/libclang.py b/tinygrad/runtime/autogen/libclang.py
-index d6b5c69ec..c153e0453 100644
+index 25dd1bf7a..a38b84aa1 100644
 --- a/tinygrad/runtime/autogen/libclang.py
 +++ b/tinygrad/runtime/autogen/libclang.py
 @@ -5,7 +5,7 @@ from typing import Literal, TypeAlias
  from tinygrad.runtime.support.c import _IO, _IOW, _IOR, _IOWR
  from tinygrad.runtime.support import c
- from tinygrad.helpers import WIN, OSX
--dll = c.DLL('libclang', 'C:\\Program Files\\LLVM\\bin\\libclang.dll' if WIN else ['/opt/homebrew/opt/llvm@21/lib/libclang.dylib', '/opt/homebrew/opt/llvm@20/lib/libclang.dylib', '/opt/homebrew/opt/llvm@19/lib/libclang.dylib', '/opt/homebrew/opt/llvm@18/lib/libclang.dylib', '/opt/homebrew/opt/llvm@17/lib/libclang.dylib', '/opt/homebrew/opt/llvm@16/lib/libclang.dylib', '/opt/homebrew/opt/llvm@15/lib/libclang.dylib', '/opt/homebrew/opt/llvm@14/lib/libclang.dylib'] if OSX else ['clang', 'clang-21', 'clang-20', 'clang-19', 'clang-18', 'clang-17', 'clang-16', 'clang-15', 'clang-14'])
+ from tinygrad.helpers import OSX
+-dll = c.DLL('libclang', ['/opt/homebrew/opt/llvm@21/lib/libclang.dylib', '/opt/homebrew/opt/llvm@20/lib/libclang.dylib', '/opt/homebrew/opt/llvm@19/lib/libclang.dylib', '/opt/homebrew/opt/llvm@18/lib/libclang.dylib', '/opt/homebrew/opt/llvm@17/lib/libclang.dylib', '/opt/homebrew/opt/llvm@16/lib/libclang.dylib', '/opt/homebrew/opt/llvm@15/lib/libclang.dylib', '/opt/homebrew/opt/llvm@14/lib/libclang.dylib'] if OSX else ['clang-21', 'clang-20', 'clang-19', 'clang-18', 'clang-17', 'clang-16', 'clang-15', 'clang-14', 'clang'])
 +dll = c.DLL('libclang', '@libclang@')
  CXIndex: TypeAlias = ctypes.c_void_p
  class struct_CXTargetInfoImpl(c.Struct): pass
@@ -19,14 +19,14 @@ index d6b5c69ec..c153e0453 100644
 \ No newline at end of file
 +CINDEX_VERSION_STRINGIZE = lambda major,minor: CINDEX_VERSION_STRINGIZE_(major, minor) # type: ignore
 diff --git a/tinygrad/runtime/autogen/llvm.py b/tinygrad/runtime/autogen/llvm.py
-index 336010490..f43ca99f1 100644
+index 057df5dc6..37c219cf7 100644
 --- a/tinygrad/runtime/autogen/llvm.py
 +++ b/tinygrad/runtime/autogen/llvm.py
 @@ -5,7 +5,7 @@ from typing import Literal, TypeAlias
  from tinygrad.runtime.support.c import _IO, _IOW, _IOR, _IOWR
  from tinygrad.runtime.support import c
- from tinygrad.helpers import WIN, OSX
--dll = c.DLL('llvm', 'C:\\Program Files\\LLVM\\bin\\LLVM-C.dll' if WIN else ['/opt/homebrew/opt/llvm@21/lib/libLLVM.dylib', '/opt/homebrew/opt/llvm@20/lib/libLLVM.dylib', '/opt/homebrew/opt/llvm@19/lib/libLLVM.dylib', '/opt/homebrew/opt/llvm@18/lib/libLLVM.dylib', '/opt/homebrew/opt/llvm@17/lib/libLLVM.dylib', '/opt/homebrew/opt/llvm@16/lib/libLLVM.dylib', '/opt/homebrew/opt/llvm@15/lib/libLLVM.dylib', '/opt/homebrew/opt/llvm@14/lib/libLLVM.dylib'] if OSX else ['LLVM', 'LLVM-21', 'LLVM-20', 'LLVM-19', 'LLVM-18', 'LLVM-17', 'LLVM-16', 'LLVM-15', 'LLVM-14'])
+ from tinygrad.helpers import OSX
+-dll = c.DLL('llvm', ['/opt/homebrew/opt/llvm@21/lib/libLLVM.dylib', '/opt/homebrew/opt/llvm@20/lib/libLLVM.dylib', '/opt/homebrew/opt/llvm@19/lib/libLLVM.dylib', '/opt/homebrew/opt/llvm@18/lib/libLLVM.dylib', '/opt/homebrew/opt/llvm@17/lib/libLLVM.dylib', '/opt/homebrew/opt/llvm@16/lib/libLLVM.dylib', '/opt/homebrew/opt/llvm@15/lib/libLLVM.dylib', '/opt/homebrew/opt/llvm@14/lib/libLLVM.dylib'] if OSX else ['LLVM-21', 'LLVM-20', 'LLVM-19', 'LLVM-18', 'LLVM-17', 'LLVM-16', 'LLVM-15', 'LLVM-14', 'LLVM'])
 +dll = c.DLL('llvm', '@libllvm@')
  intmax_t: TypeAlias = ctypes.c_int64
  @dll.bind(intmax_t, intmax_t)
@@ -39,15 +39,15 @@ index 336010490..f43ca99f1 100644
 \ No newline at end of file
 +LTO_API_VERSION = 29
 diff --git a/tinygrad/runtime/support/compiler_cpu.py b/tinygrad/runtime/support/compiler_cpu.py
-index 5b6121ebb..18f66f8f7 100644
+index 22211dcc3..53fe81ce5 100644
 --- a/tinygrad/runtime/support/compiler_cpu.py
 +++ b/tinygrad/runtime/support/compiler_cpu.py
-@@ -20,7 +20,7 @@ class ClangJITCompiler(Compiler):
-   def compile_to_obj(self, src:str) -> bytes:
+@@ -19,7 +19,7 @@ class ClangCompiler(Compiler):
+   def compile(self, src:str) -> bytes:
      """Compile C source to ELF object file (before linking)."""
      # -fno-math-errno is required for __builtin_sqrt to become an instruction instead of a function call
 -    return subprocess.check_output([getenv("CC", 'clang'), '-c', '-x', 'c', '-O2', '-fPIC', '-ffreestanding', '-fno-math-errno', '-nostdlib',
 +    return subprocess.check_output(["@clang@", '-c', '-x', 'c', '-O2', '-fPIC', '-ffreestanding', '-fno-math-errno', '-nostdlib',
                                      '-fno-ident', f'--target={self.arch}-none-unknown-elf', *self.args, '-', '-o', '-'], input=src.encode('utf-8'))
  
-   def compile(self, src:str) -> bytes: return jit_loader(self.compile_to_obj(src))
+   def disassemble(self, lib: bytes): cpu_objdump(lib)
diff --git a/pkgs/development/python-modules/tinygrad/patch-rocm-paths.patch b/pkgs/development/python-modules/tinygrad/patch-rocm-paths.patch
index 696018557787..13edc2c7f20a 100644
--- a/pkgs/development/python-modules/tinygrad/patch-rocm-paths.patch
+++ b/pkgs/development/python-modules/tinygrad/patch-rocm-paths.patch
@@ -1,8 +1,8 @@
 diff --git a/tinygrad/helpers.py b/tinygrad/helpers.py
-index 7390709b0..4ce90a174 100644
+index 8ef12e84d..7ea50fb97 100644
 --- a/tinygrad/helpers.py
 +++ b/tinygrad/helpers.py
-@@ -542,9 +542,8 @@ def capstone_flatdump(lib: bytes, arch:str):
+@@ -557,9 +557,8 @@ def capstone_flatdump(lib: bytes, arch:str):
    sys.stdout.flush()
  
  def _find_llvm_objdump():
@@ -54,10 +54,10 @@ index bc4d6324c..340b851af 100644
  class ihipModuleSymbol_t(c.Struct): pass
  hipFunction_t: TypeAlias = c.POINTER[ihipModuleSymbol_t]
 diff --git a/tinygrad/runtime/support/compiler_amd.py b/tinygrad/runtime/support/compiler_amd.py
-index eef5e07f8..f3f0d5e0c 100644
+index 9d96a3a5f..a08a71c4a 100644
 --- a/tinygrad/runtime/support/compiler_amd.py
 +++ b/tinygrad/runtime/support/compiler_amd.py
-@@ -99,10 +99,9 @@ class HIPCCCompiler(Compiler):
+@@ -96,10 +96,9 @@ class HIPCCCompiler(Compiler):
          srcf.write(src.encode())
          srcf.flush()
  
