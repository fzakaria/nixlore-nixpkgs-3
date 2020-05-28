From: "eadwu" <eadwu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] linux: fix kernel config options
Date: Thu, 28 May 2020 16:57:04 +0000
Message-ID: <88946.c635469920@nixpkgs.nixlore.dev>
In-Reply-To: <88946@nixpkgs.nixlore.dev>
References: <88946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88946#issuecomment-635469920
X-GitHub-Login: eadwu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The issues I have mainly just come from how `yes` overrides everything else.

What I use locally
```
diff --git a/pkgs/os-specific/linux/kernel/common-config.nix b/pkgs/os-specific/linux/kernel/common-config.nix
index d239455ad34..bd791a5696a 100644
--- a/pkgs/os-specific/linux/kernel/common-config.nix
+++ b/pkgs/os-specific/linux/kernel/common-config.nix
@@ -427,7 +427,7 @@ let

     container = {
       NAMESPACES     = yes; #  Required by 'unshare' used by 'nixos-install'
-      RT_GROUP_SCHED = no;
+      RT_GROUP_SCHED = option no;
       CGROUP_DEVICE  = yes;
       CGROUP_HUGETLB = yes;
       CGROUP_PERF    = yes;
@@ -734,8 +734,8 @@ let
       RT2800USB_RT53XX = yes;
       RT2800USB_RT55XX = yes;

-      SCHED_AUTOGROUP  = yes;
-      CFS_BANDWIDTH    = yes;
+      SCHED_AUTOGROUP  = option yes;
+      CFS_BANDWIDTH    = option yes;

       SCSI_LOGGING = yes; # SCSI logging facility
       SERIAL_8250  = yes; # 8250/16550 and compatible serial support
@@ -770,7 +770,7 @@ let
       DRM_AMDGPU_USERPTR = whenAtLeast "5.3" yes;

       PREEMPT = no;
-      PREEMPT_VOLUNTARY = yes;
+      PREEMPT_VOLUNTARY = option yes;

       X86_AMD_PLATFORM_DEVICE = yes;

diff --git a/pkgs/os-specific/linux/kernel/hardened/config.nix b/pkgs/os-specific/linux/kernel/hardened/config.nix
index 95510fe218e..5d173230403 100644
--- a/pkgs/os-specific/linux/kernel/hardened/config.nix
+++ b/pkgs/os-specific/linux/kernel/hardened/config.nix
@@ -40,11 +40,11 @@ assert (versionAtLeast version "4.9");
   # Perform additional validation of commonly targeted structures.
   DEBUG_CREDENTIALS     = yes;
   DEBUG_NOTIFIERS       = yes;
-  DEBUG_PI_LIST         = yes; # doesn't BUG()
+  DEBUG_PI_LIST         = option yes; # doesn't BUG()
   DEBUG_SG              = yes;
   SCHED_STACK_END_CHECK = yes;

-  REFCOUNT_FULL = whenAtLeast "4.13" yes;
+  REFCOUNT_FULL = whenAtLeast "4.13" (option yes);

   # Randomize page allocator when page_alloc.shuffle=1
   SHUFFLE_PAGE_ALLOCATOR = whenAtLeast "5.2" yes;
```
