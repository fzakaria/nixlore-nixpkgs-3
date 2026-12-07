From: "Anund" <anundm@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 42/67] rocmPackages_10.hipblaslt: 7.2.4 -> 10.0
Date: Mon, 07 Dec 2026 13:05:28 +0000
Message-ID: <598757.patch.6eda6125a940@nixpkgs.nixlore.dev>
In-Reply-To: <598757@nixpkgs.nixlore.dev>
References: <598757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598757/commits/6eda6125a940cb1d6e9cf4f4635eda8cd109fb73
X-GitHub-Login: anund
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261207130528.8YJTBxLFvoEZ0nUkvzNMDOZxmCeeeZiQ0FAv_WGcyWg@z>

Introduced rocroller to the build.

Scavanged additional changes from:
- cap parallelism: https://github.com/ROCm/rocm-libraries/issues/1242
- more agressive memory saving: https://github.com/ROCm/rocm-libraries/pull/2073/

The second PR has partial application upstream. Only the remaining
memory savings were taken.
---
 pkgs/development/rocm-modules/10/default.nix  |   2 +-
 .../hipblaslt/0001-memory-usage-logging.patch | 110 +++++++++++
 ...kip-compression-on-assembled_kernels.patch |  49 +++++
 .../10/hipblaslt/0003-intern-strings.patch    |  34 ++++
 .../hipblaslt/0004-cache-parse-results.patch  | 139 +++++++++++++
 .../10/hipblaslt/0005-fixed-job-size.patch    |  35 ++++
 .../hipblaslt/cmake-fix-yaml-cpp-lookup.patch |  28 +++
 .../rocm-modules/10/hipblaslt/default.nix     | 187 ++++++++++++------
 .../parallel-buildSourceCodeObjectFile.diff   |  23 ++-
 .../hipblaslt/rocroller-includes-fixes.patch  |  11 ++
 10 files changed, 542 insertions(+), 76 deletions(-)
 create mode 100644 pkgs/development/rocm-modules/10/hipblaslt/0001-memory-usage-logging.patch
 create mode 100644 pkgs/development/rocm-modules/10/hipblaslt/0002-skip-compression-on-assembled_kernels.patch
 create mode 100644 pkgs/development/rocm-modules/10/hipblaslt/0003-intern-strings.patch
 create mode 100644 pkgs/development/rocm-modules/10/hipblaslt/0004-cache-parse-results.patch
 create mode 100644 pkgs/development/rocm-modules/10/hipblaslt/0005-fixed-job-size.patch
 create mode 100644 pkgs/development/rocm-modules/10/hipblaslt/cmake-fix-yaml-cpp-lookup.patch
 create mode 100644 pkgs/development/rocm-modules/10/hipblaslt/rocroller-includes-fixes.patch

diff --git a/pkgs/development/rocm-modules/10/default.nix b/pkgs/development/rocm-modules/10/default.nix
index 30e24da0e90c..8282795a9cba 100644
--- a/pkgs/development/rocm-modules/10/default.nix
+++ b/pkgs/development/rocm-modules/10/default.nix
@@ -162,7 +162,7 @@ let
 
       #hipblas = self.callPackage ./hipblas { };
 
-      #hipblaslt = self.callPackage ./hipblaslt { };
+      hipblaslt = self.callPackage ./hipblaslt { };
 
       #hipsparselt = self.callPackage ./hipsparselt { };
 
diff --git a/pkgs/development/rocm-modules/10/hipblaslt/0001-memory-usage-logging.patch b/pkgs/development/rocm-modules/10/hipblaslt/0001-memory-usage-logging.patch
new file mode 100644
index 000000000000..1d703c977882
--- /dev/null
+++ b/pkgs/development/rocm-modules/10/hipblaslt/0001-memory-usage-logging.patch
@@ -0,0 +1,110 @@
+From 714daa105775fbb23570085c525bdb2f988abbf5 Mon Sep 17 00:00:00 2001
+From: Anund <anundm@gmail.com>
+Date: Sun, 8 Nov 2026 21:20:20 +1100
+Subject: [PATCH 1/5] memory usage logging
+
+---
+ .../Tensile/TensileCreateLibrary/Run.py       | 44 +++++++++++++++++++
+ 1 file changed, 44 insertions(+)
+
+diff --git a/projects/hipblaslt/tensilelite/Tensile/TensileCreateLibrary/Run.py b/projects/hipblaslt/tensilelite/Tensile/TensileCreateLibrary/Run.py
+index 8477c98e1f4..367ff02f40a 100644
+--- a/projects/hipblaslt/tensilelite/Tensile/TensileCreateLibrary/Run.py
++++ b/projects/hipblaslt/tensilelite/Tensile/TensileCreateLibrary/Run.py
+@@ -29,6 +29,10 @@ import functools
+ import glob
+ import itertools
+ import os
++try:
++    import resource
++except ImportError:
++    resource = None
+ import shutil
+ import pickle
+ import zlib
+@@ -88,6 +92,38 @@ from Tensile.Utilities.Decorators.Timing import timing
+ from .ParseArguments import parseArguments
+ 
+ 
++def getMemoryUsage():
++    """Get peak and current memory usage in MB.
++
++    Peak comes from getrusage(RUSAGE_SELF).Current RSS comes from
++    /proc/self/status (Linux only); falls back to the peak value when
++    unavailable.
++    """
++    peak_memory_mb = 0.0
++    if resource is not None:
++        peak_memory_mb = resource.getrusage(resource.RUSAGE_SELF).ru_maxrss / 1024
++
++    current_memory_mb = None
++    try:
++        with open('/proc/self/status') as f:
++            for line in f:
++                if line.startswith('VmRSS:'):
++                    current_memory_mb = int(line.split()[1]) / 1024
++                    break
++    except (OSError, ValueError):
++        pass
++    if current_memory_mb is None:
++        current_memory_mb = peak_memory_mb
++
++    return (peak_memory_mb, current_memory_mb)
++
++
++def logMemoryUsage(phase: str):
++    """Log current/peak RSS after a build phase to track where memory grows."""
++    peak_memory_mb, current_memory_mb = getMemoryUsage()
++    print(f"Memory after {phase}: current={current_memory_mb:,.1f} MB, peak={peak_memory_mb:,.1f} MB")
++
++
+ def libraryRoot(outputPath: Union[str, Path]) -> Path:
+     """The library/ root directory under outputPath.
+ 
+@@ -1071,6 +1107,7 @@ def run():
+     )
+     stop_glds = timer()
+     print(f"Time to load yaml files (s): {(stop_glds-start_glds):3.2f}")
++    logMemoryUsage("loading yaml files")
+ 
+ 
+     kernels = generateKernelObjectsFromSolutions(solutions)
+@@ -1095,6 +1132,7 @@ def run():
+     )
+     stop_wsk = timer()
+     print(f"Time to generate kernels (s): {(stop_wsk-start_wsk):3.2f}")
++    logMemoryUsage("generating kernels")
+ 
+     archs = [ # is this really different than the other archs above?
+         isaToGfx(arch)
+@@ -1112,6 +1150,7 @@ def run():
+     passPostKernelInfoToLibrary(kernelInfo, uniqueKernels, masterLibraries, splitGSU)
+     stop_pki = timer()
+     print(f"Time to pass kernel info to library (s): {(stop_pki-start_pki):3.2f}")
++    logMemoryUsage("passing kernel info to library")
+ 
+     solDict = {}
+     for solution in solutions:
+@@ -1162,6 +1201,7 @@ def run():
+                          return_as="list")
+     stop_msl = timer()
+     print(f"Time to write master solution libraries (s): {(stop_msl-start_msl):3.2f}")
++    logMemoryUsage("writing master solution libraries")
+ 
+     if not arguments["KeepBuildTmp"]:
+         buildTmp = Path(arguments["OutputPath"]).parent / "library" / "build_tmp"
+@@ -1179,7 +1219,11 @@ def run():
+ 
+     stop = timer()
+ 
++    peak_memory_mb, current_memory_mb = getMemoryUsage()
++
+     print(f"Total time (s): {(stop-start):3.2f}")
+     print(f"Total kernels processed: {numKernels}")
+     print(f"Kernels processed per second: {(numKernels/(stop-start)):3.2f}")
+     print(f"KernelHelperObjs: {len(kernelHelperObjs)}")
++    print(f"Peak memory usage (MB): {peak_memory_mb:,.1f}")
++    print(f"Current memory usage (MB): {current_memory_mb:,.1f}")
+-- 
+2.56.0
+
diff --git a/pkgs/development/rocm-modules/10/hipblaslt/0002-skip-compression-on-assembled_kernels.patch b/pkgs/development/rocm-modules/10/hipblaslt/0002-skip-compression-on-assembled_kernels.patch
new file mode 100644
index 000000000000..09de00aceac7
--- /dev/null
+++ b/pkgs/development/rocm-modules/10/hipblaslt/0002-skip-compression-on-assembled_kernels.patch
@@ -0,0 +1,49 @@
+From 20b4efe36735c995192530f63e78f5b941d54800 Mon Sep 17 00:00:00 2001
+From: Anund <anundm@gmail.com>
+Date: Mon, 9 Nov 2026 00:00:35 +1100
+Subject: [PATCH 2/5] skip compression on assembled_kernels
+
+---
+ .../tensilelite/Tensile/TensileCreateLibrary/Run.py | 13 ++++++++++---
+ 1 file changed, 10 insertions(+), 3 deletions(-)
+
+diff --git a/projects/hipblaslt/tensilelite/Tensile/TensileCreateLibrary/Run.py b/projects/hipblaslt/tensilelite/Tensile/TensileCreateLibrary/Run.py
+index 367ff02f40a..9c4cae1bf3d 100644
+--- a/projects/hipblaslt/tensilelite/Tensile/TensileCreateLibrary/Run.py
++++ b/projects/hipblaslt/tensilelite/Tensile/TensileCreateLibrary/Run.py
+@@ -665,14 +665,17 @@ def writeSolutionsAndKernelsTCL(
+     outOptions = rocisa.rocIsa.getInstance().getOutputOptions()
+     outOptions.outputNoComment = not disableAsmComments
+ 
+-    memcompress = len(uniqueAsmKernels) > 10000
++    # The composed worker returns only a small KernelMinResult, so the kernel
++    # source never leaves the worker process and doesn't need compressing for
++    # transport (unlike writeSolutionsAndKernels, which keeps sources in the
++    # parent between codegen and assembly).
+     unaryProcessKernelSource = functools.partial(
+         processKernelSource,
+         kernelWriterAssembly,
+         rocisa.rocIsa.getInstance().getData(),
+         outOptions,
+         splitGSU,
+-        compress = memcompress,
++        compress = False,
+     )
+ 
+     unaryWriteAssembly = functools.partial(writeAssembly, assemblyTmpPath)
+@@ -681,7 +684,11 @@ def writeSolutionsAndKernelsTCL(
+             processed_kernel = unaryProcessKernelSource(kernel)
+             written_kernel = unaryWriteAssembly(processed_kernel)
+             assembled_kernel = assemble(written_kernel)
+-            return processed_kernel
++            # Return only the small KernelMinResult (err/cuoccupancy/pgr/mathclk).
++            # The full source string is freed in the worker instead of being
++            # pickled back and retained.
++            # Consumer (passPostKernelInfoToLibrary) only needs the small fields.
++            return assembled_kernel
+         return composed_function
+ 
+     results = ParallelMap2(
+-- 
+2.56.0
+
diff --git a/pkgs/development/rocm-modules/10/hipblaslt/0003-intern-strings.patch b/pkgs/development/rocm-modules/10/hipblaslt/0003-intern-strings.patch
new file mode 100644
index 000000000000..e3579cf67129
--- /dev/null
+++ b/pkgs/development/rocm-modules/10/hipblaslt/0003-intern-strings.patch
@@ -0,0 +1,34 @@
+From 202e456a35a00651e817562c3c72c6b08f65c55c Mon Sep 17 00:00:00 2001
+From: Anund <anundm@gmail.com>
+Date: Mon, 9 Nov 2026 00:01:16 +1100
+Subject: [PATCH 3/5] intern strings
+
+---
+ projects/hipblaslt/tensilelite/Tensile/CustomYamlLoader.py | 4 +++-
+ 1 file changed, 3 insertions(+), 1 deletion(-)
+
+diff --git a/projects/hipblaslt/tensilelite/Tensile/CustomYamlLoader.py b/projects/hipblaslt/tensilelite/Tensile/CustomYamlLoader.py
+index 4da0547874a..0e1855e1760 100644
+--- a/projects/hipblaslt/tensilelite/Tensile/CustomYamlLoader.py
++++ b/projects/hipblaslt/tensilelite/Tensile/CustomYamlLoader.py
+@@ -1,6 +1,7 @@
+ # Copyright © Advanced Micro Devices, Inc., or its affiliates.
+ # SPDX-License-Identifier: MIT
+ 
++import sys
+ import yaml
+ from pathlib import Path
+ 
+@@ -72,7 +73,8 @@ def parse_scalar(loader: yaml.Loader):
+     elif is_float(value_lower):
+         return float(value_lower)
+ 
+-    return value
++    # Save repeated us of the same name/value pairs across all logic files
++    return sys.intern(value)
+ 
+ def load_yaml_stream(yaml_path: Path, loader_type: yaml.Loader):
+     with open(yaml_path, 'r') as f:
+-- 
+2.56.0
+
diff --git a/pkgs/development/rocm-modules/10/hipblaslt/0004-cache-parse-results.patch b/pkgs/development/rocm-modules/10/hipblaslt/0004-cache-parse-results.patch
new file mode 100644
index 000000000000..9ecb53f8415f
--- /dev/null
+++ b/pkgs/development/rocm-modules/10/hipblaslt/0004-cache-parse-results.patch
@@ -0,0 +1,139 @@
+From f60b0f85e1d445acce80bfb67d3953a81a6fe1d3 Mon Sep 17 00:00:00 2001
+From: Anund <anundm@gmail.com>
+Date: Mon, 9 Nov 2026 00:02:42 +1100
+Subject: [PATCH 4/5] cache parse results
+
+---
+ .../tensilelite/Tensile/Contractions.py       | 52 +++++++++++++++++++
+ .../Tensile/TensileCreateLibrary/Run.py       | 10 ++--
+ 2 files changed, 58 insertions(+), 4 deletions(-)
+
+diff --git a/projects/hipblaslt/tensilelite/Tensile/Contractions.py b/projects/hipblaslt/tensilelite/Tensile/Contractions.py
+index 3d44bf8db8b..e63c1d5b763 100644
+--- a/projects/hipblaslt/tensilelite/Tensile/Contractions.py
++++ b/projects/hipblaslt/tensilelite/Tensile/Contractions.py
+@@ -40,6 +40,7 @@ MIN_K_FOR_GSU = 32
+ @state_key_ordering
+ class FreeIndex:
+     StateKeys = ['isA', 'i', 'c', 'd']
++    __slots__ = ['isA', 'i', 'c', 'd', 'a', 'b']
+ 
+     def __init__(self, isA, i=None, c=None, d=None):
+         self.isA = isA
+@@ -50,6 +51,7 @@ class FreeIndex:
+ @state_key_ordering
+ class BatchIndex:
+     StateKeys = ['a', 'b', 'c', 'd']
++    __slots__ = ['a', 'b', 'c', 'd']
+     def __init__(self, a=None, b=None, c=None, d=None):
+         self.a = a
+         self.b = b
+@@ -59,6 +61,7 @@ class BatchIndex:
+ @state_key_ordering
+ class BoundIndex:
+     StateKeys = ['a', 'b', 'aMirror', 'bMirror']
++    __slots__ = ['a', 'b', 'aMirror', 'bMirror']
+     def __init__(self, a=None, b=None, aMirror=False, bMirror=False):
+         self.a = a
+         self.b = b
+@@ -66,6 +69,38 @@ class BoundIndex:
+         self.bMirror = bMirror
+ 
+ 
++# Interning helpers to reduce memory usage by reusing identical objects
++# Index objects are immutable after ProblemType.FromOriginalState() finishes
++_free_index_cache = {}
++def intern_free_index(isA, i=None, c=None, d=None, a=None, b=None):
++    key = (isA, i, c, d, a, b)
++    obj = _free_index_cache.get(key)
++    if obj is None:
++        obj = FreeIndex(isA, i, c, d)
++        obj.a = a
++        obj.b = b
++        _free_index_cache[key] = obj
++    return obj
++
++_batch_index_cache = {}
++def intern_batch_index(a=None, b=None, c=None, d=None):
++    key = (a, b, c, d)
++    obj = _batch_index_cache.get(key)
++    if obj is None:
++        obj = BatchIndex(a=a, b=b, c=c, d=d)
++        _batch_index_cache[key] = obj
++    return obj
++
++_bound_index_cache = {}
++def intern_bound_index(a=None, b=None, aMirror=False, bMirror=False):
++    key = (a, b, aMirror, bMirror)
++    obj = _bound_index_cache.get(key)
++    if obj is None:
++        obj = BoundIndex(a=a, b=b, aMirror=aMirror, bMirror=bMirror)
++        _bound_index_cache[key] = obj
++    return obj
++
++
+ class ProblemType:
+     StateKeys = ['operationIdentifier', 'transA', 'transB', 'computeInputTypeA', 'computeInputTypeB', 'aType', 'bType', 'cType', 'dType', 'eType', 'computeType',
+                  'useBeta', 'useBias', 'biasSrcWhiteList', 'useE', 'useGateResidual', 'gateResidualDataTypeWhiteList', 'useScaleAB', 'useScaleCD', 'useScaleAlphaVec', 'biasDataTypeWhiteList',
+@@ -108,6 +143,22 @@ class ProblemType:
+         for ib, ic in enumerate(d['IndexAssignmentsB']):
+             indices[ic].b = ib
+ 
++        # Intern all indices now that .a/.b are final, capping memory usage
++        for i, idx in enumerate(indices):
++            if isinstance(idx, FreeIndex):
++                indices[i] = intern_free_index(idx.isA, idx.i, idx.c, idx.d,
++                                               getattr(idx, 'a', None), getattr(idx, 'b', None))
++            elif isinstance(idx, BatchIndex):
++                indices[i] = intern_batch_index(getattr(idx, 'a', None), getattr(idx, 'b', None),
++                                                idx.c, idx.d)
++            elif isinstance(idx, BoundIndex):
++                indices[i] = intern_bound_index(getattr(idx, 'a', None), getattr(idx, 'b', None),
++                                                idx.aMirror, idx.bMirror)
++
++        freeIndices = [idx for idx in indices if isinstance(idx, FreeIndex)]
++        batchIndices = [idx for idx in indices if isinstance(idx, BatchIndex)]
++        boundIndices = [idx for idx in indices if isinstance(idx, BoundIndex)]
++
+         for idx in indices:
+             assert idx is not None
+             idxState = state(idx)
+@@ -680,6 +731,7 @@ class SizeMapping:
+                  'ExpertSchedulingMode',
+                  'clusterDim'
+                  ]
++    __slots__ = StateKeys
+ 
+     @classmethod
+     def FromOriginalState(cls, d):
+diff --git a/projects/hipblaslt/tensilelite/Tensile/TensileCreateLibrary/Run.py b/projects/hipblaslt/tensilelite/Tensile/TensileCreateLibrary/Run.py
+index 9c4cae1bf3d..d6716b24f00 100644
+--- a/projects/hipblaslt/tensilelite/Tensile/TensileCreateLibrary/Run.py
++++ b/projects/hipblaslt/tensilelite/Tensile/TensileCreateLibrary/Run.py
+@@ -360,8 +360,9 @@ def passPostKernelInfoToLibrary(results, kernels, masterLibraries, splitGSU: boo
+                     sol.sizeMapping.CUOccupancy = result.cuoccupancy
+                     sol.sizeMapping.MathClocksUnrolledLoop = result.mathclk
+                     sol.sizeMapping.PrefetchGlobalRead = sol.originalSolution._state['PrefetchGlobalRead']
+-                    sol.sizeMapping.NonTemporalA = sol.originalSolution._state['NonTemporalA']
+-                    sol.sizeMapping.NonTemporalB = sol.originalSolution._state['NonTemporalB']
++                    # casing difference bug? exposed by caching.
++                    sol.sizeMapping.nonTemporalA = sol.originalSolution._state['NonTemporalA']
++                    sol.sizeMapping.nonTemporalB = sol.originalSolution._state['NonTemporalB']
+                     sol.sizeMapping.adaptiveGemmNTAB = sol.originalSolution._state.get('AdaptiveGemmNTAB', 0)
+                     sol.sizeMapping.NonTemporalD = sol.originalSolution._state['NonTemporalD']
+                     sol.sizeMapping.WaveSeparateGlobalReadA = sol.originalSolution._state['WaveSeparateGlobalReadA']
+@@ -390,8 +391,9 @@ def passPostKernelInfoToLibrary(results, kernels, masterLibraries, splitGSU: boo
+                         sol.sizeMapping.CUOccupancy = result.cuoccupancy
+                         sol.sizeMapping.MathClocksUnrolledLoop = result.mathclk
+                         sol.sizeMapping.PrefetchGlobalRead = sol.originalSolution._state['PrefetchGlobalRead']
+-                        sol.sizeMapping.NonTemporalA = sol.originalSolution._state['NonTemporalA']
+-                        sol.sizeMapping.NonTemporalB = sol.originalSolution._state['NonTemporalB']
++                        # casing difference bug? exposed by caching.
++                        sol.sizeMapping.nonTemporalA = sol.originalSolution._state['NonTemporalA']
++                        sol.sizeMapping.nonTemporalB = sol.originalSolution._state['NonTemporalB']
+                         sol.sizeMapping.adaptiveGemmNTAB = sol.originalSolution._state.get('AdaptiveGemmNTAB', 0)
+                         sol.sizeMapping.NonTemporalD = sol.originalSolution._state['NonTemporalD']
+                         sol.sizeMapping.WaveSeparateGlobalReadA = sol.originalSolution._state['WaveSeparateGlobalReadA']
+-- 
+2.56.0
+
diff --git a/pkgs/development/rocm-modules/10/hipblaslt/0005-fixed-job-size.patch b/pkgs/development/rocm-modules/10/hipblaslt/0005-fixed-job-size.patch
new file mode 100644
index 000000000000..482486bc9132
--- /dev/null
+++ b/pkgs/development/rocm-modules/10/hipblaslt/0005-fixed-job-size.patch
@@ -0,0 +1,35 @@
+From 872cbf789ab43c1cfe0cd4e75db10fc68cc0694b Mon Sep 17 00:00:00 2001
+From: Anund <anundm@gmail.com>
+Date: Thu, 12 Nov 2026 17:36:54 +1100
+Subject: [PATCH 5/5] fixed job size
+
+---
+ projects/hipblaslt/cmake/HipBLASLtCodegen.cmake | 5 +++++
+ 1 file changed, 5 insertions(+)
+
+diff --git a/projects/hipblaslt/cmake/HipBLASLtCodegen.cmake b/projects/hipblaslt/cmake/HipBLASLtCodegen.cmake
+index d4651bc766a..aabbc3684be 100644
+--- a/projects/hipblaslt/cmake/HipBLASLtCodegen.cmake
++++ b/projects/hipblaslt/cmake/HipBLASLtCodegen.cmake
+@@ -82,6 +82,10 @@ function(hipblaslt_create_device_library)
+ 
+     set(_known_bugs "${_codegen_dir}/Tensile/TensileLogic/known_bugs.yaml")
+     set(_logic_stamp "${CMAKE_CURRENT_BINARY_DIR}/${_cdl_TARGET}-TensileLogic.stamp")
++    set(_logic_jobs "")
++    if(NOT "$ENV{NIX_BUILD_CORES}" STREQUAL "")
++        set(_logic_jobs "--jobs=$ENV{NIX_BUILD_CORES}")
++    endif()
+     add_custom_command(
+         OUTPUT "${_logic_stamp}"
+         COMMENT "Validating library logic (TensileLogic --check-all) for ${_cdl_TARGET} ..."
+@@ -91,6 +95,7 @@ function(hipblaslt_create_device_library)
+             --known-bugs
+             "${_known_bugs}"
+             --check-all
++            "${_logic_jobs}"
+         COMMAND ${CMAKE_COMMAND} -E touch "${_logic_stamp}"
+         DEPENDS ${HIPBLASLT_PYTHON_DEPS} "${_known_bugs}"
+         VERBATIM
+-- 
+2.56.0
+
diff --git a/pkgs/development/rocm-modules/10/hipblaslt/cmake-fix-yaml-cpp-lookup.patch b/pkgs/development/rocm-modules/10/hipblaslt/cmake-fix-yaml-cpp-lookup.patch
new file mode 100644
index 000000000000..160d8a1f8002
--- /dev/null
+++ b/pkgs/development/rocm-modules/10/hipblaslt/cmake-fix-yaml-cpp-lookup.patch
@@ -0,0 +1,28 @@
+diff --git a/shared/rocroller/CMakeLists.txt b/shared/rocroller/CMakeLists.txt
+index 1271821962b..c7cbdfe6360 100644
+--- a/shared/rocroller/CMakeLists.txt
++++ b/shared/rocroller/CMakeLists.txt
+@@ -189,6 +189,8 @@ if(ROCROLLER_ENABLE_TIMERS)
+ endif()
+ 
+ if(ROCROLLER_ENABLE_YAML_CPP)
++  find_package(yaml-cpp 0.8.0 QUIET)
++  if(NOT yaml-cpp_FOUND)
+     if(ROCROLLER_ENABLE_FETCH)
+         block(SCOPE_FOR VARIABLES PROPAGATE yaml_cpp_SOURCE_DIR)
+             # option() honors existing variables
+@@ -207,10 +209,11 @@ if(ROCROLLER_ENABLE_YAML_CPP)
+         endblock()
+         set_property(DIRECTORY ${yaml_cpp_SOURCE_DIR} PROPERTY EXCLUDE_FROM_ALL ON)
+     else()
+-        find_package(yaml-cpp 0.8.0 REQUIRED)
++        message(FATAL_ERROR "Failed to find yaml-cpp")
+     endif()
+-    target_link_libraries(rocroller PUBLIC yaml-cpp::yaml-cpp)
+-    target_compile_definitions(rocroller PUBLIC ROCROLLER_USE_YAML_CPP)
++  endif()
++  target_link_libraries(rocroller PUBLIC yaml-cpp::yaml-cpp)
++  target_compile_definitions(rocroller PUBLIC ROCROLLER_USE_YAML_CPP)
+ endif()
+ 
+ target_compile_definitions(rocroller
diff --git a/pkgs/development/rocm-modules/10/hipblaslt/default.nix b/pkgs/development/rocm-modules/10/hipblaslt/default.nix
index d24759510a5c..bab8165a92e0 100644
--- a/pkgs/development/rocm-modules/10/hipblaslt/default.nix
+++ b/pkgs/development/rocm-modules/10/hipblaslt/default.nix
@@ -1,35 +1,47 @@
 {
-  lib,
-  stdenv,
-  fetchFromGitHub,
+  amd-blis,
+  boost,
   cmake,
-  rocm-cmake,
-  rocm-smi,
-  pkg-config,
-  clr,
+  fetchFromGitHub,
+  fmt,
   gfortran,
   gtest,
-  boost,
-  llvm,
-  msgpack-cxx,
-  amd-blis,
-  libxml2,
-  python3,
-  python3Packages,
-  openmp,
-  hipblas-common,
+  jemalloc,
   lapack-reference,
+  lib,
+  libffi,
+  libxml2,
+  msgpack-cxx,
   ncurses,
   ninja,
-  libffi,
-  jemalloc,
+  openmp,
+  pkg-config,
+  python3,
+  python3Packages,
+  spdlog,
+  stdenv,
+  yaml-cpp,
   zlib,
   zstd,
+
+  # rocmPackages imports
+  amdsmi,
+  clr,
+  hipblas-common,
+  libdivide,
+  llvm,
+  rocm-cmake,
+  rocm-comgr,
+  rocm-device-libs,
+  rocm-runtime,
   rocmUpdateScript,
+
   buildTests ? false,
   buildSamples ? false,
   # hipblaslt supports only devices with MFMA or WMMA
   gpuTargets ? (clr.localGpuTargets or clr.gpuTargets),
+  # for tests
+  hipblaslt,
 }:
 
 let
@@ -43,19 +55,25 @@ let
       "gfx950"
       "gfx1100"
       "gfx1101"
+      "gfx1102"
+      "gfx1103"
       "gfx1150"
       "gfx1151"
+      "gfx1152"
+      "gfx1153"
       "gfx1200"
       "gfx1201"
+      "gfx1250"
     ]
   );
   supportsTargetArches = supportedTargets != [ ];
   py = python3.withPackages (ps: [
+    ps.joblib
+    ps.msgpack
+    ps.nanobind
+    ps.packaging
     ps.pyyaml
     ps.setuptools
-    ps.packaging
-    ps.nanobind
-    ps.msgpack
   ]);
   # workaround: build for one working target if no targets are supported
   # a few CXX files are still build for the device
@@ -70,13 +88,13 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "hipblaslt${clr.gpuArchSuffix}";
-  version = "7.2.4";
+  version = "10.0";
 
   src = fetchFromGitHub {
     owner = "ROCm";
     repo = "rocm-libraries";
-    tag = "rocm-${finalAttrs.version}";
-    hash = "sha256-+xMmPKb32NP9U35dHCXfXWwa6exfiL5TezfXERVDfe4=";
+    tag = "therock-${finalAttrs.version}";
+    hash = "sha256-EWigr1BkmTgwAm7u9kG1iBkhedhupp3IU3LA3UGnHmM=";
     sparseCheckout = [
       "projects/hipblaslt"
       "shared"
@@ -86,7 +104,10 @@ stdenv.mkDerivation (finalAttrs: {
       find $out -name '*.yaml' -path '*/Tensile/Logic/*' -exec ${lib.getExe zstd} --rm {} \;
     '';
   };
-  sourceRoot = "${finalAttrs.src.name}/projects/hipblaslt";
+  # rocroller requires patching, rocroller is in shared complicating patching
+  # manually set sourceRoot in postPatch
+  #sourceRoot = "${finalAttrs.src.name}/projects/hipblaslt";
+
   env.CXX = compiler;
   env.CFLAGS = cFlags;
   env.CXXFLAGS = cFlags;
@@ -117,13 +138,29 @@ stdenv.mkDerivation (finalAttrs: {
     # parallel-jobs for these invocations
     # https://github.com/ROCm/rocm-libraries/issues/1242
     ./parallel-buildSourceCodeObjectFile.diff
-    # Support loading zstd compressed .dat files, required to keep output under
-    # hydra size limit
-    ./messagepack-compression-support.patch
-    # [hipblaslt] Refactor Parallel.py to drop joblib, massively reduce peak disk space usage
+  ]
+  ++ [
+    # fixes unknown type name 'uint32_t'
+    ./rocroller-includes-fixes.patch
+  ]
+  ++ [
+    # cmake seems to override/ignore/need a different path to set
+    # (lib.cmakeBool "ROCROLLER_ENABLE_FETCH" false)
+    # when that's true the current yaml-cpp cmake attempts to git fetch
+    # other targets are protected by 'find_package' first
+    ./cmake-fix-yaml-cpp-lookup.patch
+  ]
+  ++ [
+    # memory foot print patches based on past work
     # https://github.com/ROCm/rocm-libraries/pull/2073
-    ./TensileCreateLibrary-refactor.patch
-    ./Tensile-interning.patch
+    ./0001-memory-usage-logging.patch
+    ./0002-skip-compression-on-assembled_kernels.patch
+    ./0003-intern-strings.patch
+    ./0004-cache-parse-results.patch
+  ]
+  ++ [
+    # https://github.com/ROCm/rocm-libraries/issues/1242
+    ./0005-fixed-job-size.patch
   ];
 
   preConfigure = ''
@@ -131,39 +168,58 @@ stdenv.mkDerivation (finalAttrs: {
   '';
 
   postPatch = ''
-    # git isn't needed and we have no .git
-    substituteInPlace cmake/dependencies.cmake \
-      --replace-fail "find_package(Git REQUIRED)" ""
+    # manually transition to what should be sourceRoot
+    cd projects/hipblaslt
+
     substituteInPlace CMakeLists.txt \
       --replace-fail " LANGUAGES CXX" " LANGUAGES CXX C ASM"
+
+    # needs git if rocm-cmake can't be found, ignore
+    substituteInPlace /build/source/shared/origami/cmake/dependencies.cmake \
+      --replace-fail "find_package(Git REQUIRED)" ""
+
+    # linting tool that lives in <root>/cmake/modules/ so isn't present in sparse checkout
+    substituteInPlace /build/source/shared/stinkytofu/CMakeLists.txt \
+      --replace-fail 'include(ClangTidy)' "" \
+      --replace-fail 'add_clang_tidy_custom_target()' ""
+  '';
+
+  preBuild = ''
+    # Tensile wants to write to <home>/.tensile/helper_cache during the build
+    export HOME=$(mktemp -d)
   '';
 
   doCheck = false;
   doInstallCheck = true;
 
   nativeBuildInputs = [
-    cmake
-    rocm-cmake
-    py
+    amdsmi
     clr
+    cmake
     gfortran
-    pkg-config
     ninja
-    rocm-smi
+    pkg-config
+    py
     zstd
   ];
 
   buildInputs = [
+    hipblas-common
+    lapack-reference
+    libdivide
+    libffi
     llvm.llvm
-    clr
     rocm-cmake
-    hipblas-common
+    rocm-comgr
+    rocm-device-libs
+    rocm-runtime
+
     amd-blis
-    rocm-smi
-    openmp
-    libffi
+    fmt
     ncurses
-    lapack-reference
+    openmp
+    spdlog
+    yaml-cpp
 
     # Tensile deps - not optional, building without tensile isn't actually supported
     msgpack-cxx
@@ -184,23 +240,22 @@ stdenv.mkDerivation (finalAttrs: {
     (lib.cmakeBool "HIPBLASLT_BUILD_TESTING" buildTests)
     (lib.cmakeBool "HIPBLASLT_ENABLE_SAMPLES" buildSamples)
     (lib.cmakeBool "HIPBLASLT_ENABLE_DEVICE" supportsTargetArches)
-    # FIXME: Enable for ROCm 7.x
-    (lib.cmakeBool "HIPBLASLT_ENABLE_ROCROLLER" false)
-    "-DCMAKE_C_COMPILER=amdclang"
-    "-DCMAKE_HIP_COMPILER=${compiler}"
-    "-DCMAKE_CXX_COMPILER=${compiler}"
-    "-DROCM_FOUND=ON" # hipblaslt tries to download rocm-cmake if this isn't set
-    "-DBLIS_ROOT=${amd-blis}"
-    "-DBLIS_LIB=${amd-blis}/lib/libblis-mt.so"
-    "-DBLIS_INCLUDE_DIR=${amd-blis}/include/blis/"
-    "-DBLA_PREFER_PKGCONFIG=ON"
-    "-DFETCHCONTENT_SOURCE_DIR_NANOBIND=${python3Packages.nanobind.src}"
+    (lib.cmakeFeature "CMAKE_C_COMPILER" "amdclang")
+    (lib.cmakeFeature "CMAKE_CXX_COMPILER" "${compiler}")
+    (lib.cmakeFeature "BLIS_ROOT" "${amd-blis}")
+    (lib.cmakeFeature "BLIS_LIB" "${amd-blis}/lib/libblis-mt.so")
+    (lib.cmakeFeature "BLIS_INCLUDE_DIR" "${amd-blis}/include/blis/")
+    (lib.cmakeFeature "BLA_PREFER_PKGCONFIG" "ON")
+    (lib.cmakeFeature "FETCHCONTENT_SOURCE_DIR_NANOBIND" "${python3Packages.nanobind.src}")
     # Manually define CMAKE_INSTALL_<DIR>
     # See: https://github.com/NixOS/nixpkgs/pull/197838
-    "-DCMAKE_INSTALL_BINDIR=bin"
-    "-DCMAKE_INSTALL_LIBDIR=lib"
-    "-DCMAKE_INSTALL_INCLUDEDIR=include"
-    "-DHIPBLASLT_ENABLE_MARKER=Off"
+    (lib.cmakeFeature "CMAKE_INSTALL_BINDIR" "bin")
+    (lib.cmakeFeature "CMAKE_INSTALL_LIBDIR" "lib")
+    (lib.cmakeFeature "CMAKE_INSTALL_INCLUDEDIR" "include")
+    (lib.cmakeFeature "HIPBLASLT_ENABLE_MARKER" "Off")
+  ]
+  ++ lib.optionals buildTests [
+    (lib.cmakeBool "TENSILELITE_BUILD_TESTING" true)
   ];
 
   postInstall =
@@ -214,14 +269,19 @@ stdenv.mkDerivation (finalAttrs: {
     # Move binaries to appropriate outputs and delete leftover /bin
     + ''
       mkdir -p $benchmark/bin
-      mv $out/bin/hipblaslt-{api-overhead,bench*} $out/bin/*.yaml $out/bin/*.py $benchmark/bin
+      mv $out/bin/hipblaslt-{api-overhead,bench*,cotenant*,perf} \
+        $out/bin/*.yaml \
+        $out/bin/*.py \
+        $benchmark/bin
       ${lib.optionalString buildTests ''
         mkdir -p $test/bin
-        mv $out/bin/hipblas-test $test/bin
+        mv $out/bin/hipblaslt $test/bin
+        mv $out/bin/hipblaslt-test $test/bin
+        mv $out/bin/hipblaslt_gtest.data $test/bin
       ''}
       ${lib.optionalString buildSamples ''
         mkdir -p $sample/bin
-        mv $out/bin/example-* $sample/bin
+        mv $out/share/hipblaslt $sample/bin
       ''}
       rmdir $out/bin
     '';
@@ -246,6 +306,7 @@ stdenv.mkDerivation (finalAttrs: {
   # so we have to support building an empty hipblaslt
   passthru.supportsTargetArches = supportsTargetArches;
   passthru.updateScript = rocmUpdateScript { inherit finalAttrs; };
+  passthru.tests.hipblasltTested = hipblaslt.override{ buildTests = true; buildSamples = true; };
   meta = {
     description = "Library that provides general matrix-matrix operations with a flexible API";
     homepage = "https://github.com/ROCm/rocm-libraries/tree/develop/projects/hipblaslt";
diff --git a/pkgs/development/rocm-modules/10/hipblaslt/parallel-buildSourceCodeObjectFile.diff b/pkgs/development/rocm-modules/10/hipblaslt/parallel-buildSourceCodeObjectFile.diff
index 019e7a6123b1..0982c9777bf1 100644
--- a/pkgs/development/rocm-modules/10/hipblaslt/parallel-buildSourceCodeObjectFile.diff
+++ b/pkgs/development/rocm-modules/10/hipblaslt/parallel-buildSourceCodeObjectFile.diff
@@ -1,12 +1,11 @@
-diff --git a/tensilelite/Tensile/Toolchain/Source.py b/tensilelite/Tensile/Toolchain/Source.py
-index c9862e6c..dfa5ba40 100644
---- a/tensilelite/Tensile/Toolchain/Source.py
-+++ b/tensilelite/Tensile/Toolchain/Source.py
-@@ -102,6 +102,7 @@ def buildSourceCodeObjectFiles(
-     coPaths= []
- 
-     objPath = str(tmpObjDir / objFilename)
-+    compiler.default_args += ["-parallel-jobs=8"]
-     compiler(str(includeDir), cmdlineArchs, str(kernelPath), objPath)
- 
-     for target in bundler.targets(objPath):
+diff --git a/projects/hipblaslt/tensilelite/Tensile/Toolchain/Component.py b/projects/hipblaslt/tensilelite/Tensile/Toolchain/Component.py
+--- a/projects/hipblaslt/tensilelite/Tensile/Toolchain/Component.py
++++ b/projects/hipblaslt/tensilelite/Tensile/Toolchain/Component.py
+@@ -219,6 +219,7 @@
+             "-x", "hip", "-O3",
+             "-Xoffload-linker", f"--build-id={build_id_kind}",
+             "-std=c++17",
++            "-parallel-jobs=8",
+         ]
+
+         if asan_build:
diff --git a/pkgs/development/rocm-modules/10/hipblaslt/rocroller-includes-fixes.patch b/pkgs/development/rocm-modules/10/hipblaslt/rocroller-includes-fixes.patch
new file mode 100644
index 000000000000..53b7f2bc1a67
--- /dev/null
+++ b/pkgs/development/rocm-modules/10/hipblaslt/rocroller-includes-fixes.patch
@@ -0,0 +1,11 @@
+diff --git a/shared/rocroller/GPUArchitectureGenerator/isa_spec_manager/amdisa_structures.h b/shared/rocroller/GPUArchitectureGenerator/isa_spec_manager/amdisa_structures.h
+--- a/shared/rocroller/GPUArchitectureGenerator/isa_spec_manager/amdisa_structures.h
++++ b/shared/rocroller/GPUArchitectureGenerator/isa_spec_manager/amdisa_structures.h
+@@ -9,6 +9,7 @@
+ #include <string>
+ #include <vector>
+ #include <iostream>
++#include <stdint.h>
+ 
+ namespace amdisa
+ {
