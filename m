From: "Clemens Fruhwirth" <clemens@endorphin.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Force positive stackprotector detection on x64 for Linux >=4.16.
Date: Fri, 22 Jun 2018 08:58:17 +0000
Message-ID: <42362.patch.64e1545ca51a@nixpkgs.nixlore.dev>
In-Reply-To: <42362@nixpkgs.nixlore.dev>
References: <42362@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42362/commits/64e1545ca51a1e5e2df2e7e1b4fb553d3f181d86
X-GitHub-Login: clefru
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The stackprotector is not detected correctly when during out-of-kernel
compilations, breaking ZFS under >=4.16.
---
 .../linux/kernel/force-stack-protector-x64.diff     | 13 +++++++++++++
 pkgs/os-specific/linux/kernel/patches.nix           |  5 +++++
 pkgs/os-specific/linux/zfs/default.nix              |  6 +++---
 pkgs/top-level/all-packages.nix                     |  2 ++
 4 files changed, 23 insertions(+), 3 deletions(-)
 create mode 100644 pkgs/os-specific/linux/kernel/force-stack-protector-x64.diff

diff --git a/pkgs/os-specific/linux/kernel/force-stack-protector-x64.diff b/pkgs/os-specific/linux/kernel/force-stack-protector-x64.diff
new file mode 100644
index 000000000000..857dd4a82df7
--- /dev/null
+++ b/pkgs/os-specific/linux/kernel/force-stack-protector-x64.diff
@@ -0,0 +1,13 @@
+--- linux/scripts/gcc-x86_64-has-stack-protector.sh.orig	2018-06-22 09:18:45.601691761 +0200
++++ linux/scripts/gcc-x86_64-has-stack-protector.sh	2018-06-22 09:18:53.084892998 +0200
+@@ -1,9 +1,4 @@
+ #!/bin/sh
+ # SPDX-License-Identifier: GPL-2.0
++echo y
+ 
+-echo "int foo(void) { char X[200]; return 3; }" | $* -S -x c -c -O0 -mcmodel=kernel -fno-PIE -fstack-protector - -o - 2> /dev/null | grep -q "%gs"
+-if [ "$?" -eq "0" ] ; then
+-	echo y
+-else
+-	echo n
+-fi
diff --git a/pkgs/os-specific/linux/kernel/patches.nix b/pkgs/os-specific/linux/kernel/patches.nix
index 69495e5fc439..f090869489c9 100644
--- a/pkgs/os-specific/linux/kernel/patches.nix
+++ b/pkgs/os-specific/linux/kernel/patches.nix
@@ -38,6 +38,11 @@ rec {
     patch = ./copperhead-4-16.patch;
   };
 
+  force_stack_protector_x64 = rec {
+    name = "force-stack-protector";
+    patch = ./force-stack-protector-x64.diff;
+  };
+
   # https://bugzilla.kernel.org/show_bug.cgi?id=197591#c6
   iwlwifi_mvm_support_version_7_scan_req_umac_fw_command = rec {
     name = "iwlwifi_mvm_support_version_7_scan_req_umac_fw_command";
diff --git a/pkgs/os-specific/linux/zfs/default.nix b/pkgs/os-specific/linux/zfs/default.nix
index c44d64b8fa81..e73ebfe72613 100644
--- a/pkgs/os-specific/linux/zfs/default.nix
+++ b/pkgs/os-specific/linux/zfs/default.nix
@@ -157,7 +157,7 @@ in {
   # to be adapted
   zfsStable = common {
     # comment/uncomment if breaking kernel versions are known
-    incompatibleKernelVersion = "4.16";
+    # incompatibleKernelVersion = "4.xx";
 
     # this package should point to the latest release.
     version = "0.7.9";
@@ -176,7 +176,7 @@ in {
 
   zfsUnstable = common rec {
     # comment/uncomment if breaking kernel versions are known
-    incompatibleKernelVersion = "4.16";
+    # incompatibleKernelVersion = "4.xx";
 
     # this package should point to a version / git revision compatible with the latest kernel release
     version = "2018-05-22";
@@ -199,7 +199,7 @@ in {
   # also remove boot.zfs.enableLegacyCrypto
   zfsLegacyCrypto = common {
     # comment/uncomment if breaking kernel versions are known
-    incompatibleKernelVersion = "4.16";
+    # incompatibleKernelVersion = "4.xx";
 
     # this package should point to a version / git revision compatible with the latest kernel release
     version = "2018-02-01";
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 5d63580c89c1..8a75abff4837 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -13616,6 +13616,7 @@ with pkgs;
         # kernelPatches.cpu-cgroup-v2."4.11"
         kernelPatches.modinst_arg_list_too_long
         kernelPatches.bcm2835_mmal_v4l2_camera_driver # Only needed for 4.16!
+        kernelPatches.force_stack_protector_x64
       ];
   };
 
@@ -13627,6 +13628,7 @@ with pkgs;
         # kernelPatches.cpu-cgroup-v2."4.11"
         kernelPatches.modinst_arg_list_too_long
         kernelPatches.bcm2835_mmal_v4l2_camera_driver # Only needed for 4.16!
+        kernelPatches.force_stack_protector_x64
       ];
   };
 
