From: =?utf-8?q?J=C3=B6rg_Thalheim?= <joerg@thalheim.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nvidia_x11_legacy340: remove
Date: Thu, 29 Nov 2018 10:46:18 +0000
Message-ID: <51220.patch.59a8c6661b4b@nixpkgs.nixlore.dev>
In-Reply-To: <51220@nixpkgs.nixlore.dev>
References: <51220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51220/commits/59a8c6661b4b7aff79f9789d45aa55ef3a0741b5
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Broken on all kernels: https://github.com/NixOS/nixpkgs/pull/49470#issuecomment-442785553
---
 nixos/modules/hardware/video/nvidia.nix       |  2 --
 pkgs/os-specific/linux/nvidia-x11/default.nix | 11 -----------
 pkgs/top-level/all-packages.nix               |  1 -
 3 files changed, 14 deletions(-)

diff --git a/nixos/modules/hardware/video/nvidia.nix b/nixos/modules/hardware/video/nvidia.nix
index 21e12395498c..40e60f2ccc1c 100644
--- a/nixos/modules/hardware/video/nvidia.nix
+++ b/nixos/modules/hardware/video/nvidia.nix
@@ -18,8 +18,6 @@ let
         kernelPackages.nvidia_x11_beta
     else if elem "nvidiaLegacy304" drivers then
       kernelPackages.nvidia_x11_legacy304
-    else if elem "nvidiaLegacy340" drivers then
-      kernelPackages.nvidia_x11_legacy340
     else null;
 
   nvidia_x11 = nvidiaForKernel config.boot.kernelPackages;
diff --git a/pkgs/os-specific/linux/nvidia-x11/default.nix b/pkgs/os-specific/linux/nvidia-x11/default.nix
index 49f1500f2068..b63440bb1966 100644
--- a/pkgs/os-specific/linux/nvidia-x11/default.nix
+++ b/pkgs/os-specific/linux/nvidia-x11/default.nix
@@ -39,17 +39,6 @@ rec {
   # No active beta right now
   beta = stable;
 
-  legacy_340 = generic {
-    version = "340.107";
-    sha256_32bit = "0mh83affz6bim26ws7kkwwcfj2s6vkdy4d45hifsbshr82qd52wd";
-    sha256_64bit = "0pv9yv3x0kg9hfkmc50xb54ahxkbnyy2vyy4hj2h0s6m9sb5kqz3";
-    settingsSha256 = "1rgaa24acdyqa1rqrx56293vxpskr792njqqpigqmps04llsx703";
-    persistencedSha256 = "0nwv6kh4gxgy80x1zs6gcg5hy3amg25xhsfa2v4mwqa36sblxz6l";
-    useGLVND = false;
-
-    patches = maybePatch_drm_legacy ++ [ ./vm_operations_struct-fault.patch ];
-  };
-
   legacy_304 = generic {
     version = "304.137";
     sha256_32bit = "1y34c2gvmmacxk2c72d4hsysszncgfndc4s1nzldy2q9qagkg66a";
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index b188f985e464..9e6c31bcf617 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -14498,7 +14498,6 @@ with pkgs;
     nvidiaPackages = callPackage ../os-specific/linux/nvidia-x11 { };
 
     nvidia_x11_legacy304 = nvidiaPackages.legacy_304;
-    nvidia_x11_legacy340 = nvidiaPackages.legacy_340;
     nvidia_x11_beta      = nvidiaPackages.beta;
     nvidia_x11           = nvidiaPackages.stable;
 
