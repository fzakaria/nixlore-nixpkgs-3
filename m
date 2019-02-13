From: "Will Dietz" <w@wdtz.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] quick patch to bump BINPRM_BUF_SIZE from 128 to 1024
Date: Wed, 13 Feb 2019 21:57:15 +0000
Message-ID: <55734.patch.194fadac5535@nixpkgs.nixlore.dev>
In-Reply-To: <55734@nixpkgs.nixlore.dev>
References: <55734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55734/commits/194fadac5535e80125526576eae0b03de3e8004f
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Doesn't fix the problem but fixes my/our machines for now.

I'm running 4.20.8 with this presently,
other kernels "should" patch okay but I haven't checked.

And I wasn't sure if hardening wanted this or not? Dunno.

https://github.com/NixOS/nixpkgs/issues/53672#issuecomment-463313587
---
 .../linux/kernel/binprm-buf-size.patch           | 16 ++++++++++++++++
 pkgs/os-specific/linux/kernel/patches.nix        |  5 +++++
 pkgs/top-level/all-packages.nix                  | 11 ++++++++++-
 3 files changed, 31 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/os-specific/linux/kernel/binprm-buf-size.patch

diff --git a/pkgs/os-specific/linux/kernel/binprm-buf-size.patch b/pkgs/os-specific/linux/kernel/binprm-buf-size.patch
new file mode 100644
index 000000000000..9397c0a6016a
--- /dev/null
+++ b/pkgs/os-specific/linux/kernel/binprm-buf-size.patch
@@ -0,0 +1,16 @@
+diff --git a/include/uapi/linux/binfmts.h b/include/uapi/linux/binfmts.h
+index 4abad03..667179b 100644
+--- a/include/uapi/linux/binfmts.h
++++ b/include/uapi/linux/binfmts.h
+@@ -16,6 +16,7 @@ struct pt_regs;
+ #define MAX_ARG_STRINGS 0x7FFFFFFF
+ 
+ /* sizeof(linux_binprm->buf) */
+-#define BINPRM_BUF_SIZE 128
++/* 1024 bytes ought to be enough for anyone */
++#define BINPRM_BUF_SIZE 1024
+ 
+ #endif /* _UAPI_LINUX_BINFMTS_H */
+-- 
+2.21.0-rc0
+
diff --git a/pkgs/os-specific/linux/kernel/patches.nix b/pkgs/os-specific/linux/kernel/patches.nix
index 4c338b37deca..090159a02f50 100644
--- a/pkgs/os-specific/linux/kernel/patches.nix
+++ b/pkgs/os-specific/linux/kernel/patches.nix
@@ -57,4 +57,9 @@ rec {
       sha256 = "1l8xq02rd7vakxg52xm9g4zng0ald866rpgm8kjlh88mwwyjkrwv";
     };
   };
+
+  binprm_buf_size = rec {
+    name = "binprm_buf_size";
+    patch = ./binprm-buf-size.patch;
+  };
 }
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index ee950c438775..3e278af51393 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -14543,6 +14543,7 @@ in
   linux_rpi = callPackage ../os-specific/linux/kernel/linux-rpi.nix {
     kernelPatches = with kernelPatches; [
       bridge_stp_helper
+      binprm_buf_size
     ];
   };
 
@@ -14556,6 +14557,7 @@ in
         # upstream! Fixes https://github.com/NixOS/nixpkgs/issues/42755
         kernelPatches.xen-netfront_fix_mismatched_rtnl_unlock
         kernelPatches.xen-netfront_update_features_after_registering_netdev
+        kernelPatches.binprm_buf_size
       ];
   };
 
@@ -14564,6 +14566,7 @@ in
       [ kernelPatches.bridge_stp_helper
         kernelPatches.cpu-cgroup-v2."4.9"
         kernelPatches.modinst_arg_list_too_long
+        kernelPatches.binprm_buf_size
       ];
   };
 
@@ -14574,6 +14577,7 @@ in
         # when adding a new linux version
         kernelPatches.cpu-cgroup-v2."4.11"
         kernelPatches.modinst_arg_list_too_long
+        kernelPatches.binprm_buf_size
       ];
   };
 
@@ -14581,6 +14585,7 @@ in
     kernelPatches =
       [ kernelPatches.bridge_stp_helper
         kernelPatches.modinst_arg_list_too_long
+        kernelPatches.binprm_buf_size
       ];
   };
 
@@ -14588,6 +14593,7 @@ in
     kernelPatches =
       [ kernelPatches.bridge_stp_helper
         kernelPatches.modinst_arg_list_too_long
+        kernelPatches.binprm_buf_size
       ];
   };
 
@@ -14595,6 +14601,7 @@ in
     kernelPatches = [
       kernelPatches.bridge_stp_helper
       kernelPatches.modinst_arg_list_too_long
+      kernelPatches.binprm_buf_size
     ];
   };
 
@@ -14602,6 +14609,7 @@ in
     kernelPatches =
       [ kernelPatches.bridge_stp_helper
         kernelPatches.modinst_arg_list_too_long
+        kernelPatches.binprm_buf_size
       ];
   };
 
@@ -14609,6 +14617,7 @@ in
     kernelPatches = [
       kernelPatches.bridge_stp_helper
       kernelPatches.modinst_arg_list_too_long
+      kernelPatches.binprm_buf_size
     ];
   };
 
@@ -14823,7 +14832,7 @@ in
       inherit stdenv;
       inherit (kernel) version;
     };
-    kernelPatches = kernel.kernelPatches ++ [ kernelPatches.tag_hardened ];
+    kernelPatches = kernel.kernelPatches ++ [ kernelPatches.tag_hardened kernelPatches.binprm_buf_size];
     modDirVersionArg = kernel.modDirVersion + "-hardened";
   });
 
