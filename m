From: "Anund" <anundm@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/67] rocmPackages_10.rocm-runtime: 7.2.4 -> 10.0
Date: Mon, 07 Dec 2026 13:04:52 +0000
Message-ID: <598757.patch.abd6dfb56de9@nixpkgs.nixlore.dev>
In-Reply-To: <598757@nixpkgs.nixlore.dev>
References: <598757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598757/commits/abd6dfb56de9cc43fbdbe25d17391ff3224d5027
X-GitHub-Login: anund
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261207130452.BeAo4Yizy_0U4YHJ035nZNJIhRJGKRsZYnG5pwi9EQo@z>

---
 pkgs/development/rocm-modules/10/default.nix  |  6 +-
 .../rocm-modules/10/rocm-runtime/default.nix  | 23 ++----
 .../10/rocm-runtime/queue-failure.patch       | 71 -------------------
 .../remove-hsa-aqlprofile-dep.patch           | 27 -------
 4 files changed, 8 insertions(+), 119 deletions(-)
 delete mode 100644 pkgs/development/rocm-modules/10/rocm-runtime/queue-failure.patch
 delete mode 100644 pkgs/development/rocm-modules/10/rocm-runtime/remove-hsa-aqlprofile-dep.patch

diff --git a/pkgs/development/rocm-modules/10/default.nix b/pkgs/development/rocm-modules/10/default.nix
index 21bbd9907f12..fb45a28b95ea 100644
--- a/pkgs/development/rocm-modules/10/default.nix
+++ b/pkgs/development/rocm-modules/10/default.nix
@@ -57,9 +57,9 @@ let
         inherit (llvm) clang;
       };
 
-      #  rocm-runtime = self.callPackage ./rocm-runtime {
-      #    stdenv = origStdenv;
-      #  };
+      rocm-runtime = self.callPackage ./rocm-runtime {
+        stdenv = origStdenv;
+      };
 
       rocm-smi = pyPackages.callPackage ./rocm-smi {
         inherit (self) rocmUpdateScript;
diff --git a/pkgs/development/rocm-modules/10/rocm-runtime/default.nix b/pkgs/development/rocm-modules/10/rocm-runtime/default.nix
index 255fce0eb24e..fabab1c192f8 100644
--- a/pkgs/development/rocm-modules/10/rocm-runtime/default.nix
+++ b/pkgs/development/rocm-modules/10/rocm-runtime/default.nix
@@ -6,6 +6,7 @@
   rocmUpdateScript,
   pkg-config,
   cmake,
+  python3,
   xxd,
   rocm-device-libs,
   rocprofiler-register,
@@ -17,17 +18,17 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "rocm-runtime";
-  version = "7.2.4";
+  version = "10.0";
 
   src = fetchFromGitHub {
     owner = "ROCm";
     repo = "rocm-systems";
-    tag = "rocm-${finalAttrs.version}";
+    tag = "therock-${finalAttrs.version}";
     sparseCheckout = [
       "projects/rocr-runtime"
       "shared"
     ];
-    hash = "sha256-hcyjOLMtoBX/p6r6R9Bl9635DuvI6rTn1KziHMeyYM0=";
+    hash = "sha256-KVH8jhtjUIRNCF3gid7ZuW+XmSLRJqZtLMY+hOtXggw=";
   };
   sourceRoot = "${finalAttrs.src.name}/projects/rocr-runtime";
 
@@ -39,6 +40,7 @@ stdenv.mkDerivation (finalAttrs: {
   nativeBuildInputs = [
     pkg-config
     cmake
+    python3
     xxd # used by create_hsaco_ascii_file.sh
     llvm.rocm-toolchain
   ];
@@ -60,24 +62,12 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   patches = [
-    # Vendored upstream PR for fix for segfault when queue allocation fails
-    # https://github.com/ROCm/rocm-systems/pull/2850
-    ./queue-failure.patch
     (fetchpatch {
       # [PATCH] rocr: Extend HIP ISA compatibility check
       hash = "sha256-8r2Lb5lBfFaZC3knCxfXGcnkzNv6JxOKyJn2rD5gus4=";
       url = "https://github.com/GZGavinZhao/rocm-systems/commit/dcef23cf896f4dcbc7ed81abeaa4ec2208dcdd8c.patch";
       relative = "projects/rocr-runtime";
     })
-    (fetchpatch {
-      # [PATCH] kfd_ioctl: fix UB due to 1 << 31
-      url = "https://github.com/ROCm/ROCR-Runtime/commit/41bfc66aef437a5b349f71105fa4b907cc7e17d5.patch";
-      hash = "sha256-A7VhPR3eSsmjq2cTBSjBIz9i//WiNjoXm0EsRKtF+ns=";
-    })
-    # This causes a circular dependency, aqlprofile relies on hsa-runtime64
-    # which is part of rocm-runtime
-    # Worked around by having rocprofiler load aqlprofile directly
-    ./remove-hsa-aqlprofile-dep.patch
   ];
 
   postPatch = ''
@@ -87,9 +77,6 @@ stdenv.mkDerivation (finalAttrs: {
       runtime/hsa-runtime/image/blit_src/create_hsaco_ascii_file.sh
     patchShebangs --host image core runtime
 
-    substituteInPlace CMakeLists.txt \
-      --replace 'hsa/include/hsa' 'include/hsa'
-
     substituteInPlace runtime/hsa-runtime/image/blit_src/CMakeLists.txt \
       --replace-fail 'COMMAND clang' "COMMAND ${llvm.rocm-toolchain}/bin/clang"
 
diff --git a/pkgs/development/rocm-modules/10/rocm-runtime/queue-failure.patch b/pkgs/development/rocm-modules/10/rocm-runtime/queue-failure.patch
deleted file mode 100644
index f9087144bc22..000000000000
--- a/pkgs/development/rocm-modules/10/rocm-runtime/queue-failure.patch
+++ /dev/null
@@ -1,71 +0,0 @@
-From b7717446c85d08b2d7c0c60ba3ac0eff11ee6120 Mon Sep 17 00:00:00 2001
-From: Luna Nova <git@lunnova.dev>
-Date: Tue, 20 Jan 2026 12:55:45 -0800
-Subject: [PATCH 1/2] rocm-runtime: fix crash in QueueCreate due to trying to
- free non allocated scratch
-
-if (scratch.main_queue_base != nullptr) before calling ReleaseQueueMainScratch
-because ReleaseQueueMainScratch is only valid if main_queue_base is set
-and the scope guard can fire for an error allocating the queue.
----
- .../runtime/hsa-runtime/core/runtime/amd_gpu_agent.cpp        | 4 +++-
- 1 file changed, 3 insertions(+), 1 deletion(-)
-
-diff --git a/runtime/hsa-runtime/core/runtime/amd_gpu_agent.cpp b/runtime/hsa-runtime/core/runtime/amd_gpu_agent.cpp
-index 01b01fe869..83db40dacc 100644
---- a/runtime/hsa-runtime/core/runtime/amd_gpu_agent.cpp
-+++ b/runtime/hsa-runtime/core/runtime/amd_gpu_agent.cpp
-@@ -1792,7 +1792,9 @@ hsa_status_t GpuAgent::QueueCreate(size_t size, hsa_queue_type32_t queue_type, u
-   scratch.main_queue_base = nullptr;
-   scratch.main_queue_process_offset = 0;
- 
--  MAKE_NAMED_SCOPE_GUARD(scratchGuard, [&]() { ReleaseQueueMainScratch(scratch); });
-+  MAKE_NAMED_SCOPE_GUARD(scratchGuard, [&]() {
-+    if (scratch.main_queue_base != nullptr) ReleaseQueueMainScratch(scratch);
-+  });
- 
-   if (scratch.main_size != 0) {
-     AcquireQueueMainScratch(scratch);
--- 
-2.52.0
-
-
-From 9c1746cd76a703e4d2321dc2ffe85fc61bfd2f21 Mon Sep 17 00:00:00 2001
-From: Luna Nova <git@lunnova.dev>
-Date: Tue, 20 Jan 2026 13:00:32 -0800
-Subject: [PATCH 2/2] rocm-runtime: log for errors in QueueCreate
-
----
- .../runtime/hsa-runtime/core/runtime/amd_gpu_agent.cpp   | 9 ++++++++-
- 1 file changed, 8 insertions(+), 1 deletion(-)
-
-diff --git a/runtime/hsa-runtime/core/runtime/amd_gpu_agent.cpp b/runtime/hsa-runtime/core/runtime/amd_gpu_agent.cpp
-index 83db40dacc..ae68732eb5 100644
---- a/runtime/hsa-runtime/core/runtime/amd_gpu_agent.cpp
-+++ b/runtime/hsa-runtime/core/runtime/amd_gpu_agent.cpp
-@@ -1799,6 +1799,9 @@ hsa_status_t GpuAgent::QueueCreate(size_t size, hsa_queue_type32_t queue_type, u
-   if (scratch.main_size != 0) {
-     AcquireQueueMainScratch(scratch);
-     if (scratch.main_queue_base == nullptr) {
-+      LogPrint(HSA_AMD_LOG_FLAG_INFO,
-+               "Failed to allocate scratch memory for queue, size=%zu, node=%u",
-+               scratch.main_size, node_id());
-       return HSA_STATUS_ERROR_OUT_OF_RESOURCES;
-     }
-   }
-@@ -1827,7 +1830,11 @@ hsa_status_t GpuAgent::QueueCreate(size_t size, hsa_queue_type32_t queue_type, u
-             node_id()));
-   }
- 
--  if (!shared_queue) return HSA_STATUS_ERROR_OUT_OF_RESOURCES;
-+  if (!shared_queue) {
-+    LogPrint(HSA_AMD_LOG_FLAG_INFO,
-+             "Failed to allocate shared queue descriptor memory, node=%u", node_id());
-+    return HSA_STATUS_ERROR_OUT_OF_RESOURCES;
-+  }
- 
-   auto aql_queue = new AqlQueue(shared_queue, this, size, node_id(), scratch, event_callback, data,
-                                 flags);
--- 
-2.52.0
-
diff --git a/pkgs/development/rocm-modules/10/rocm-runtime/remove-hsa-aqlprofile-dep.patch b/pkgs/development/rocm-modules/10/rocm-runtime/remove-hsa-aqlprofile-dep.patch
deleted file mode 100644
index b8ed57d049bc..000000000000
--- a/pkgs/development/rocm-modules/10/rocm-runtime/remove-hsa-aqlprofile-dep.patch
+++ /dev/null
@@ -1,27 +0,0 @@
-libhsa-amd-aqlprofile64 library is unfree
-Bug: https://github.com/ROCm/ROCm/issues/1781
---- a/runtime/hsa-runtime/core/runtime/amd_gpu_agent.cpp
-+++ b/runtime/hsa-runtime/core/runtime/amd_gpu_agent.cpp
-@@ -1333,11 +1333,6 @@ hsa_status_t GpuAgent::GetInfo(hsa_agent_info_t attribute, void* value) const {
-         setFlag(HSA_EXTENSION_AMD_PC_SAMPLING);
-       }
- 
--      if (os::LibHandle lib = os::LoadLib(kAqlProfileLib)) {
--        os::CloseLib(lib);
--        setFlag(HSA_EXTENSION_AMD_AQLPROFILE);
--      }
--
-       setFlag(HSA_EXTENSION_AMD_PROFILER);
- 
-       break;
---- a/runtime/hsa-runtime/core/runtime/hsa.cpp
-+++ b/runtime/hsa-runtime/core/runtime/hsa.cpp
-@@ -490,7 +490,7 @@ hsa_status_t hsa_system_get_major_extension_table(uint16_t extension, uint16_t v
-     return HSA_STATUS_SUCCESS;
-   }
- 
--  if (extension == HSA_EXTENSION_AMD_AQLPROFILE) {
-+  if (0) {
-     if (version_major != hsa_ven_amd_aqlprofile_VERSION_MAJOR) {
-       debug_print("aqlprofile API incompatible ver %d, current ver %d\n",
-         version_major, hsa_ven_amd_aqlprofile_VERSION_MAJOR);
