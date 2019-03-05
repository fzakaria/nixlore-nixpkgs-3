From: "Artemis Tosini" <me@artem.ist>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] openafs: fix OpenAFS 1.6 on Linux 4.20
Date: Tue, 05 Mar 2019 03:19:42 +0000
Message-ID: <56862.patch.e89f8cf2825e@nixpkgs.nixlore.dev>
In-Reply-To: <56862@nixpkgs.nixlore.dev>
References: <56862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56862/commits/e89f8cf2825e111a2282ad9d7e77f7f7b7a77d3d
X-GitHub-Login: artemist
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This patch cherry-picks commits from the OpenAFS git repository using
`git show` to add support for Linux 4.20 for OpenAFS 1.6.

There do not seem to be patches in the Git repository for full Linux 5.0
support, although I have added the ones which exist so far.

This patch has been tested on Linux 4.4, 4.14, 4.20, and is confirmed to
fail on Linux 5.0. It does not change the drv of the openafs package,
only linuxPackages_*.openafs.
---
 pkgs/servers/openafs/1.6/default.nix          |  2 +-
 pkgs/servers/openafs/1.6/module.nix           |  8 +-
 .../1.6/patches/current_kernel_time.patch     | 76 ++++++++++++++++++
 .../openafs/1.6/patches/do_settimeofday.patch | 78 +++++++++++++++++++
 .../openafs/1.6/patches/super_block.patch     | 53 +++++++++++++
 pkgs/servers/openafs/1.6/patches/tsmbac.patch | 62 +++++++++++++++
 pkgs/servers/openafs/1.6/tsmbac.patch         | 62 ---------------
 7 files changed, 277 insertions(+), 64 deletions(-)
 create mode 100644 pkgs/servers/openafs/1.6/patches/current_kernel_time.patch
 create mode 100644 pkgs/servers/openafs/1.6/patches/do_settimeofday.patch
 create mode 100644 pkgs/servers/openafs/1.6/patches/super_block.patch
 create mode 100644 pkgs/servers/openafs/1.6/patches/tsmbac.patch
 delete mode 100644 pkgs/servers/openafs/1.6/tsmbac.patch

diff --git a/pkgs/servers/openafs/1.6/default.nix b/pkgs/servers/openafs/1.6/default.nix
index 22f09994ebf0..1062eda78b78 100644
--- a/pkgs/servers/openafs/1.6/default.nix
+++ b/pkgs/servers/openafs/1.6/default.nix
@@ -14,7 +14,7 @@ stdenv.mkDerivation rec {
 
   buildInputs = [ ncurses ];
 
-  patches = stdenv.lib.optional (tsmbac != null) ./tsmbac.patch;
+  patches = stdenv.lib.optional (tsmbac != null) ./patches/tsmbac.patch;
 
   outputs = [ "out" "dev" "man" "doc" ];
 
diff --git a/pkgs/servers/openafs/1.6/module.nix b/pkgs/servers/openafs/1.6/module.nix
index c133161cf576..c94c326676f8 100644
--- a/pkgs/servers/openafs/1.6/module.nix
+++ b/pkgs/servers/openafs/1.6/module.nix
@@ -11,6 +11,12 @@ in stdenv.mkDerivation rec {
   name = "openafs-${version}-${kernel.modDirVersion}";
   inherit version src;
 
+  patches = [ # Linux 4.20
+            ./patches/current_kernel_time.patch
+            ./patches/do_settimeofday.patch
+            # Linux 5.0
+            ./patches/super_block.patch
+            ];
   nativeBuildInputs = [ autoconf automake flex perl bison which ] ++ kernel.moduleBuildDependencies;
 
   hardeningDisable = [ "pic" ];
@@ -51,7 +57,7 @@ in stdenv.mkDerivation rec {
     license = licenses.ipl10;
     platforms = platforms.linux;
     maintainers = [ maintainers.z77z maintainers.spacefrogg ];
-    broken = versionOlder kernel.version "3.18"
+    broken = versionOlder kernel.version "3.18" || builtins.compareVersions kernel.version "5.0" >= 0
              || stdenv.targetPlatform.isAarch64;
   };
 
diff --git a/pkgs/servers/openafs/1.6/patches/current_kernel_time.patch b/pkgs/servers/openafs/1.6/patches/current_kernel_time.patch
new file mode 100644
index 000000000000..a78355013bd2
--- /dev/null
+++ b/pkgs/servers/openafs/1.6/patches/current_kernel_time.patch
@@ -0,0 +1,76 @@
+commit b9936e944a2b4f5773d66864cbb297993b050e65
+Author: Mark Vitale <mvitale@sinenomine.net>
+Date:   Tue Nov 13 11:20:09 2018 -0500
+
+    Linux 4.20: current_kernel_time is gone
+    
+    With Linux commit 976516404ff3fab2a8caa8bd6f5efc1437fed0b8 'y2038:
+    remove unused time interfaces' (4.20-rc1), current_kernel_time() has
+    been removed.
+    
+    Many y2038-compliant time APIs were introduced with Linux commit
+    fb7fcc96a86cfaef0f6dcc0665516aa68611e736 'timekeeping: Standardize on
+    ktime_get_*() naming' (4.18).  According to
+    Documentation/core-api/timekeeping.rst, a suitable replacement for:
+    
+      struct timespec current_kernel_time(void)
+    
+    would be:
+    
+      void ktime_get_coarse_real_ts64(struct timespec64 *ts))
+    
+    Add an autoconf test and equivalent logic to deal.
+    
+    Reviewed-on: https://gerrit.openafs.org/13391
+    Tested-by: Mark Vitale <mvitale@sinenomine.net>
+    Reviewed-by: Benjamin Kaduk <kaduk@mit.edu>
+    (cherry picked from commit 3c454b39d04f4886536267c211171dae30dc0344)
+    
+    Reviewed-on: https://gerrit.openafs.org/13405
+    Reviewed-by: Mark Vitale <mvitale@sinenomine.net>
+    Tested-by: BuildBot <buildbot@rampaginggeek.com>
+    Reviewed-by: Stephan Wiesand <stephan.wiesand@desy.de>
+    (cherry picked from commit 7fb6d488156e673e78b462faf93f2c5b2214fe59)
+    
+    Change-Id: I324fdbadd617f3c8c94e3144e2018ffbb69e4238
+    Reviewed-on: https://gerrit.openafs.org/13420
+    Tested-by: BuildBot <buildbot@rampaginggeek.com>
+    Reviewed-by: Michael Meffie <mmeffie@sinenomine.net>
+    Reviewed-by: Marcio Brito Barbosa <mbarbosa@sinenomine.net>
+    Reviewed-by: Stephan Wiesand <stephan.wiesand@desy.de>
+
+diff --git a/src/afs/LINUX/osi_machdep.h b/src/afs/LINUX/osi_machdep.h
+index ce8cabf6e..a1a2f57c0 100644
+--- a/src/afs/LINUX/osi_machdep.h
++++ b/src/afs/LINUX/osi_machdep.h
+@@ -75,7 +75,14 @@
+ #if defined(HAVE_LINUX_CRED_H)
+ #include "h/cred.h"
+ #endif
+-#if defined(HAVE_LINUX_CURRENT_KERNEL_TIME)
++
++#if defined(HAVE_LINUX_KTIME_GET_COARSE_REAL_TS64)
++static inline time_t osi_Time(void) {
++    struct timespec64 xtime;
++    ktime_get_coarse_real_ts64(&xtime);
++    return xtime.tv_sec;
++}
++#elif defined(HAVE_LINUX_CURRENT_KERNEL_TIME)
+ static inline time_t osi_Time(void) {
+     struct timespec xtime;
+     xtime = current_kernel_time();
+diff --git a/src/cf/linux-kernel-func.m4 b/src/cf/linux-kernel-func.m4
+index 0b17e172e..62fd528d6 100644
+--- a/src/cf/linux-kernel-func.m4
++++ b/src/cf/linux-kernel-func.m4
+@@ -72,6 +72,10 @@ AC_CHECK_LINUX_FUNC([iter_file_splice_write],
+ AC_CHECK_LINUX_FUNC([kernel_setsockopt],
+                     [#include <linux/net.h>],
+                     [kernel_setsockopt(NULL, 0, 0, NULL, 0);])
++AC_CHECK_LINUX_FUNC([ktime_get_coarse_real_ts64],
++                    [#include <linux/time.h>],
++                    [struct timespec64 *s;
++                    ktime_get_coarse_real_ts64(s);])
+ AC_CHECK_LINUX_FUNC([locks_lock_file_wait],
+                     [#include <linux/fs.h>],
+                     [locks_lock_file_wait(NULL, NULL);])
diff --git a/pkgs/servers/openafs/1.6/patches/do_settimeofday.patch b/pkgs/servers/openafs/1.6/patches/do_settimeofday.patch
new file mode 100644
index 000000000000..241c26da02c2
--- /dev/null
+++ b/pkgs/servers/openafs/1.6/patches/do_settimeofday.patch
@@ -0,0 +1,78 @@
+commit fe6fb38b3d4095351955b9872d0fd6cba64f8784
+Author: Mark Vitale <mvitale@sinenomine.net>
+Date:   Fri Nov 30 15:13:24 2018 -0800
+
+    Linux 4.20: disable -settime support
+    
+    In Linux v4.20, do_settimeofday() has been removed in favor of
+    do_settimeofday64().
+    
+    This commit is for 1.6.x only.  On master and 1.8.x, -settime support
+    has been removed from OpenAFS, but on 1.6.x some sites may still be
+    specifying -settime even though it is deprecated and known to be broken.
+    Therefore, for 1.6.x we can't simply remove afs_osi_SetTime.  It's also
+    a waste of time to convert it to use do_settimeofday64() because the
+    -settime feature is deprecated.
+    
+    Instead, add an autoconf test to detect the absence of
+    do_settimeofday().  When do_settimeofday() is missing and -settime has
+    been specified, log a warning message whenever OpenAFS attempts to
+    adjust the system time:
+    
+       'afs attempted to set clock; use "afsd -nosettime"'
+    
+    do_settimeofday() was introduced sometime during v2.4.x and thus has
+    always been present in all Linux versions covered by OpenAFS conditional
+    AFS_LINUX26_ENV (until now).
+    
+    We don't need to do anything with the LINUX24 version of
+    afs_osi_SetTime() since do_settimeofday() will never disappear on those
+    old Linux versions.
+    
+    Change-Id: Ia147406e7e2cf42f76466c85b0392a8559bd112b
+    Reviewed-on: https://gerrit.openafs.org/13403
+    Tested-by: BuildBot <buildbot@rampaginggeek.com>
+    Reviewed-by: Cheyenne Wills <cwills@sinenomine.net>
+    Reviewed-by: Marcio Brito Barbosa <mbarbosa@sinenomine.net>
+    Reviewed-by: Stephan Wiesand <stephan.wiesand@desy.de>
+
+diff --git a/src/afs/LINUX/osi_misc.c b/src/afs/LINUX/osi_misc.c
+index 50dd625e9..5490c5dca 100644
+--- a/src/afs/LINUX/osi_misc.c
++++ b/src/afs/LINUX/osi_misc.c
+@@ -31,13 +31,20 @@ afs_ucred_t afs_osi_cred;
+ void
+ afs_osi_SetTime(osi_timeval_t * tvp)
+ {
++#ifdef HAVE_LINUX_DO_SETTIMEOFDAY
+     struct timespec tv;
+     tv.tv_sec = tvp->tv_sec;
+     tv.tv_nsec = tvp->tv_usec * NSEC_PER_USEC;
+ 
+     AFS_STATCNT(osi_SetTime);
+-
+     do_settimeofday(&tv);
++#else
++    /*
++     * Don't attempt to support -settime on Linux versions that no longer
++     * have 32-bit time APIs.
++     */
++    afs_warn("afs attempted to set clock; use \"afsd -nosettime\"\n");
++#endif
+ }
+ 
+ void
+diff --git a/src/cf/linux-kernel-func.m4 b/src/cf/linux-kernel-func.m4
+index 62fd528d6..72870bfe6 100644
+--- a/src/cf/linux-kernel-func.m4
++++ b/src/cf/linux-kernel-func.m4
+@@ -39,6 +39,9 @@ AC_CHECK_LINUX_FUNC([d_count],
+ AC_CHECK_LINUX_FUNC([d_make_root],
+                     [#include <linux/fs.h>],
+                     [d_make_root(NULL);])
++AC_CHECK_LINUX_FUNC([do_settimeofday],
++                    [#include <linux/time.h>],
++                    [do_settimeofday(NULL);])
+ AC_CHECK_LINUX_FUNC([do_sync_read],
+                     [#include <linux/fs.h>],
+                     [do_sync_read(NULL, NULL, 0, NULL);])
diff --git a/pkgs/servers/openafs/1.6/patches/super_block.patch b/pkgs/servers/openafs/1.6/patches/super_block.patch
new file mode 100644
index 000000000000..d99f030821da
--- /dev/null
+++ b/pkgs/servers/openafs/1.6/patches/super_block.patch
@@ -0,0 +1,53 @@
+commit 61db15f1badabd83e289efd622e274c47f0aefda
+Author: Cheyenne Wills <cwills@sinenomine.net>
+Date:   Thu Jan 17 16:00:37 2019 -0700
+
+    Linux_5.0: Use super_block flags instead of Mount flags when filling sb
+    
+    In Kernel commit e262e32d6bde0f77fb0c95d977482fc872c51996
+    the mount flags (MS_) were moved from uapi/linux/fs.h to
+    uapi/linux/mount.h. This caused a compile failure in
+    src/afs/LINUX/osi_vfsops.c
+    
+    The Linux documentation in uapi/linux/mount.h indicates that the MS_
+    (mount) flags should only be used when calling sys_mount and filesystems
+    should use the SB_ (super_block) equivalent.
+    
+    src/afs/LINUX/osi_vfsops.c utilized the mount flag MS_NOATIME while
+    filling the super_block.  Changed to use SB_NOATIME (which has the same
+    numeric value as MS_NOATIME) if available.
+    
+    Reviewed-on: https://gerrit.openafs.org/13432
+    Tested-by: BuildBot <buildbot@rampaginggeek.com>
+    Reviewed-by: Benjamin Kaduk <kaduk@mit.edu>
+    (cherry picked from commit 3969bbca6017eb0ce6e1c3099b135f210403f661)
+    
+    Reviewed-on: https://gerrit.openafs.org/13440
+    Reviewed-by: Michael Meffie <mmeffie@sinenomine.net>
+    Tested-by: BuildBot <buildbot@rampaginggeek.com>
+    Reviewed-by: Mark Vitale <mvitale@sinenomine.net>
+    Reviewed-by: Stephan Wiesand <stephan.wiesand@desy.de>
+    (cherry picked from commit 25829aaef319728e30fc45895e8945438e4dc719)
+    
+    Change-Id: I495c55e663a763d640a27403b678e41635b851d7
+    Reviewed-on: https://gerrit.openafs.org/13451
+    Tested-by: BuildBot <buildbot@rampaginggeek.com>
+    Reviewed-by: Michael Meffie <mmeffie@sinenomine.net>
+    Reviewed-by: Stephan Wiesand <stephan.wiesand@desy.de>
+
+diff --git a/src/afs/LINUX/osi_vfsops.c b/src/afs/LINUX/osi_vfsops.c
+index e14934139..7b6fb5693 100644
+--- a/src/afs/LINUX/osi_vfsops.c
++++ b/src/afs/LINUX/osi_vfsops.c
+@@ -104,7 +104,11 @@ afs_fill_super(struct super_block *sb, void *data, int silent)
+    __module_get(THIS_MODULE);
+ 
+     afs_globalVFS = sb;
++#if defined(SB_NOATIME)
++    sb->s_flags |= SB_NOATIME;
++#else
+     sb->s_flags |= MS_NOATIME;
++#endif
+     sb->s_blocksize = 1024;
+     sb->s_blocksize_bits = 10;
+     sb->s_magic = AFS_VFSMAGIC;
diff --git a/pkgs/servers/openafs/1.6/patches/tsmbac.patch b/pkgs/servers/openafs/1.6/patches/tsmbac.patch
new file mode 100644
index 000000000000..412765fe8a5b
--- /dev/null
+++ b/pkgs/servers/openafs/1.6/patches/tsmbac.patch
@@ -0,0 +1,62 @@
+diff -ru3 openafs-1.6.18.1/acinclude.m4 openafs-1.6.18.1.new/acinclude.m4
+--- openafs-1.6.18.1/acinclude.m4	2016-06-21 17:13:39.000000000 +0200
++++ openafs-1.6.18.1.new/acinclude.m4	2016-11-02 18:44:30.423039662 +0100
+@@ -1373,45 +1373,7 @@
+ 
+ dnl check for tivoli
+ AC_MSG_CHECKING(for tivoli tsm butc support)
+-XBSA_CFLAGS=""
+-if test "$enable_tivoli_tsm" = "yes"; then
+-	XBSADIR1=/usr/tivoli/tsm/client/api/bin/xopen
+-	XBSADIR2=/opt/tivoli/tsm/client/api/bin/xopen
+-	XBSADIR3=/usr/tivoli/tsm/client/api/bin/sample
+-	XBSADIR4=/opt/tivoli/tsm/client/api/bin/sample
+-	XBSADIR5=/usr/tivoli/tsm/client/api/bin64/sample
+-	XBSADIR6=/opt/tivoli/tsm/client/api/bin64/sample
+-
+-	if test -r "$XBSADIR3/dsmapifp.h"; then
+-		XBSA_CFLAGS="-Dxbsa -DNEW_XBSA -I$XBSADIR3"
+-		XBSA_XLIBS="-ldl"
+-		AC_MSG_RESULT([yes, $XBSA_CFLAGS])
+-	elif test -r "$XBSADIR4/dsmapifp.h"; then
+-		XBSA_CFLAGS="-Dxbsa -DNEW_XBSA -I$XBSADIR4"
+-		XBSA_XLIBS="-ldl"
+-		AC_MSG_RESULT([yes, $XBSA_CFLAGS])
+-	elif test -r "$XBSADIR5/dsmapifp.h"; then
+-		XBSA_CFLAGS="-Dxbsa -DNEW_XBSA -I$XBSADIR5"
+-		XBSA_XLIBS="-ldl"
+-		AC_MSG_RESULT([yes, $XBSA_CFLAGS])
+-	elif test -r "$XBSADIR6/dsmapifp.h"; then
+-		XBSA_CFLAGS="-Dxbsa -DNEW_XBSA -I$XBSADIR6"
+-		XBSA_XLIBS="-ldl"
+-		AC_MSG_RESULT([yes, $XBSA_CFLAGS])
+-	elif test -r "$XBSADIR1/xbsa.h"; then
+-		XBSA_CFLAGS="-Dxbsa -I$XBSADIR1"
+-		XBSA_XLIBS=""
+-		AC_MSG_RESULT([yes, $XBSA_CFLAGS])
+-	elif test -r "$XBSADIR2/xbsa.h"; then
+-		XBSA_CFLAGS="-Dxbsa -I$XBSADIR2"
+-		XBSA_XLIBS=""
+-		AC_MSG_RESULT([yes, $XBSA_CFLAGS])
+-	else
+-		AC_MSG_RESULT([no, missing xbsa.h and dsmapifp.h header files])
+-	fi
+-else
+-	AC_MSG_RESULT([no])
+-fi
++AC_MSG_RESULT([yes])
+ AC_SUBST(XBSA_CFLAGS)
+ AC_SUBST(XBSA_XLIBS) 
+ 
+diff -ru3 openafs-1.6.18.1/src/butc/afsxbsa.c openafs-1.6.18.1.new/src/butc/afsxbsa.c
+--- openafs-1.6.18.1/src/butc/afsxbsa.c	2016-06-21 17:13:39.000000000 +0200
++++ openafs-1.6.18.1.new/src/butc/afsxbsa.c	2016-11-02 18:45:10.734662987 +0100
+@@ -651,7 +651,7 @@
+ #if defined(AFS_AIX_ENV)
+         dynlib = dlopen("/usr/lib/libApiDS.a(dsmapish.o)", RTLD_NOW | RTLD_LOCAL | RTLD_MEMBER);
+ #elif defined (AFS_AMD64_LINUX26_ENV)
+-	dynlib = dlopen("/usr/lib64/libApiTSM64.so", RTLD_NOW | RTLD_LOCAL);
++	dynlib = dlopen(XBSA_TSMLIB, RTLD_NOW | RTLD_LOCAL);
+ #elif defined(AFS_SUN5_ENV) || defined(AFS_LINUX26_ENV)
+         dynlib = dlopen("/usr/lib/libApiDS.so", RTLD_NOW | RTLD_LOCAL);
+ #else
diff --git a/pkgs/servers/openafs/1.6/tsmbac.patch b/pkgs/servers/openafs/1.6/tsmbac.patch
deleted file mode 100644
index 412765fe8a5b..000000000000
--- a/pkgs/servers/openafs/1.6/tsmbac.patch
+++ /dev/null
@@ -1,62 +0,0 @@
-diff -ru3 openafs-1.6.18.1/acinclude.m4 openafs-1.6.18.1.new/acinclude.m4
---- openafs-1.6.18.1/acinclude.m4	2016-06-21 17:13:39.000000000 +0200
-+++ openafs-1.6.18.1.new/acinclude.m4	2016-11-02 18:44:30.423039662 +0100
-@@ -1373,45 +1373,7 @@
- 
- dnl check for tivoli
- AC_MSG_CHECKING(for tivoli tsm butc support)
--XBSA_CFLAGS=""
--if test "$enable_tivoli_tsm" = "yes"; then
--	XBSADIR1=/usr/tivoli/tsm/client/api/bin/xopen
--	XBSADIR2=/opt/tivoli/tsm/client/api/bin/xopen
--	XBSADIR3=/usr/tivoli/tsm/client/api/bin/sample
--	XBSADIR4=/opt/tivoli/tsm/client/api/bin/sample
--	XBSADIR5=/usr/tivoli/tsm/client/api/bin64/sample
--	XBSADIR6=/opt/tivoli/tsm/client/api/bin64/sample
--
--	if test -r "$XBSADIR3/dsmapifp.h"; then
--		XBSA_CFLAGS="-Dxbsa -DNEW_XBSA -I$XBSADIR3"
--		XBSA_XLIBS="-ldl"
--		AC_MSG_RESULT([yes, $XBSA_CFLAGS])
--	elif test -r "$XBSADIR4/dsmapifp.h"; then
--		XBSA_CFLAGS="-Dxbsa -DNEW_XBSA -I$XBSADIR4"
--		XBSA_XLIBS="-ldl"
--		AC_MSG_RESULT([yes, $XBSA_CFLAGS])
--	elif test -r "$XBSADIR5/dsmapifp.h"; then
--		XBSA_CFLAGS="-Dxbsa -DNEW_XBSA -I$XBSADIR5"
--		XBSA_XLIBS="-ldl"
--		AC_MSG_RESULT([yes, $XBSA_CFLAGS])
--	elif test -r "$XBSADIR6/dsmapifp.h"; then
--		XBSA_CFLAGS="-Dxbsa -DNEW_XBSA -I$XBSADIR6"
--		XBSA_XLIBS="-ldl"
--		AC_MSG_RESULT([yes, $XBSA_CFLAGS])
--	elif test -r "$XBSADIR1/xbsa.h"; then
--		XBSA_CFLAGS="-Dxbsa -I$XBSADIR1"
--		XBSA_XLIBS=""
--		AC_MSG_RESULT([yes, $XBSA_CFLAGS])
--	elif test -r "$XBSADIR2/xbsa.h"; then
--		XBSA_CFLAGS="-Dxbsa -I$XBSADIR2"
--		XBSA_XLIBS=""
--		AC_MSG_RESULT([yes, $XBSA_CFLAGS])
--	else
--		AC_MSG_RESULT([no, missing xbsa.h and dsmapifp.h header files])
--	fi
--else
--	AC_MSG_RESULT([no])
--fi
-+AC_MSG_RESULT([yes])
- AC_SUBST(XBSA_CFLAGS)
- AC_SUBST(XBSA_XLIBS) 
- 
-diff -ru3 openafs-1.6.18.1/src/butc/afsxbsa.c openafs-1.6.18.1.new/src/butc/afsxbsa.c
---- openafs-1.6.18.1/src/butc/afsxbsa.c	2016-06-21 17:13:39.000000000 +0200
-+++ openafs-1.6.18.1.new/src/butc/afsxbsa.c	2016-11-02 18:45:10.734662987 +0100
-@@ -651,7 +651,7 @@
- #if defined(AFS_AIX_ENV)
-         dynlib = dlopen("/usr/lib/libApiDS.a(dsmapish.o)", RTLD_NOW | RTLD_LOCAL | RTLD_MEMBER);
- #elif defined (AFS_AMD64_LINUX26_ENV)
--	dynlib = dlopen("/usr/lib64/libApiTSM64.so", RTLD_NOW | RTLD_LOCAL);
-+	dynlib = dlopen(XBSA_TSMLIB, RTLD_NOW | RTLD_LOCAL);
- #elif defined(AFS_SUN5_ENV) || defined(AFS_LINUX26_ENV)
-         dynlib = dlopen("/usr/lib/libApiDS.so", RTLD_NOW | RTLD_LOCAL);
- #else
