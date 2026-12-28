From: "Connor Baker" <ConnorBaker01@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 30/34] cudaPackages.dali, python3Packages.nvidia-dali: 2.4.0 -> 2.5.0
Date: Mon, 28 Dec 2026 03:58:46 +0000
Message-ID: <608339.patch.791bcf13b9c0@nixpkgs.nixlore.dev>
In-Reply-To: <608339@nixpkgs.nixlore.dev>
References: <608339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608339/commits/791bcf13b9c0f413734d03b6839cc4fbbda5faf0
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261228035846.mchDeXTBqLdTIe4G_yJ0IC9mqSE0PorHanQv37SsGuA@z>

Assisted-by: Freehand (OpenAI gpt-6.3-astra)
---
 ...link-solver-only-for-find-homography.patch |  11 +-
 .../dali/nvcomp-6-batch-staging-copies.patch  |  79 ------
 .../cuda-modules/packages/dali/nvcomp-6.patch | 227 ------------------
 .../packages/dali/nvimgcodec-0.10.patch       |  82 -------
 .../cuda-modules/packages/dali/package.nix    |  39 +--
 ...on-old-thread-pool-affinity-failures.patch |  47 ----
 6 files changed, 11 insertions(+), 474 deletions(-)
 delete mode 100644 pkgs/development/cuda-modules/packages/dali/nvcomp-6-batch-staging-copies.patch
 delete mode 100644 pkgs/development/cuda-modules/packages/dali/nvcomp-6.patch
 delete mode 100644 pkgs/development/cuda-modules/packages/dali/nvimgcodec-0.10.patch
 delete mode 100644 pkgs/development/cuda-modules/packages/dali/warn-on-old-thread-pool-affinity-failures.patch

diff --git a/pkgs/development/cuda-modules/packages/dali/cvcuda-link-solver-only-for-find-homography.patch b/pkgs/development/cuda-modules/packages/dali/cvcuda-link-solver-only-for-find-homography.patch
index e429671f49bc..a3864eb7473f 100644
--- a/pkgs/development/cuda-modules/packages/dali/cvcuda-link-solver-only-for-find-homography.patch
+++ b/pkgs/development/cuda-modules/packages/dali/cvcuda-link-solver-only-for-find-homography.patch
@@ -1,6 +1,6 @@
-From 7fa7b7bedd46a6e346d2bf1504388e7dd00138ed Mon Sep 17 00:00:00 2001
+From e9ecacfcedf41b9c4518696c268e2518c3133643 Mon Sep 17 00:00:00 2001
 From: Connor Baker <ConnorBaker01@gmail.com>
-Date: Sun, 25 Oct 2026 18:12:47 -0700
+Date: Sun, 25 Oct 2026 18:12:33 -0700
 Subject: [PATCH] fix: link cuSOLVER and cuBLAS only when FindHomography is
  built
 
@@ -26,10 +26,10 @@ Co-Authored-By: Claude Opus 5.5 <noreply@anthropic.com>
  1 file changed, 7 insertions(+), 3 deletions(-)
 
 diff --git a/third_party/cvcuda/src/cvcuda/priv/CMakeLists.txt b/third_party/cvcuda/src/cvcuda/priv/CMakeLists.txt
-index deac31c..7645497 100644
+index 6a0303ea496225ed76a00232f7b2657259cd2784..7ab45c52644123a43209f69257114cca96821a0a 100644
 --- a/third_party/cvcuda/src/cvcuda/priv/CMakeLists.txt
 +++ b/third_party/cvcuda/src/cvcuda/priv/CMakeLists.txt
-@@ -95,6 +95,12 @@ add_library(cvcuda_priv STATIC
+@@ -152,6 +152,12 @@ add_library(cvcuda_priv STATIC
      ${CV_CUDA_PRIV_FILES}
  )
  
@@ -42,9 +42,8 @@ index deac31c..7645497 100644
  target_link_libraries(cvcuda_priv
      PUBLIC
          nvcv_types
-@@ -103,8 +109,6 @@ target_link_libraries(cvcuda_priv
+@@ -160,7 +166,5 @@ target_link_libraries(cvcuda_priv
          nvcv_util_sanitizer
-         cvcuda_legacy
          CUDA::cudart_static
 -	    CUDA::cusolver_static
 -        CUDA::cublas_static
diff --git a/pkgs/development/cuda-modules/packages/dali/nvcomp-6-batch-staging-copies.patch b/pkgs/development/cuda-modules/packages/dali/nvcomp-6-batch-staging-copies.patch
deleted file mode 100644
index 6f7b49d57b97..000000000000
--- a/pkgs/development/cuda-modules/packages/dali/nvcomp-6-batch-staging-copies.patch
+++ /dev/null
@@ -1,79 +0,0 @@
-From 9c3b5760bfe021d0d6f974ad1559bcc13c7c463c Mon Sep 17 00:00:00 2001
-From: Janusz Lisiecki <jlisiecki@nvidia.com>
-Date: Mon, 19 Oct 2026 09:53:38 +0200
-Subject: [PATCH 2/2] Batch staging copies for nvCOMP decompression
-
-Signed-off-by: Janusz Lisiecki <jlisiecki@nvidia.com>
----
- dali/operators/decoder/inflate/inflate_gpu.cc | 18 ++++++++----------
- dali/test/python/operator_1/test_inflate.py   |  3 ++-
- 2 files changed, 10 insertions(+), 11 deletions(-)
-
-diff --git a/dali/operators/decoder/inflate/inflate_gpu.cc b/dali/operators/decoder/inflate/inflate_gpu.cc
-index 658f3922..b54bc0fb 100644
---- a/dali/operators/decoder/inflate/inflate_gpu.cc
-+++ b/dali/operators/decoder/inflate/inflate_gpu.cc
-@@ -22,6 +22,7 @@
- #include "dali/core/common.h"
- #include "dali/core/static_switch.h"
- #include "dali/core/tensor_shape.h"
-+#include "dali/kernels/common/scatter_gather.h"
- #include "dali/kernels/kernel_manager.h"
- #include "dali/operators/decoder/inflate/inflate.h"
- #include "dali/operators/decoder/inflate/inflate_gpu.h"
-@@ -59,18 +60,20 @@ class InflateOpGpuLZ4Impl : public InflateOpImplBase<GPUBackend> {
-     // aligned input and output buffers, so stage only the chunks that need it.
-     constexpr size_t alignment = nvcompLZ4RequiredDecompressionAlignment;
-     const auto &in_chunk_sizes = params_.GetInChunkSizes();
--    auto original_output_ptrs = inflated_ptrs_;
-+    kernels::ScatterGatherGPU input_copies, output_copies;
-     for (size_t i = 0; i < total_chunks_num; i++) {
-       if (reinterpret_cast<uintptr_t>(input_ptrs_[i]) % alignment != 0) {
-         auto *aligned_input = scratchpad.AllocateGPU<uint8_t>(in_chunk_sizes[i], alignment);
--        CUDA_CALL(cudaMemcpyAsync(aligned_input, input_ptrs_[i], in_chunk_sizes[i],
--                                  cudaMemcpyDeviceToDevice, stream));
-+        input_copies.AddCopy(aligned_input, input_ptrs_[i], in_chunk_sizes[i]);
-         input_ptrs_[i] = aligned_input;
-       }
-       if (reinterpret_cast<uintptr_t>(inflated_ptrs_[i]) % alignment != 0) {
--        inflated_ptrs_[i] = scratchpad.AllocateGPU<uint8_t>(inflated_sizes_[i], alignment);
-+        auto *aligned_output = scratchpad.AllocateGPU<uint8_t>(inflated_sizes_[i], alignment);
-+        output_copies.AddCopy(inflated_ptrs_[i], aligned_output, inflated_sizes_[i]);
-+        inflated_ptrs_[i] = aligned_output;
-       }
-     }
-+    input_copies.Run(stream);
-     size_t *actual_out_sizes = scratchpad.AllocateGPU<size_t>(total_chunks_num);
- 
-     auto [in_sizes, in, out_sizes, out] = scratchpad.ToContiguousGPU(
-@@ -121,12 +124,7 @@ class InflateOpGpuLZ4Impl : public InflateOpImplBase<GPUBackend> {
-     // Here, we take care of the opposite case, when the allocations are bigger than really
-     // necessary and thus may contain some uninitialized memory.
-     FillTheTails(output.type(), total_chunks_num, out, actual_out_sizes, out_sizes, stream);
--    for (size_t i = 0; i < total_chunks_num; i++) {
--      if (inflated_ptrs_[i] != original_output_ptrs[i]) {
--        CUDA_CALL(cudaMemcpyAsync(original_output_ptrs[i], inflated_ptrs_[i], inflated_sizes_[i],
--                                  cudaMemcpyDeviceToDevice, stream));
--      }
--    }
-+    output_copies.Run(stream);
-   }
- 
-  protected:
-diff --git a/dali/test/python/operator_1/test_inflate.py b/dali/test/python/operator_1/test_inflate.py
-index 2cb176c0..a3e5f257 100644
---- a/dali/test/python/operator_1/test_inflate.py
-+++ b/dali/test/python/operator_1/test_inflate.py
-@@ -178,7 +178,8 @@ def test_checks_sufficient_output_buffer():
-     ]
- )
- def test_unaligned_chunks(dtype, offset, oversized):
--    sample = np.arange(15, dtype=dtype).reshape(3, 5)
-+    # Enough unaligned ranges to exercise the batched copy kernel in both directions.
-+    sample = np.arange(85, dtype=dtype).reshape(17, 5)
-     chunks = [sample_to_lz4(frame) for frame in sample]
-     sizes = np.array([len(chunk) for chunk in chunks], dtype=np.int32)
-     offsets = np.array(offset + np.cumsum([0] + list(sizes[:-1])), dtype=np.int32)
--- 
-2.43.0
-
diff --git a/pkgs/development/cuda-modules/packages/dali/nvcomp-6.patch b/pkgs/development/cuda-modules/packages/dali/nvcomp-6.patch
deleted file mode 100644
index ef53a351ec89..000000000000
--- a/pkgs/development/cuda-modules/packages/dali/nvcomp-6.patch
+++ /dev/null
@@ -1,227 +0,0 @@
-From ad607fa44f20392718258fc2a6a28ecf1b79590b Mon Sep 17 00:00:00 2001
-From: Janusz Lisiecki <jlisiecki@nvidia.com>
-Date: Mon, 19 Oct 2026 09:41:08 +0200
-Subject: [PATCH 1/2] Update nvCOMP to 6.0 for CUDA 12.9 and 13.4 builds
-
-Signed-off-by: Janusz Lisiecki <jlisiecki@nvidia.com>
----
- cmake/Dependencies.common.cmake               |  2 +-
- dali/core/dynlink_nvcomp.cc                   |  4 +--
- dali/operators/decoder/inflate/inflate_gpu.cc | 29 +++++++++++++++--
- dali/test/python/operator_1/test_inflate.py   | 32 +++++++++++++++++++
- docker/Dockerfile.cuda129.aarch64.deps        |  2 +-
- docker/Dockerfile.cuda129.x86_64.deps         |  2 +-
- docker/Dockerfile.cuda134.aarch64.deps        |  2 +-
- docker/Dockerfile.cuda134.x86_64.deps         |  2 +-
- internal_tools/stub_generator/nvcomp.json     |  2 +-
- 9 files changed, 66 insertions(+), 11 deletions(-)
-
-diff --git a/cmake/Dependencies.common.cmake b/cmake/Dependencies.common.cmake
-index 80e073f9..78bfa6f7 100644
---- a/cmake/Dependencies.common.cmake
-+++ b/cmake/Dependencies.common.cmake
-@@ -167,7 +167,7 @@ if(BUILD_NVCOMP)
-     list(APPEND DALI_LIBS ${nvcomp_LIBS})
-   else()
-     message(STATUS "Found nvCOMP: ${nvcomp_INCLUDE_DIR}.")
--    set(DALI_INSTALL_REQUIRES_NVCOMP "\'nvidia-libnvcomp-cu${CUDA_VERSION_MAJOR} == 5.3.0.16\',")
-+    set(DALI_INSTALL_REQUIRES_NVCOMP "\'nvidia-libnvcomp-cu${CUDA_VERSION_MAJOR} == 6.0.0.12\',")
-     message(STATUS "Adding nvComp requirement as: ${DALI_INSTALL_REQUIRES_NVCOMP}")
-   endif()
- endif()
-diff --git a/dali/core/dynlink_nvcomp.cc b/dali/core/dynlink_nvcomp.cc
-index ae9459d7..f64a1cfa 100644
---- a/dali/core/dynlink_nvcomp.cc
-+++ b/dali/core/dynlink_nvcomp.cc
-@@ -1,4 +1,4 @@
--// Copyright (c) 2025, NVIDIA CORPORATION & AFFILIATES. All rights reserved.
-+// Copyright (c) 2025-2026, NVIDIA CORPORATION & AFFILIATES. All rights reserved.
- //
- // Licensed under the Apache License, Version 2.0 (the "License");
- // you may not use this file except in compliance with the License.
-@@ -24,7 +24,7 @@ namespace {
- typedef void* NVCOMP;
- 
- static const char __nvCompfileLibName[] = "libnvcomp.so";
--static const char __nvCompfileLibName1[] = "libnvcomp.so.5";
-+static const char __nvCompfileLibName1[] = "libnvcomp.so.6";
- 
- NVCOMP loadNvCompFileLibrary() {
-   NVCOMP ret = nullptr;
-diff --git a/dali/operators/decoder/inflate/inflate_gpu.cc b/dali/operators/decoder/inflate/inflate_gpu.cc
-index 2f0a929a..658f3922 100644
---- a/dali/operators/decoder/inflate/inflate_gpu.cc
-+++ b/dali/operators/decoder/inflate/inflate_gpu.cc
-@@ -12,6 +12,7 @@
- // See the License for the specific language governing permissions and
- // limitations under the License.
- 
-+#include <cstdint>
- #include <memory>
- #include <string>
- #include <vector>
-@@ -54,6 +55,22 @@ class InflateOpGpuLZ4Impl : public InflateOpImplBase<GPUBackend> {
-     auto stream = ws.stream();
- 
-     kernels::DynamicScratchpad scratchpad(stream);
-+    // Chunks can start at arbitrary byte offsets in DALI tensors. nvCOMP 6 requires
-+    // aligned input and output buffers, so stage only the chunks that need it.
-+    constexpr size_t alignment = nvcompLZ4RequiredDecompressionAlignment;
-+    const auto &in_chunk_sizes = params_.GetInChunkSizes();
-+    auto original_output_ptrs = inflated_ptrs_;
-+    for (size_t i = 0; i < total_chunks_num; i++) {
-+      if (reinterpret_cast<uintptr_t>(input_ptrs_[i]) % alignment != 0) {
-+        auto *aligned_input = scratchpad.AllocateGPU<uint8_t>(in_chunk_sizes[i], alignment);
-+        CUDA_CALL(cudaMemcpyAsync(aligned_input, input_ptrs_[i], in_chunk_sizes[i],
-+                                  cudaMemcpyDeviceToDevice, stream));
-+        input_ptrs_[i] = aligned_input;
-+      }
-+      if (reinterpret_cast<uintptr_t>(inflated_ptrs_[i]) % alignment != 0) {
-+        inflated_ptrs_[i] = scratchpad.AllocateGPU<uint8_t>(inflated_sizes_[i], alignment);
-+      }
-+    }
-     size_t *actual_out_sizes = scratchpad.AllocateGPU<size_t>(total_chunks_num);
- 
-     auto [in_sizes, in, out_sizes, out] = scratchpad.ToContiguousGPU(
-@@ -86,14 +103,14 @@ class InflateOpGpuLZ4Impl : public InflateOpImplBase<GPUBackend> {
-     }
- 
-     size_t tempSize;
--    CUDA_CALL(nvcompBatchedLZ4DecompressGetTempSizeAsync(
-+    CUDA_CALL(nvcompBatchedLZ4DecompressGetTempSize(
-         total_chunks_num,
-         params_.GetMaxOutChunkVol() * element_type_.size(),
-         {},
-         &tempSize,
--        params_.GetMaxOutVol() * element_type_.size()));
-+        params_.GetMaxOutVol() * element_type_.size(), stream));
- 
--    void *temp = scratchpad.AllocateGPU<uint8_t>(tempSize);
-+    void *temp = scratchpad.AllocateGPU<uint8_t>(tempSize, alignment);
-     nvcompStatus_t *device_statuses = scratchpad.AllocateGPU<nvcompStatus_t>(total_chunks_num);
-     CUDA_CALL(nvcompBatchedLZ4DecompressAsync(in, in_sizes, out_sizes, actual_out_sizes,
-                                                total_chunks_num, temp, tempSize, out, {},
-@@ -104,6 +121,12 @@ class InflateOpGpuLZ4Impl : public InflateOpImplBase<GPUBackend> {
-     // Here, we take care of the opposite case, when the allocations are bigger than really
-     // necessary and thus may contain some uninitialized memory.
-     FillTheTails(output.type(), total_chunks_num, out, actual_out_sizes, out_sizes, stream);
-+    for (size_t i = 0; i < total_chunks_num; i++) {
-+      if (inflated_ptrs_[i] != original_output_ptrs[i]) {
-+        CUDA_CALL(cudaMemcpyAsync(original_output_ptrs[i], inflated_ptrs_[i], inflated_sizes_[i],
-+                                  cudaMemcpyDeviceToDevice, stream));
-+      }
-+    }
-   }
- 
-  protected:
-diff --git a/dali/test/python/operator_1/test_inflate.py b/dali/test/python/operator_1/test_inflate.py
-index fd34e694..2cb176c0 100644
---- a/dali/test/python/operator_1/test_inflate.py
-+++ b/dali/test/python/operator_1/test_inflate.py
-@@ -167,6 +167,38 @@ def test_checks_sufficient_output_buffer():
-     check_batch(inflated, [sample], batch_size=1)
- 
- 
-+@has_operator("decoders.inflate")
-+@restrict_platform(min_compute_cap=6.0)
-+@params(
-+    *[
-+        (dtype, offset, oversized)
-+        for dtype in [np.uint8, np.uint16]
-+        for offset in range(4)
-+        for oversized in [False, True]
-+    ]
-+)
-+def test_unaligned_chunks(dtype, offset, oversized):
-+    sample = np.arange(15, dtype=dtype).reshape(3, 5)
-+    chunks = [sample_to_lz4(frame) for frame in sample]
-+    sizes = np.array([len(chunk) for chunk in chunks], dtype=np.int32)
-+    offsets = np.array(offset + np.cumsum([0] + list(sizes[:-1])), dtype=np.int32)
-+    compressed = np.concatenate([np.zeros(offset, dtype=np.uint8), *chunks])
-+
-+    @pipeline_def(batch_size=1, num_threads=4, device_id=0)
-+    def pipeline():
-+        data = fn.external_source(source=lambda: compressed, batch=False)
-+        return fn.decoders.inflate(
-+            data.gpu(),
-+            shape=[7 if oversized else 5],
-+            dtype=np_type_to_dali(dtype),
-+            chunk_offsets=offsets,
-+            chunk_sizes=sizes,
-+        )
-+
-+    (inflated,) = pipeline().run()
-+    check_batch(inflated, [sample], batch_size=1, oversized_shape=oversized)
-+
-+
- def _test_scalar_shape(dtype, shape, layout):
-     def sample_source(sample_info):
-         sample_size = np.prod(shape)
-diff --git a/docker/Dockerfile.cuda129.aarch64.deps b/docker/Dockerfile.cuda129.aarch64.deps
-index cf97e4cb..f3580637 100644
---- a/docker/Dockerfile.cuda129.aarch64.deps
-+++ b/docker/Dockerfile.cuda129.aarch64.deps
-@@ -12,7 +12,7 @@ RUN curl -LO https://developer.download.nvidia.com/compute/cuda/12.9.1/local_ins
-     rm -f cuda_*.run;
- 
- RUN CUFILE_VERSION=1.14.1.1-1 && \
--    NVCOMP_VERSION=5.3.0.16 && \
-+    NVCOMP_VERSION=6.0.0.12 && \
-     CUDA_VERSION_MAJOR=12 && \
-     CUDA_VERSION_MINOR=9 && \
-     apt-get update && \
-diff --git a/docker/Dockerfile.cuda129.x86_64.deps b/docker/Dockerfile.cuda129.x86_64.deps
-index 12e237d0..b962a838 100644
---- a/docker/Dockerfile.cuda129.x86_64.deps
-+++ b/docker/Dockerfile.cuda129.x86_64.deps
-@@ -12,7 +12,7 @@ RUN curl -LO https://developer.download.nvidia.com/compute/cuda/12.9.1/local_ins
-     rm -f cuda_*.run;
- 
- RUN CUFILE_VERSION=1.14.1.1-1 && \
--    NVCOMP_VERSION=5.3.0.16 && \
-+    NVCOMP_VERSION=6.0.0.12 && \
-     CUDA_VERSION_MAJOR=12 && \
-     CUDA_VERSION_MINOR=9 && \
-     apt-get update && \
-diff --git a/docker/Dockerfile.cuda134.aarch64.deps b/docker/Dockerfile.cuda134.aarch64.deps
-index 743bd52e..1548d3b8 100644
---- a/docker/Dockerfile.cuda134.aarch64.deps
-+++ b/docker/Dockerfile.cuda134.aarch64.deps
-@@ -7,7 +7,7 @@ RUN CUDA_SUBVERSION=13.4.2-1 && \
-     CUFILE_VERSION=1.19.1.55-1 && \
-     CUDA_VERSION_MAJOR=13 && \
-     CUDA_VERSION_MINOR=4 && \
--    NVCOMP_VERSION=5.3.0.16 && \
-+    NVCOMP_VERSION=6.0.0.12 && \
-     apt-get update && \
-     apt-get install wget software-properties-common -y && \
-     apt-key adv --fetch-keys https://developer.download.nvidia.com/compute/cuda/repos/ubuntu2204/sbsa/3bf863cc.pub && \
-diff --git a/docker/Dockerfile.cuda134.x86_64.deps b/docker/Dockerfile.cuda134.x86_64.deps
-index 2035d956..c61f1286 100644
---- a/docker/Dockerfile.cuda134.x86_64.deps
-+++ b/docker/Dockerfile.cuda134.x86_64.deps
-@@ -7,7 +7,7 @@ RUN CUDA_SUBVERSION=13.4.2-1 && \
-     CUFILE_VERSION=1.19.1.55-1 && \
-     CUDA_VERSION_MAJOR=13 && \
-     CUDA_VERSION_MINOR=4 && \
--    NVCOMP_VERSION=5.3.0.16 && \
-+    NVCOMP_VERSION=6.0.0.12 && \
-     apt-get update && \
-     apt-get install wget software-properties-common -y && \
-     apt-key adv --fetch-keys https://developer.download.nvidia.com/compute/cuda/repos/ubuntu2204/x86_64/3bf863cc.pub && \
-diff --git a/internal_tools/stub_generator/nvcomp.json b/internal_tools/stub_generator/nvcomp.json
-index 899e2ed5..656bc5fd 100644
---- a/internal_tools/stub_generator/nvcomp.json
-+++ b/internal_tools/stub_generator/nvcomp.json
-@@ -6,7 +6,7 @@
-    "calling_conv":"",
-    "not_found_error":"nvcompErrorNotSupported",
-    "functions": {
--      "nvcompBatchedLZ4DecompressGetTempSizeAsync": {},
-+      "nvcompBatchedLZ4DecompressGetTempSize": {},
-       "nvcompBatchedLZ4DecompressAsync": {},
-       "nvcompBatchedLZ4GetDecompressSizeAsync": {},
-       "nvcompGetStatusString": {
--- 
-2.43.0
-
diff --git a/pkgs/development/cuda-modules/packages/dali/nvimgcodec-0.10.patch b/pkgs/development/cuda-modules/packages/dali/nvimgcodec-0.10.patch
deleted file mode 100644
index 5ddd53aeb91d..000000000000
--- a/pkgs/development/cuda-modules/packages/dali/nvimgcodec-0.10.patch
+++ /dev/null
@@ -1,82 +0,0 @@
-From 39ad05eb58dde6e493d3e811dea3d6bcd68e1039 Mon Sep 17 00:00:00 2001
-From: Joaquin Anton Guirao <janton@nvidia.com>
-Date: Wed, 4 Nov 2026 08:39:25 +0100
-Subject: [PATCH] Integrate nvimgcodec 0.10.0
-
-- Require nvimgcodec >=0.10.0,<0.11.0.
-- Use the NVIMGCODEC_MAKE_SEMANTIC_VERSION macro (the unprefixed name was
-  removed in 0.10.0) in ImageDecoder::version_at_least, and cast
-  NVIMGCODEC_VER to int when comparing against the runtime version in
-  EnforceMinimumNvimgcodecVersion (-Wsign-compare is an error).
-- Point the FetchContent header fallback at the 0.10.0.9 archives for
-  CUDA 12 and 13.
-
-Signed-off-by: Joaquin Anton Guirao <janton@nvidia.com>
----
- cmake/Dependencies.common.cmake         | 12 ++++++------
- dali/operators/imgcodec/image_decoder.h |  4 ++--
- dali/operators/operators.cc             |  2 +-
- 3 files changed, 9 insertions(+), 9 deletions(-)
-
-diff --git a/cmake/Dependencies.common.cmake b/cmake/Dependencies.common.cmake
-index 89a233b935e..434572bb83f 100644
---- a/cmake/Dependencies.common.cmake
-+++ b/cmake/Dependencies.common.cmake
-@@ -352,8 +352,8 @@ endif()
- ##################################################################
- set(DALI_INSTALL_REQUIRES_NVIMGCODEC "")
- if(BUILD_NVIMAGECODEC)
--  set(NVIMGCODEC_MIN_VERSION "0.9.0")
--  set(NVIMGCODEC_MAX_VERSION "0.10.0")
-+  set(NVIMGCODEC_MIN_VERSION "0.10.0")
-+  set(NVIMGCODEC_MAX_VERSION "0.11.0")
-   message(STATUS "nvImageCodec - requires version >=${NVIMGCODEC_MIN_VERSION}, <${NVIMGCODEC_MAX_VERSION}")
-   if (WITH_DYNAMIC_NVIMGCODEC)
-     message(STATUS "nvImageCodec - dynamic load")
-@@ -371,14 +371,14 @@ if(BUILD_NVIMAGECODEC)
-       if ("${CUDA_VERSION_MAJOR}" EQUAL "13")
-         FetchContent_Declare(
-             nvimgcodec_headers
--            URL      https://developer.download.nvidia.com/compute/nvimgcodec/redist/nvimgcodec/linux-x86_64/nvimgcodec-linux-x86_64-0.9.0.20_cuda13-archive.tar.xz
--            URL_HASH SHA512=a7a07e8f297eaeb41c51769dba57bd56773a88c2612df8bc7c563c8679ffb2da137106589af48f4448a1481764ca62bf5e1250dbfd017e3acbf394b1680e92c1
-+            URL      https://developer.download.nvidia.com/compute/nvimgcodec/redist/nvimgcodec/linux-x86_64/nvimgcodec-linux-x86_64-0.10.0.9_cuda13-archive.tar.xz
-+            URL_HASH SHA512=66fa44280a327f1c876b0329cd5f823fad857aa786f970b611181146913c36331df50ba2ceb824a1e4c2648c3ab2dd9d1cdbe9f557b5e1bdbcd4a1a94597d213
-         )
-       elseif ("${CUDA_VERSION_MAJOR}" EQUAL "12")
-         FetchContent_Declare(
-             nvimgcodec_headers
--            URL      https://developer.download.nvidia.com/compute/nvimgcodec/redist/nvimgcodec/linux-x86_64/nvimgcodec-linux-x86_64-0.9.0.20_cuda12-archive.tar.xz
--            URL_HASH SHA512=687e88cd850574bcfd7dbd5b728580ac4a8bd00ba64ed27f1866efa2b01c7ae0743617daddc3f3b743089484cfdd7fff85d1dc3c0fd99e016988171fbaf83363
-+            URL      https://developer.download.nvidia.com/compute/nvimgcodec/redist/nvimgcodec/linux-x86_64/nvimgcodec-linux-x86_64-0.10.0.9_cuda12-archive.tar.xz
-+            URL_HASH SHA512=3adada7a49fc60eed735853b453d82a3dc5e6edb8bf7d462e3db1b68c8d509e5be5b4a6e85fe2ed4fedc0e2b01b033b3ad10749d86cafa3f07b6775aec1bbd5d
-         )
-       else()
-         message(FATAL_ERROR "Unsupported CUDA major version: ${CUDA_VERSION_MAJOR}")
-diff --git a/dali/operators/imgcodec/image_decoder.h b/dali/operators/imgcodec/image_decoder.h
-index eabc29b96cf..faaa028ed43 100644
---- a/dali/operators/imgcodec/image_decoder.h
-+++ b/dali/operators/imgcodec/image_decoder.h
-@@ -516,8 +516,8 @@ class ImageDecoder : public StatelessOperator<Backend> {
-   bool version_at_least(int req_major, int req_minor, int req_patch) {
-     int major = -1, minor = -1, patch = -1;
-     get_nvimgcodec_version(&major, &minor, &patch);
--    return MAKE_SEMANTIC_VERSION(major, minor, patch) >=
--           MAKE_SEMANTIC_VERSION(req_major, req_minor, req_patch);
-+    return NVIMGCODEC_MAKE_SEMANTIC_VERSION(major, minor, patch) >=
-+           NVIMGCODEC_MAKE_SEMANTIC_VERSION(req_major, req_minor, req_patch);
-   }
- 
-   /**
-diff --git a/dali/operators/operators.cc b/dali/operators/operators.cc
-index 8da3b93a98a..458458e13d4 100644
---- a/dali/operators/operators.cc
-+++ b/dali/operators/operators.cc
-@@ -66,7 +66,7 @@ DLL_PUBLIC void EnforceMinimumNvimgcodecVersion() {
-   int minor = NVIMGCODEC_MINOR_FROM_SEMVER(version);
-   int patch = NVIMGCODEC_PATCH_FROM_SEMVER(version);
- 
--  if (version < NVIMGCODEC_VER) {
-+  if (version < static_cast<int>(NVIMGCODEC_VER)) {
-     std::stringstream ss;
-     ss << "DALI requires nvImageCodec at minimum version " << NVIMGCODEC_VER_MAJOR << "."
-        << NVIMGCODEC_VER_MINOR << "." << NVIMGCODEC_VER_PATCH << ", but got " << major << "."
diff --git a/pkgs/development/cuda-modules/packages/dali/package.nix b/pkgs/development/cuda-modules/packages/dali/package.nix
index 76aa85117aa7..850d668eee4e 100644
--- a/pkgs/development/cuda-modules/packages/dali/package.nix
+++ b/pkgs/development/cuda-modules/packages/dali/package.nix
@@ -12,7 +12,6 @@
   cutlass,
   dlpack,
   fetchFromGitHub,
-  fetchpatch2,
   ffmpeg_8-headless,
   flags,
   gitUpdater,
@@ -46,7 +45,7 @@ backendStdenv.mkDerivation (finalAttrs: {
   # NOTE: Depends on the CUDA package set, so use cudaNamePrefix.
   name = "${cudaNamePrefix}-${finalAttrs.pname}-${finalAttrs.version}";
   pname = "dali";
-  version = "2.4.0";
+  version = "2.5.0";
 
   src = fetchFromGitHub {
     owner = "NVIDIA";
@@ -57,50 +56,23 @@ backendStdenv.mkDerivation (finalAttrs: {
     # Fetch only those; the others are replaced by Nixpkgs packages or unused. Without a pathspec, `git submodule update
     # --init` initializes (and so clones) only the submodules whose path matches a submodule.active pattern, and sets no
     # submodule.<name>.active (which would outrank the patterns). The patterns are matched in every repository, nested
-    # ones included, so CV-CUDA's own submodules (under 3rdparty) and any submodule a later version adds at another path
-    # are left as empty directories. They are GIT_CONFIG_* entries, appended like nix-prefetch-git's own, because
-    # fetchgit's gitConfigFile would replace the user's config.gitConfigFile.
+    # ones included. They are GIT_CONFIG_* entries, appended like nix-prefetch-git's own, because fetchgit's
+    # gitConfigFile would replace the user's config.gitConfigFile.
     preFetch = ''
       for path in third_party/{cocoapi,cvcuda,ffts}; do
         i=''${GIT_CONFIG_COUNT:-0}
         export GIT_CONFIG_COUNT=$((i + 1)) "GIT_CONFIG_KEY_$i=submodule.active" "GIT_CONFIG_VALUE_$i=$path"
       done
     '';
-    hash = "sha256-NTRJFhOe5CtjOuPFDZmNuAUV9zkRG8g0aE2/2QClfaU=";
+    hash = "sha256-tbLl2uurlnkMPoNI57wqK/CuCQPHV69M3FgT5zwYcWs=";
   };
 
   patches = [
-    # Update nvCOMP to 6.0: DALI 2.4.0 loads libnvcomp.so.5 and uses the nvCOMP 5 LZ4 API, while Nixpkgs has nvCOMP 6.
-    # The two commits of https://github.com/NVIDIA/DALI/pull/6530, ad607fa44f20392718258fc2a6a28ecf1b79590b and
-    # 9c3b5760bfe021d0d6f974ad1559bcc13c7c463c, which apply to 2.4.0 as they are. The PR is open (a draft), so they are
-    # vendored with `git format-patch` (a rebase of the PR could let GitHub garbage-collect them).
-    ./nvcomp-6.patch
-    ./nvcomp-6-batch-staging-copies.patch
-    # Support nvImageCodec 0.10: DALI 2.4.0 requires nvImageCodec older than 0.10 and uses MAKE_SEMANTIC_VERSION, which
-    # 0.10 renamed to NVIMGCODEC_MAKE_SEMANTIC_VERSION. Backport the nvImageCodec integration from
-    # https://github.com/NVIDIA/DALI/pull/6608, merged after 2.4.0.
-    ./nvimgcodec-0.10.patch
-    # Find the headers of the CUDA libraries DALI generates dlopen stubs from (the driver, cuFile, cuFFT, NPP and NVML)
-    # with find_path, instead of expecting them in CUDAToolkit_TARGET_DIR/include, which is cuda_nvcc's.
-    # From https://github.com/NVIDIA/DALI/pull/6550, merged after 2.4.0.
-    (fetchpatch2 {
-      name = "find-cuda-library-headers.patch";
-      url = "https://github.com/NVIDIA/DALI/commit/e6dd6294ecbb6aa242da5d7864208a466d22bac2.patch?full_index=1";
-      hash = "sha256-6rdej/M7LjHkXUHexRIUvYlSKq/aeQjdZXrdk3o4Mag=";
-    })
-    # Warn instead of failing when the old thread pool (which the mixed image decoder uses) can't pin its threads to the
-    # GPU's CPUs, as when NVML can't read the CPU topology from /sys, which the sandbox lacks
-    # (https://github.com/NVIDIA/DALI/issues/6551). From https://github.com/NVIDIA/DALI/pull/6552, which is open, so it
-    # is vendored, without its tests: `git format-patch -1 5e1262eed055a93fa9c4eea7b3bee8178ca3abd6 --
-    # dali/pipeline/util/thread_pool.cc`.
-    ./warn-on-old-thread-pool-affinity-failures.patch
     # DALI builds only some CV-CUDA operators (CV_CUDA_SRC_PATERN), not FindHomography, the only user of cuSOLVER and
     # cuBLAS; link them only when FindHomography is built, instead of requiring their static libraries
     # (https://github.com/CVCUDA/CV-CUDA/issues/302). CV-CUDA doesn't accept outside contributions, so the fix is
     # vendored: `git format-patch -1 --src-prefix=a/third_party/cvcuda/ --dst-prefix=b/third_party/cvcuda/` of
-    # https://github.com/ConnorBaker/CV-CUDA/commit/7fa7b7bedd46a6e346d2bf1504388e7dd00138ed, the backport of
-    # https://github.com/ConnorBaker/CV-CUDA/commit/e9ecacfcedf41b9c4518696c268e2518c3133643 to ef50300b (DALI 2.4.0's
-    # third_party/cvcuda). The prefixes apply it to the submodule's checkout.
+    # https://github.com/ConnorBaker/CV-CUDA/commit/e9ecacfcedf41b9c4518696c268e2518c3133643.
     ./cvcuda-link-solver-only-for-find-homography.patch
   ];
 
@@ -208,6 +180,7 @@ backendStdenv.mkDerivation (finalAttrs: {
     # Links CV-CUDA against stubs of glibc 2.17's libdl, librt and libpthread, which are Git LFS objects (missing from
     # the source), to run on distributions with an older glibc.
     (cmakeBool "ENABLE_COMPAT_OLD_GLIBC" false)
+    (cmakeFeature "CVCUDA_NVTX_INCLUDE_DIR" "${lib.getInclude nvtx}/include")
     # Defaults to the static library
     (cmakeBool "Protobuf_USE_STATIC_LIBS" false)
   ];
diff --git a/pkgs/development/cuda-modules/packages/dali/warn-on-old-thread-pool-affinity-failures.patch b/pkgs/development/cuda-modules/packages/dali/warn-on-old-thread-pool-affinity-failures.patch
deleted file mode 100644
index a29d1da60c4d..000000000000
--- a/pkgs/development/cuda-modules/packages/dali/warn-on-old-thread-pool-affinity-failures.patch
+++ /dev/null
@@ -1,47 +0,0 @@
-From 5e1262eed055a93fa9c4eea7b3bee8178ca3abd6 Mon Sep 17 00:00:00 2001
-From: Janusz Lisiecki <jlisiecki@nvidia.com>
-Date: Mon, 26 Oct 2026 08:36:47 +0100
-Subject: [PATCH] Warn on CPU affinity failures in the old thread pool
-
-Treat affinity setup as best effort, matching NewThreadPool. This lets
-mixed image decoding continue when NVML cannot report CPU topology.
-
-Add regression tests for affinity failure recovery and task exception
-propagation.
-
-Fixes #6551.
-
-Signed-off-by: Janusz Lisiecki <jlisiecki@nvidia.com>
----
- dali/pipeline/util/thread_pool.cc | 7 ++++++-
- 1 file changed, 6 insertions(+), 1 deletion(-)
-
-diff --git a/dali/pipeline/util/thread_pool.cc b/dali/pipeline/util/thread_pool.cc
-index 5c1bd84..e044cca 100644
---- a/dali/pipeline/util/thread_pool.cc
-+++ b/dali/pipeline/util/thread_pool.cc
-@@ -15,6 +15,7 @@
- #include <chrono>
- #include <cstdlib>
- #include <limits>
-+#include <typeinfo>
- #include <utility>
- #include "dali/pipeline/util/thread_pool.h"
- #if NVML_ENABLED
-@@ -153,8 +154,12 @@ void OldThreadPool::ThreadMain(int thread_id, int device_id, bool set_affinity,
-       nvml::SetCPUAffinity(core);
-     }
- #endif
-+  } catch (const std::exception &e) {
-+    DALI_WARN("Couldn't set thread affinity in thread ", thread_id, " of thread pool \"",
-+              name, "\". Exception ", typeid(e).name(), ": ", e.what());
-   } catch (...) {
--    tl_errors_[thread_id].push(std::current_exception());
-+    DALI_WARN("Couldn't set thread affinity in thread ", thread_id, " of thread pool \"",
-+              name, "\". Unknown error.");
-   }
- 
-   while (running_) {
--- 
-2.43.0
-
