From: "Artemis Tosini" <me@artem.ist>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] openafs: use fetchpatch for linuxPackages.openafs
Date: Tue, 05 Mar 2019 03:19:43 +0000
Message-ID: <56862.patch.b13f8b8b7fef@nixpkgs.nixlore.dev>
In-Reply-To: <56862@nixpkgs.nixlore.dev>
References: <56862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56862/commits/b13f8b8b7feffdf5bd7c6d43d3dbcfd63b617493
X-GitHub-Login: artemist
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/openafs/1.6/module.nix           | 22 ++++--
 .../1.6/patches/current_kernel_time.patch     | 76 ------------------
 .../openafs/1.6/patches/do_settimeofday.patch | 78 -------------------
 .../openafs/1.6/patches/super_block.patch     | 53 -------------
 4 files changed, 17 insertions(+), 212 deletions(-)
 delete mode 100644 pkgs/servers/openafs/1.6/patches/current_kernel_time.patch
 delete mode 100644 pkgs/servers/openafs/1.6/patches/do_settimeofday.patch
 delete mode 100644 pkgs/servers/openafs/1.6/patches/super_block.patch

diff --git a/pkgs/servers/openafs/1.6/module.nix b/pkgs/servers/openafs/1.6/module.nix
index c94c326676f8..70280000f049 100644
--- a/pkgs/servers/openafs/1.6/module.nix
+++ b/pkgs/servers/openafs/1.6/module.nix
@@ -1,4 +1,4 @@
-{ stdenv, fetchurl, which, autoconf, automake, flex, bison
+{ stdenv, fetchurl, fetchpatch, which, autoconf, automake, flex, bison
 , kernel, glibc, perl }:
 
 with (import ./srcs.nix { inherit fetchurl; });
@@ -12,10 +12,22 @@ in stdenv.mkDerivation rec {
   inherit version src;
 
   patches = [ # Linux 4.20
-            ./patches/current_kernel_time.patch
-            ./patches/do_settimeofday.patch
-            # Linux 5.0
-            ./patches/super_block.patch
+            (fetchpatch {
+                  name = "openafs_1_6-current_kernel_time.patch";
+                  url = "http://git.openafs.org/?p=openafs.git;a=patch;h=b9936e944a2b4f5773d66864cbb297993b050e65";
+                  sha256 = "16fl9kp0l95dqm166jx3x4ijbzhf2bc9ilnipn3k1j00mfy4lnia";
+            })
+            (fetchpatch {
+                name = "openafs_1_6-do_settimeofday.patch";
+                url = "http://git.openafs.org/?p=openafs.git;a=patch;h=fe6fb38b3d4095351955b9872d0fd6cba64f8784";
+                sha256 = "0k6kgk1ybhm9xx2l0wbcyv7jimkr9mfs2ywvxy8hpyhcm7rbwjkp";
+            })
+          # Linux 5.0
+            (fetchpatch {
+                name = "openafs_1_6-super_block.patch";
+                url = "http://git.openafs.org/?p=openafs.git;a=patch;h=61db15f1badabd83e289efd622e274c47f0aefda";
+                sha256 = "0cdd76s1h1bhxj0hl7r6mcha1jcy5vhlvc5dc8m2i83a6281yjsa";
+            })
             ];
   nativeBuildInputs = [ autoconf automake flex perl bison which ] ++ kernel.moduleBuildDependencies;
 
diff --git a/pkgs/servers/openafs/1.6/patches/current_kernel_time.patch b/pkgs/servers/openafs/1.6/patches/current_kernel_time.patch
deleted file mode 100644
index a78355013bd2..000000000000
--- a/pkgs/servers/openafs/1.6/patches/current_kernel_time.patch
+++ /dev/null
@@ -1,76 +0,0 @@
-commit b9936e944a2b4f5773d66864cbb297993b050e65
-Author: Mark Vitale <mvitale@sinenomine.net>
-Date:   Tue Nov 13 11:20:09 2018 -0500
-
-    Linux 4.20: current_kernel_time is gone
-    
-    With Linux commit 976516404ff3fab2a8caa8bd6f5efc1437fed0b8 'y2038:
-    remove unused time interfaces' (4.20-rc1), current_kernel_time() has
-    been removed.
-    
-    Many y2038-compliant time APIs were introduced with Linux commit
-    fb7fcc96a86cfaef0f6dcc0665516aa68611e736 'timekeeping: Standardize on
-    ktime_get_*() naming' (4.18).  According to
-    Documentation/core-api/timekeeping.rst, a suitable replacement for:
-    
-      struct timespec current_kernel_time(void)
-    
-    would be:
-    
-      void ktime_get_coarse_real_ts64(struct timespec64 *ts))
-    
-    Add an autoconf test and equivalent logic to deal.
-    
-    Reviewed-on: https://gerrit.openafs.org/13391
-    Tested-by: Mark Vitale <mvitale@sinenomine.net>
-    Reviewed-by: Benjamin Kaduk <kaduk@mit.edu>
-    (cherry picked from commit 3c454b39d04f4886536267c211171dae30dc0344)
-    
-    Reviewed-on: https://gerrit.openafs.org/13405
-    Reviewed-by: Mark Vitale <mvitale@sinenomine.net>
-    Tested-by: BuildBot <buildbot@rampaginggeek.com>
-    Reviewed-by: Stephan Wiesand <stephan.wiesand@desy.de>
-    (cherry picked from commit 7fb6d488156e673e78b462faf93f2c5b2214fe59)
-    
-    Change-Id: I324fdbadd617f3c8c94e3144e2018ffbb69e4238
-    Reviewed-on: https://gerrit.openafs.org/13420
-    Tested-by: BuildBot <buildbot@rampaginggeek.com>
-    Reviewed-by: Michael Meffie <mmeffie@sinenomine.net>
-    Reviewed-by: Marcio Brito Barbosa <mbarbosa@sinenomine.net>
-    Reviewed-by: Stephan Wiesand <stephan.wiesand@desy.de>
-
-diff --git a/src/afs/LINUX/osi_machdep.h b/src/afs/LINUX/osi_machdep.h
-index ce8cabf6e..a1a2f57c0 100644
---- a/src/afs/LINUX/osi_machdep.h
-+++ b/src/afs/LINUX/osi_machdep.h
-@@ -75,7 +75,14 @@
- #if defined(HAVE_LINUX_CRED_H)
- #include "h/cred.h"
- #endif
--#if defined(HAVE_LINUX_CURRENT_KERNEL_TIME)
-+
-+#if defined(HAVE_LINUX_KTIME_GET_COARSE_REAL_TS64)
-+static inline time_t osi_Time(void) {
-+    struct timespec64 xtime;
-+    ktime_get_coarse_real_ts64(&xtime);
-+    return xtime.tv_sec;
-+}
-+#elif defined(HAVE_LINUX_CURRENT_KERNEL_TIME)
- static inline time_t osi_Time(void) {
-     struct timespec xtime;
-     xtime = current_kernel_time();
-diff --git a/src/cf/linux-kernel-func.m4 b/src/cf/linux-kernel-func.m4
-index 0b17e172e..62fd528d6 100644
---- a/src/cf/linux-kernel-func.m4
-+++ b/src/cf/linux-kernel-func.m4
-@@ -72,6 +72,10 @@ AC_CHECK_LINUX_FUNC([iter_file_splice_write],
- AC_CHECK_LINUX_FUNC([kernel_setsockopt],
-                     [#include <linux/net.h>],
-                     [kernel_setsockopt(NULL, 0, 0, NULL, 0);])
-+AC_CHECK_LINUX_FUNC([ktime_get_coarse_real_ts64],
-+                    [#include <linux/time.h>],
-+                    [struct timespec64 *s;
-+                    ktime_get_coarse_real_ts64(s);])
- AC_CHECK_LINUX_FUNC([locks_lock_file_wait],
-                     [#include <linux/fs.h>],
-                     [locks_lock_file_wait(NULL, NULL);])
diff --git a/pkgs/servers/openafs/1.6/patches/do_settimeofday.patch b/pkgs/servers/openafs/1.6/patches/do_settimeofday.patch
deleted file mode 100644
index 241c26da02c2..000000000000
--- a/pkgs/servers/openafs/1.6/patches/do_settimeofday.patch
+++ /dev/null
@@ -1,78 +0,0 @@
-commit fe6fb38b3d4095351955b9872d0fd6cba64f8784
-Author: Mark Vitale <mvitale@sinenomine.net>
-Date:   Fri Nov 30 15:13:24 2018 -0800
-
-    Linux 4.20: disable -settime support
-    
-    In Linux v4.20, do_settimeofday() has been removed in favor of
-    do_settimeofday64().
-    
-    This commit is for 1.6.x only.  On master and 1.8.x, -settime support
-    has been removed from OpenAFS, but on 1.6.x some sites may still be
-    specifying -settime even though it is deprecated and known to be broken.
-    Therefore, for 1.6.x we can't simply remove afs_osi_SetTime.  It's also
-    a waste of time to convert it to use do_settimeofday64() because the
-    -settime feature is deprecated.
-    
-    Instead, add an autoconf test to detect the absence of
-    do_settimeofday().  When do_settimeofday() is missing and -settime has
-    been specified, log a warning message whenever OpenAFS attempts to
-    adjust the system time:
-    
-       'afs attempted to set clock; use "afsd -nosettime"'
-    
-    do_settimeofday() was introduced sometime during v2.4.x and thus has
-    always been present in all Linux versions covered by OpenAFS conditional
-    AFS_LINUX26_ENV (until now).
-    
-    We don't need to do anything with the LINUX24 version of
-    afs_osi_SetTime() since do_settimeofday() will never disappear on those
-    old Linux versions.
-    
-    Change-Id: Ia147406e7e2cf42f76466c85b0392a8559bd112b
-    Reviewed-on: https://gerrit.openafs.org/13403
-    Tested-by: BuildBot <buildbot@rampaginggeek.com>
-    Reviewed-by: Cheyenne Wills <cwills@sinenomine.net>
-    Reviewed-by: Marcio Brito Barbosa <mbarbosa@sinenomine.net>
-    Reviewed-by: Stephan Wiesand <stephan.wiesand@desy.de>
-
-diff --git a/src/afs/LINUX/osi_misc.c b/src/afs/LINUX/osi_misc.c
-index 50dd625e9..5490c5dca 100644
---- a/src/afs/LINUX/osi_misc.c
-+++ b/src/afs/LINUX/osi_misc.c
-@@ -31,13 +31,20 @@ afs_ucred_t afs_osi_cred;
- void
- afs_osi_SetTime(osi_timeval_t * tvp)
- {
-+#ifdef HAVE_LINUX_DO_SETTIMEOFDAY
-     struct timespec tv;
-     tv.tv_sec = tvp->tv_sec;
-     tv.tv_nsec = tvp->tv_usec * NSEC_PER_USEC;
- 
-     AFS_STATCNT(osi_SetTime);
--
-     do_settimeofday(&tv);
-+#else
-+    /*
-+     * Don't attempt to support -settime on Linux versions that no longer
-+     * have 32-bit time APIs.
-+     */
-+    afs_warn("afs attempted to set clock; use \"afsd -nosettime\"\n");
-+#endif
- }
- 
- void
-diff --git a/src/cf/linux-kernel-func.m4 b/src/cf/linux-kernel-func.m4
-index 62fd528d6..72870bfe6 100644
---- a/src/cf/linux-kernel-func.m4
-+++ b/src/cf/linux-kernel-func.m4
-@@ -39,6 +39,9 @@ AC_CHECK_LINUX_FUNC([d_count],
- AC_CHECK_LINUX_FUNC([d_make_root],
-                     [#include <linux/fs.h>],
-                     [d_make_root(NULL);])
-+AC_CHECK_LINUX_FUNC([do_settimeofday],
-+                    [#include <linux/time.h>],
-+                    [do_settimeofday(NULL);])
- AC_CHECK_LINUX_FUNC([do_sync_read],
-                     [#include <linux/fs.h>],
-                     [do_sync_read(NULL, NULL, 0, NULL);])
diff --git a/pkgs/servers/openafs/1.6/patches/super_block.patch b/pkgs/servers/openafs/1.6/patches/super_block.patch
deleted file mode 100644
index d99f030821da..000000000000
--- a/pkgs/servers/openafs/1.6/patches/super_block.patch
+++ /dev/null
@@ -1,53 +0,0 @@
-commit 61db15f1badabd83e289efd622e274c47f0aefda
-Author: Cheyenne Wills <cwills@sinenomine.net>
-Date:   Thu Jan 17 16:00:37 2019 -0700
-
-    Linux_5.0: Use super_block flags instead of Mount flags when filling sb
-    
-    In Kernel commit e262e32d6bde0f77fb0c95d977482fc872c51996
-    the mount flags (MS_) were moved from uapi/linux/fs.h to
-    uapi/linux/mount.h. This caused a compile failure in
-    src/afs/LINUX/osi_vfsops.c
-    
-    The Linux documentation in uapi/linux/mount.h indicates that the MS_
-    (mount) flags should only be used when calling sys_mount and filesystems
-    should use the SB_ (super_block) equivalent.
-    
-    src/afs/LINUX/osi_vfsops.c utilized the mount flag MS_NOATIME while
-    filling the super_block.  Changed to use SB_NOATIME (which has the same
-    numeric value as MS_NOATIME) if available.
-    
-    Reviewed-on: https://gerrit.openafs.org/13432
-    Tested-by: BuildBot <buildbot@rampaginggeek.com>
-    Reviewed-by: Benjamin Kaduk <kaduk@mit.edu>
-    (cherry picked from commit 3969bbca6017eb0ce6e1c3099b135f210403f661)
-    
-    Reviewed-on: https://gerrit.openafs.org/13440
-    Reviewed-by: Michael Meffie <mmeffie@sinenomine.net>
-    Tested-by: BuildBot <buildbot@rampaginggeek.com>
-    Reviewed-by: Mark Vitale <mvitale@sinenomine.net>
-    Reviewed-by: Stephan Wiesand <stephan.wiesand@desy.de>
-    (cherry picked from commit 25829aaef319728e30fc45895e8945438e4dc719)
-    
-    Change-Id: I495c55e663a763d640a27403b678e41635b851d7
-    Reviewed-on: https://gerrit.openafs.org/13451
-    Tested-by: BuildBot <buildbot@rampaginggeek.com>
-    Reviewed-by: Michael Meffie <mmeffie@sinenomine.net>
-    Reviewed-by: Stephan Wiesand <stephan.wiesand@desy.de>
-
-diff --git a/src/afs/LINUX/osi_vfsops.c b/src/afs/LINUX/osi_vfsops.c
-index e14934139..7b6fb5693 100644
---- a/src/afs/LINUX/osi_vfsops.c
-+++ b/src/afs/LINUX/osi_vfsops.c
-@@ -104,7 +104,11 @@ afs_fill_super(struct super_block *sb, void *data, int silent)
-    __module_get(THIS_MODULE);
- 
-     afs_globalVFS = sb;
-+#if defined(SB_NOATIME)
-+    sb->s_flags |= SB_NOATIME;
-+#else
-     sb->s_flags |= MS_NOATIME;
-+#endif
-     sb->s_blocksize = 1024;
-     sb->s_blocksize_bits = 10;
-     sb->s_magic = AFS_VFSMAGIC;
