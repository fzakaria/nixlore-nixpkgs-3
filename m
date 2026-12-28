From: "Connor Baker" <ConnorBaker01@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 31/34] cudaPackages_13_5.cuvs: fix Vamana launch bounds on SM 10.7
Date: Mon, 28 Dec 2026 03:58:47 +0000
Message-ID: <608339.patch.38cd25fed741@nixpkgs.nixlore.dev>
In-Reply-To: <608339@nixpkgs.nixlore.dev>
References: <608339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608339/commits/38cd25fed7415ebb124ebfcdafc85f388d34b870
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261228035847.Qd9C73B1Ft26gOtfMQg-vSIkR-7oNQMoXWZO5q-TRzY@z>

Assisted-by: Freehand (OpenAI gpt-6.3-astra)
---
 .../cuda-modules/packages/cuvs/package.nix    |  4 +++
 .../cuvs/vamana-sm107-launch-bounds.patch     | 29 +++++++++++++++++++
 2 files changed, 33 insertions(+)
 create mode 100644 pkgs/development/cuda-modules/packages/cuvs/vamana-sm107-launch-bounds.patch

diff --git a/pkgs/development/cuda-modules/packages/cuvs/package.nix b/pkgs/development/cuda-modules/packages/cuvs/package.nix
index f311d68e94a0..b343f3767c22 100644
--- a/pkgs/development/cuda-modules/packages/cuvs/package.nix
+++ b/pkgs/development/cuda-modules/packages/cuvs/package.nix
@@ -73,6 +73,10 @@ backendStdenv.mkDerivation (finalAttrs: {
       else
         ./pq-kernel-no-optional-arg.patch
     )
+  ]
+  ++ lib.optionals useRapids2610 [
+    # https://github.com/NVIDIA/cuvs/pull/3288
+    ./vamana-sm107-launch-bounds.patch
   ];
 
   sourceRoot = "${finalAttrs.src.name}/cpp";
diff --git a/pkgs/development/cuda-modules/packages/cuvs/vamana-sm107-launch-bounds.patch b/pkgs/development/cuda-modules/packages/cuvs/vamana-sm107-launch-bounds.patch
new file mode 100644
index 000000000000..a5a0406ed25d
--- /dev/null
+++ b/pkgs/development/cuda-modules/packages/cuvs/vamana-sm107-launch-bounds.patch
@@ -0,0 +1,29 @@
+From 358230562fa4d3ac393762909747617c7fe60928 Mon Sep 17 00:00:00 2001
+From: Connor Baker <ConnorBaker01@gmail.com>
+Date: Mon, 28 Dec 2026 06:02:09 -0800
+Subject: [PATCH] Fix Vamana launch bounds on SM 10.7
+
+Assisted-by: Freehand (OpenAI gpt-6.3-astra)
+---
+ src/neighbors/detail/vamana/greedy_search.cuh | 5 +++--
+ 1 file changed, 3 insertions(+), 2 deletions(-)
+
+diff --git a/src/neighbors/detail/vamana/greedy_search.cuh b/src/neighbors/detail/vamana/greedy_search.cuh
+index 8255a1a..a1a4ce8 100644
+--- a/src/neighbors/detail/vamana/greedy_search.cuh
++++ b/src/neighbors/detail/vamana/greedy_search.cuh
+@@ -91,11 +91,12 @@ __global__ void SortPairsKernel(void* query_list_ptr, int num_queries, int topk)
+ // so the value must be selected per-architecture at compile time via __CUDA_ARCH__ -- a host-side
+ // runtime check (e.g. raft::resource::get_device_properties) cannot help, since every requested
+ // architecture still needs to compile successfully regardless of which branch would run at
+-// runtime. On SMs that cap at 1024 threads/SM (SM 7.2 Xavier / SM 7.5 Turing), 12 * 128 = 1536
++// runtime. SM 7.2, 7.5, and 10.7 cap resident threads at 1024 per SM, so 12 * 128 = 1536
+ // exceeds the limit and ptxas hard-errors ("value of threads per SM ... is out of range"). Use 8
+ // (8 * 128 = 1024) on those architectures and keep the tuned value of 12 elsewhere (>=1536
+ // threads/SM on every other currently supported architecture).
+-#if defined(__CUDA_ARCH__) && (__CUDA_ARCH__ == 720 || __CUDA_ARCH__ == 750)
++#if defined(__CUDA_ARCH__) && \
++  (__CUDA_ARCH__ == 720 || __CUDA_ARCH__ == 750 || __CUDA_ARCH__ == 1070)
+ #define VAMANA_GREEDY_MIN_BLOCKS_PER_SM 8
+ #else
+ #define VAMANA_GREEDY_MIN_BLOCKS_PER_SM 12
