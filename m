From: "Anund" <anundm@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 067/100] rocmPackages_10: fix nix expression issues raised in PR
Date: Tue, 29 Dec 2026 20:23:51 +0000
Message-ID: <609091.patch.c0c917467a5f@nixpkgs.nixlore.dev>
In-Reply-To: <609091@nixpkgs.nixlore.dev>
References: <609091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609091/commits/c0c917467a5f8f946286a6b3e6dcbb8bc427e9bb
X-GitHub-Login: charmoniumQ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../rocm-modules/10/llvm/default.nix          | 37 ++++++++-----------
 .../rocm-modules/10/miopen/default.nix        |  1 -
 .../10/rocprof-compute-viewer/default.nix     |  4 +-
 3 files changed, 17 insertions(+), 25 deletions(-)

diff --git a/pkgs/development/rocm-modules/10/llvm/default.nix b/pkgs/development/rocm-modules/10/llvm/default.nix
index 272d60cd4c3e..ac0b31e96bac 100644
--- a/pkgs/development/rocm-modules/10/llvm/default.nix
+++ b/pkgs/development/rocm-modules/10/llvm/default.nix
@@ -292,15 +292,12 @@ let
 in
 overrideLlvmPackagesRocm (s: {
   libllvm = (s.prev.libllvm.override { }).overrideAttrs (old: {
-    patches =
-      [ ]
-      ++ old.patches
-      ++ [
-        ./perf-increase-namestring-size.patch
-        # TODO: consider reapplying "Don't include aliases in RegisterClassInfo::IgnoreCSRForAllocOrder"
-        # it was reverted as it's a pessimization for non-GPU archs, but this compiler
-        # is used mostly for amdgpu
-      ];
+    patches = old.patches ++ [
+      ./perf-increase-namestring-size.patch
+      # TODO: consider reapplying "Don't include aliases in RegisterClassInfo::IgnoreCSRForAllocOrder"
+      # it was reverted as it's a pessimization for non-GPU archs, but this compiler
+      # is used mostly for amdgpu
+    ];
     dontStrip = profilableStdenv;
     hardeningDisable = [ "all" ];
     nativeBuildInputs = old.nativeBuildInputs ++ [ removeReferencesTo ];
@@ -358,18 +355,15 @@ overrideLlvmPackagesRocm (s: {
         passthru = old.passthru // {
           inherit gcc-prefix;
         };
-        patches =
-          [ ]
-          ++ old.patches
-          ++ [
-            # Never add FHS include paths
-            ./clang-bodge-ignore-systemwide-incls.diff
-            # Prevents builds timing out if a single compiler invocation is very slow but
-            # per-arch jobs are completing by ensuring there's terminal output
-            ./clang-log-jobs.diff
-            ./opt-offload-compress-on-by-default.patch
-            ./perf-shorten-gcclib-include-paths.patch
-          ];
+        patches = old.patches ++ [
+          # Never add FHS include paths
+          ./clang-bodge-ignore-systemwide-incls.diff
+          # Prevents builds timing out if a single compiler invocation is very slow but
+          # per-arch jobs are completing by ensuring there's terminal output
+          ./clang-log-jobs.diff
+          ./opt-offload-compress-on-by-default.patch
+          ./perf-shorten-gcclib-include-paths.patch
+        ];
         # ROCm 7.2 commits 4dda51261a6 "Replace hostexec with upstream rpc"
         # and 2ca1509d6d2 "Put the RTL, Back!", added CGEmitEmissaryExec.cpp which
         # includes ../../openmp/device/include/EmissaryIds.h, breaking
@@ -455,7 +449,6 @@ overrideLlvmPackagesRocm (s: {
       isGNU = false;
     };
   compiler-rt-libc = s.prev.compiler-rt-libc.overrideAttrs (old: {
-    patches = [ ] ++ old.patches;
     meta = old.meta // llvmMeta;
   });
   compiler-rt = s.final.compiler-rt-libc;
diff --git a/pkgs/development/rocm-modules/10/miopen/default.nix b/pkgs/development/rocm-modules/10/miopen/default.nix
index f32d35968fc5..3593517470bd 100644
--- a/pkgs/development/rocm-modules/10/miopen/default.nix
+++ b/pkgs/development/rocm-modules/10/miopen/default.nix
@@ -128,7 +128,6 @@ stdenv.mkDerivation (finalAttrs: {
 
   env = {
     CFLAGS = cFlags;
-    ROCM_PATH = clr;
     CXXFLAGS = cFlags;
     LD_LIBRARY_PATH = lib.makeLibraryPath [ rocm-runtime ];
   };
diff --git a/pkgs/development/rocm-modules/10/rocprof-compute-viewer/default.nix b/pkgs/development/rocm-modules/10/rocprof-compute-viewer/default.nix
index aae4778d27bb..a5c6c55b5182 100644
--- a/pkgs/development/rocm-modules/10/rocprof-compute-viewer/default.nix
+++ b/pkgs/development/rocm-modules/10/rocprof-compute-viewer/default.nix
@@ -50,8 +50,8 @@ stdenv.mkDerivation (finalAttrs: {
   cmakeFlags = [
     (lib.cmakeFeature "QT_VERSION_MAJOR" "6")
     (lib.cmakeBool "RCV_DISABLE_OPENGL" true)
-    (lib.cmakeFeature "ROCM_PATH" "${rocprof-trace-decoder}")
-    (lib.cmakeFeature "TRACE_DECODER_ROOT" "${rocprof-trace-decoder}")
+    (lib.cmakeFeature "ROCM_PATH" rocprof-trace-decoder.outPath)
+    (lib.cmakeFeature "TRACE_DECODER_ROOT" rocprof-trace-decoder.outPath)
   ];
 
   passthru.updateScript = nix-update-script { };
