From: "Anund" <anundm@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 63/67] rocmPackages_10: add back several architectures
Date: Mon, 07 Dec 2026 13:05:49 +0000
Message-ID: <598757.patch.4b6c3e5ae49f@nixpkgs.nixlore.dev>
In-Reply-To: <598757@nixpkgs.nixlore.dev>
References: <598757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598757/commits/4b6c3e5ae49feee1c2147c72bc150f1e409d250f
X-GitHub-Login: anund
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261207130549.CebrIheiZFf6FHxrEk9psnYW4ekDYCe-aZXu6Z1toio@z>

Notes:
- therock builds these targets while they are outside the official
  compatability matrix
- missed removing 1010 completely (still in the generic list) that was
  a bug

See:
https://github.com/ROCm/TheRock/blob/therock-10.0/SUPPORTED_GPUS.md
https://rocm.docs.amd.com/en/docs-10.0.0/compatibility/compatibility-matrix.html
---
 pkgs/development/rocm-modules/10/clr/default.nix     | 12 ++++++------
 .../rocm-modules/10/composable_kernel/base.nix       |  3 +++
 2 files changed, 9 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/rocm-modules/10/clr/default.nix b/pkgs/development/rocm-modules/10/clr/default.nix
index bf3f634303ce..7da3c7b98fd4 100644
--- a/pkgs/development/rocm-modules/10/clr/default.nix
+++ b/pkgs/development/rocm-modules/10/clr/default.nix
@@ -244,24 +244,24 @@ stdenv.mkDerivation (finalAttrs: {
     # All known and valid general GPU targets
     # We cannot use this for each ROCm library, as each defines their own supported targets
     # See:
-    # https://rocm.docs.amd.com/en/docs-10.0.0/compatibility/compatibility-matrix.html?fam=instinct&gpu=amd-instinct-mi355x&os=ubuntu&gfx=gfx950
-    # https://github.com/ROCm/rocm-docs/blob/docs/10.0.0/docs/data/gpus.yaml
+    # https://github.com/ROCm/TheRock/blob/therock-10.0/SUPPORTED_GPUS.md (reference list used)
+    # https://rocm.docs.amd.com/en/docs-10.0.0/compatibility/compatibility-matrix.html (official support)
     gpuTargets = lib.forEach [
       # "9-generic" # can handle all Vega variants
-      # "900" # MI25, Vega 56/64
+      "900" # MI25, Vega 56/64
       # "902" # Vega 8
       # "909" # Renoir Vega APU
       # "90c" # Renoir Vega APU
       # Past this point cards need their own kernels for perf despite gfx9-generic compat
-      #"906" # MI50/60, Radeon VII - adds dot product & mixed precision FMA ops
-      #"908" # MI100 - adds MFMA (matrix fused multiply-add) ops
+      "906" # MI50/60, Radeon VII - adds dot product & mixed precision FMA ops
+      "908" # MI100 - adds MFMA (matrix fused multiply-add) ops
       "90a" # MI210/MI250 - additional MFMA variants
       # "9-4-generic" - since only 942 is valid for 6.4 target it directly
       # 940/1 - never released publicly, maybe HPE cray specific MI3xx?
       "942" # MI300A/X, MI325X
       "950" # MI350X, MI355X
       # "10-1-generic" # fine for all RDNA1 cards
-      #"1010"
+      "1010"
       # "10-3-generic"
       "1030" # W6800, various Radeon cards
       # 1100 through 1103 = RDNA3
diff --git a/pkgs/development/rocm-modules/10/composable_kernel/base.nix b/pkgs/development/rocm-modules/10/composable_kernel/base.nix
index 4655df123496..3c7c34fb0a21 100644
--- a/pkgs/development/rocm-modules/10/composable_kernel/base.nix
+++ b/pkgs/development/rocm-modules/10/composable_kernel/base.nix
@@ -23,6 +23,9 @@
   dlKernels ? false,
   gpuTargets ? (
     clr.localGpuTargets or [
+      "gfx900"
+      "gfx906"
+      "gfx908"
       "gfx90a"
       "gfx942"
       "gfx950"
