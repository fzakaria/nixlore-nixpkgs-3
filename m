From: "Artemis Tosini" <me@artem.ist>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] openafs: use fetchpatch for linuxPackages.openafs_1_8
Date: Tue, 05 Mar 2019 00:50:57 +0000
Message-ID: <56859.patch.ccc58ac58ac2@nixpkgs.nixlore.dev>
In-Reply-To: <56859@nixpkgs.nixlore.dev>
References: <56859@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56859/commits/ccc58ac58ac27b2ac5580ebb4af53acb0feaf1a2
X-GitHub-Login: artemist
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/openafs/1.8/module.nix           | 32 ++++++--
 .../1.8/patches/current_kernel_time.patch     | 63 ---------------
 .../openafs/1.8/patches/do_settimeofday.patch | 60 --------------
 .../patches/ktime_get_coarse_real_ts64.patch  | 79 -------------------
 .../1.8/patches/ktime_get_real_ts64.patch     | 58 --------------
 .../openafs/1.8/patches/super_block.patch     | 40 ----------
 6 files changed, 26 insertions(+), 306 deletions(-)
 delete mode 100644 pkgs/servers/openafs/1.8/patches/current_kernel_time.patch
 delete mode 100644 pkgs/servers/openafs/1.8/patches/do_settimeofday.patch
 delete mode 100644 pkgs/servers/openafs/1.8/patches/ktime_get_coarse_real_ts64.patch
 delete mode 100644 pkgs/servers/openafs/1.8/patches/ktime_get_real_ts64.patch
 delete mode 100644 pkgs/servers/openafs/1.8/patches/super_block.patch

diff --git a/pkgs/servers/openafs/1.8/module.nix b/pkgs/servers/openafs/1.8/module.nix
index f6dd5db18ef6..56a1f7b60032 100644
--- a/pkgs/servers/openafs/1.8/module.nix
+++ b/pkgs/servers/openafs/1.8/module.nix
@@ -1,4 +1,4 @@
-{ stdenv, fetchurl, which, autoconf, automake, flex, yacc
+{ stdenv, fetchurl, fetchpatch, which, autoconf, automake, flex, yacc
 , kernel, glibc, perl, libtool_2, kerberos }:
 
 with (import ./srcs.nix { inherit fetchurl; });
@@ -12,12 +12,32 @@ in stdenv.mkDerivation rec {
   inherit version src;
 
   patches = [ # Linux 4.20
-              ./patches/do_settimeofday.patch
-              ./patches/current_kernel_time.patch
+              (fetchpatch {
+                  name = "openafs_1_8-do_settimeofday.patch";
+                  url = "http://git.openafs.org/?p=openafs.git;a=patch;h=aa80f892ec39e2984818090a6bb2047430836ee2";
+                  sha256 = "11zw676zqi9sj3vhp7n7ndxcxhp17cq9g2g41n030mcd3ap4g53h";
+              })
+              (fetchpatch {
+                  name = "openafs_1_8-current_kernel_time.patch";
+                  url = "http://git.openafs.org/?p=openafs.git;a=patch;h=3c454b39d04f4886536267c211171dae30dc0344";
+                  sha256 = "16fl9kp0l95dqm166jx3x4ijbzhf2bc9ilnipn3k1j00mfy4lnia";
+              })
               # Linux 5.0
-              ./patches/ktime_get_coarse_real_ts64.patch
-              ./patches/ktime_get_real_ts64.patch
-              ./patches/super_block.patch
+              (fetchpatch {
+                  name = "openafs_1_8-ktime_get_coarse_real_ts64.patch";
+                  url = "http://git.openafs.org/?p=openafs.git;a=patch;h=21ad6a0c826c150c4227ece50554101641ab4626";
+                  sha256 = "0cd2bzfn4gkb68qf27wpgcg9kvaky7kll22b8p2vmw5x4xkckq2y";
+              })
+              (fetchpatch {
+                  name = "openafs_1_8-ktime_get_real_ts64.patch";
+                  url = "http://git.openafs.org/?p=openafs.git;a=patch;h=b892fb127815bdf72103ae41ee70aadd87931b0c";
+                  sha256 = "1xmf2l4g5nb9rhca7zn0swynvq8f9pd0k9drsx9bpnwp662y9l8m";
+              })
+              (fetchpatch {
+                  name = "openafs_1_8-super_block.patch";
+                  url = "http://git.openafs.org/?p=openafs.git;a=patch;h=3969bbca6017eb0ce6e1c3099b135f210403f661";
+                  sha256 = "0cdd76s1h1bhxj0hl7r6mcha1jcy5vhlvc5dc8m2i83a6281yjsa";
+              })
  ];
 
   nativeBuildInputs = [ autoconf automake flex libtool_2 perl which yacc ]
diff --git a/pkgs/servers/openafs/1.8/patches/current_kernel_time.patch b/pkgs/servers/openafs/1.8/patches/current_kernel_time.patch
deleted file mode 100644
index 206add20a12e..000000000000
--- a/pkgs/servers/openafs/1.8/patches/current_kernel_time.patch
+++ /dev/null
@@ -1,63 +0,0 @@
-commit 3c454b39d04f4886536267c211171dae30dc0344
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
-    Change-Id: I4ff622ad40cc6d398267276d13493d819b877350
-    Reviewed-on: https://gerrit.openafs.org/13391
-    Tested-by: Mark Vitale <mvitale@sinenomine.net>
-    Reviewed-by: Benjamin Kaduk <kaduk@mit.edu>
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
diff --git a/pkgs/servers/openafs/1.8/patches/do_settimeofday.patch b/pkgs/servers/openafs/1.8/patches/do_settimeofday.patch
deleted file mode 100644
index affed00b6008..000000000000
--- a/pkgs/servers/openafs/1.8/patches/do_settimeofday.patch
+++ /dev/null
@@ -1,60 +0,0 @@
-commit aa80f892ec39e2984818090a6bb2047430836ee2
-Author: Mark Vitale <mvitale@sinenomine.net>
-Date:   Thu Nov 15 15:31:37 2018 -0500
-
-    Linux 4.20: do_settimeofday is gone
-    
-    With Linux commit 976516404ff3fab2a8caa8bd6f5efc1437fed0b8 'y2038:
-    remove unused time interfaces', do_settimeofday() is gone.
-    
-    However, OpenAFS only calls do_settimeofday() from afs_osi_SetTime(),
-    which has been dead code since -settime support was removed from afsd
-    with commit 1d9888be486198868983048eeffabdfef5afa94b 'Remove
-    -settime/RXAFS_GetTime client support'.
-    
-    Instead of fixing afs_osi_SetTime() to use a current Linux API, remove
-    it as dead code.
-    
-    No functional change is incurred by this commit.  However, this change
-    is required in order to build OpenAFS on Linux 4.20.
-    
-    Change-Id: I74913deb249de66b0da71539f2596c971f0fd99a
-    Reviewed-on: https://gerrit.openafs.org/13392
-    Reviewed-by: Benjamin Kaduk <kaduk@mit.edu>
-    Tested-by: Benjamin Kaduk <kaduk@mit.edu>
-
-diff --git a/src/afs/LINUX/osi_misc.c b/src/afs/LINUX/osi_misc.c
-index 077d4edfb..655076779 100644
---- a/src/afs/LINUX/osi_misc.c
-+++ b/src/afs/LINUX/osi_misc.c
-@@ -28,18 +28,6 @@
- int afs_osicred_initialized = 0;
- afs_ucred_t afs_osi_cred;
- 
--void
--afs_osi_SetTime(osi_timeval_t * tvp)
--{
--    struct timespec tv;
--    tv.tv_sec = tvp->tv_sec;
--    tv.tv_nsec = tvp->tv_usec * NSEC_PER_USEC;
--
--    AFS_STATCNT(osi_SetTime);
--
--    do_settimeofday(&tv);
--}
--
- void
- osi_linux_mask(void)
- {
-diff --git a/src/afs/LINUX/osi_prototypes.h b/src/afs/LINUX/osi_prototypes.h
-index 438b07789..130b5660e 100644
---- a/src/afs/LINUX/osi_prototypes.h
-+++ b/src/afs/LINUX/osi_prototypes.h
-@@ -44,7 +44,6 @@ extern void osi_ioctl_init(void);
- extern void osi_ioctl_clean(void);
- 
- /* osi_misc.c */
--extern void afs_osi_SetTime(osi_timeval_t * tvp);
- extern int osi_lookupname_internal(char *aname, int followlink,
- 				   struct vfsmount **mnt, struct dentry **dpp);
- extern int osi_lookupname(char *aname, uio_seg_t seg, int followlink,
diff --git a/pkgs/servers/openafs/1.8/patches/ktime_get_coarse_real_ts64.patch b/pkgs/servers/openafs/1.8/patches/ktime_get_coarse_real_ts64.patch
deleted file mode 100644
index 37929ef7663e..000000000000
--- a/pkgs/servers/openafs/1.8/patches/ktime_get_coarse_real_ts64.patch
+++ /dev/null
@@ -1,79 +0,0 @@
-commit 21ad6a0c826c150c4227ece50554101641ab4626
-Author: Cheyenne Wills <cwills@sinenomine.net>
-Date:   Fri Jan 18 17:22:44 2019 -0700
-
-    Linux_5.0: replaced current_kernel_time with ktime_get_coarse_real_ts64
-    
-    In Kernel commit fb7fcc96a86cfaef0f6dcc0665516aa68611e736 the
-    current_kernel_time/current_kernel_time64 functions where renamed
-    and the calling was standardized.
-    
-    According to the Linux Documentation/core-api/timekeeping.rst
-    ktime_get_coarse_real_ts64 is the direct replacement for
-    current_kernel_time64.  Because of year 2038 issues, there is no
-    replacement for current_kernel_time.
-    
-    Updated code that used current_kernel_time to use new name and calling
-    convention.
-    
-    Updated autoconf test that sets IATTR_TAKES_64BIT_TIME as well.
-    
-    Change-Id: I607bdcf6f023425975e5bb747e0e780b3d2a7ce5
-    Reviewed-on: https://gerrit.openafs.org/13434
-    Tested-by: BuildBot <buildbot@rampaginggeek.com>
-    Reviewed-by: Michael Meffie <mmeffie@sinenomine.net>
-    Reviewed-by: Mark Vitale <mvitale@sinenomine.net>
-    Reviewed-by: Benjamin Kaduk <kaduk@mit.edu>
-
-diff --git a/src/afs/LINUX/osi_file.c b/src/afs/LINUX/osi_file.c
-index a920b8164..213d5efb5 100644
---- a/src/afs/LINUX/osi_file.c
-+++ b/src/afs/LINUX/osi_file.c
-@@ -23,11 +23,17 @@
- #include "osi_compat.h"
- 
- #ifndef CURRENT_TIME
--# ifdef IATTR_TAKES_64BIT_TIME
--#  define CURRENT_TIME		(current_kernel_time64())
-+# if defined(HAVE_LINUX_KTIME_GET_COARSE_REAL_TS64)
-+#   define AFS_CURRENT_TIME(x) (ktime_get_coarse_real_ts64((x)))
- # else
--#  define CURRENT_TIME            (current_kernel_time())
-+#  ifdef IATTR_TAKES_64BIT_TIME
-+#    define AFS_CURRENT_TIME(x) do {*(x) = current_kernel_time64();} while (0)
-+#  else
-+#    define AFS_CURRENT_TIME(x) do {*(x) = current_kernel_time();} while (0)
-+#  endif
- # endif
-+#else
-+# define AFS_CURRENT_TIME(x) do {*(x) = CURRENT_TIME;} while(0)
- #endif
- 
- int cache_fh_type = -1;
-@@ -196,7 +202,7 @@ osi_UFSTruncate(struct osi_file *afile, afs_int32 asize)
- #endif
-     newattrs.ia_size = asize;
-     newattrs.ia_valid = ATTR_SIZE | ATTR_CTIME;
--    newattrs.ia_ctime = CURRENT_TIME;
-+    AFS_CURRENT_TIME(&newattrs.ia_ctime);
- 
-     /* avoid notify_change() since it wants to update dentry->d_parent */
- #ifdef HAVE_LINUX_SETATTR_PREPARE
-diff --git a/src/cf/linux-test4.m4 b/src/cf/linux-test4.m4
-index 50b8a0ede..cf8205675 100644
---- a/src/cf/linux-test4.m4
-+++ b/src/cf/linux-test4.m4
-@@ -189,7 +189,12 @@ AC_DEFUN([LINUX_IATTR_64BIT_TIME], [
-                        [#include <linux/fs.h>
-                         #include <linux/timekeeping.h>],
-                        [struct iattr _attrs;
--                        _attrs.ia_ctime = current_kernel_time64();],
-+                       #if defined(HAVE_LINUX_KTIME_GET_COARSE_REAL_TS64)
-+                        ktime_get_coarse_real_ts64(&_attrs.ia_ctime);
-+                       #else
-+                        _attrs.ia_ctime = current_kernel_time64();
-+                       #endif
-+                       ],
-                        [IATTR_TAKES_64BIT_TIME],
-                        [define if struct iattr->ia_ctime takes struct timespec64],
-                        [])
diff --git a/pkgs/servers/openafs/1.8/patches/ktime_get_real_ts64.patch b/pkgs/servers/openafs/1.8/patches/ktime_get_real_ts64.patch
deleted file mode 100644
index 171e0d17f8b2..000000000000
--- a/pkgs/servers/openafs/1.8/patches/ktime_get_real_ts64.patch
+++ /dev/null
@@ -1,58 +0,0 @@
-commit b892fb127815bdf72103ae41ee70aadd87931b0c
-Author: Cheyenne Wills <cwills@sinenomine.net>
-Date:   Fri Jan 18 16:53:58 2019 -0700
-
-    Linux_5.0: replace do_gettimeofday with ktime_get_real_ts64
-    
-    In Kernel commit e4b92b108c6cd6b311e4b6e85d6a87a34599a6e3 the
-    do_gettimeofday function was removed.
-    
-    According to the Linux Documentation/core-api/timekeeping.rst
-    ktime_get_real_ts64 is the direct replacement for do_gettimeofday
-    
-    Updated the macro osi_GetTime to use ktime_get_real_ts64 if it is
-    available.
-    
-    Change-Id: I7fcd49958de83a6a040e40bd310a228247c481b2
-    Reviewed-on: https://gerrit.openafs.org/13433
-    Reviewed-by: Benjamin Kaduk <kaduk@mit.edu>
-    Tested-by: BuildBot <buildbot@rampaginggeek.com>
-
-diff --git a/src/afs/LINUX/osi_machdep.h b/src/afs/LINUX/osi_machdep.h
-index a1a2f57c0..6832c3ee0 100644
---- a/src/afs/LINUX/osi_machdep.h
-+++ b/src/afs/LINUX/osi_machdep.h
-@@ -92,9 +92,15 @@ static inline time_t osi_Time(void) {
- # define osi_Time() (xtime.tv_sec)
- #endif
- 
--
--
--#ifdef AFS_LINUX_64BIT_KERNEL
-+#if defined(HAVE_LINUX_KTIME_GET_REAL_TS64)
-+# define osi_GetTime(V)                                      \
-+    do {                                                     \
-+	struct timespec64 __afs_tv;                          \
-+	ktime_get_real_ts64(&__afs_tv);                      \
-+	(V)->tv_sec = (afs_int32)__afs_tv.tv_sec;            \
-+	(V)->tv_usec = (afs_int32)__afs_tv.tv_nsec / 1000;   \
-+    } while(0)
-+#elif defined(AFS_LINUX_64BIT_KERNEL)
- # define osi_GetTime(V)                                 \
-     do {                                               \
-        struct timeval __afs_tv;                              \
-diff --git a/src/cf/linux-kernel-func.m4 b/src/cf/linux-kernel-func.m4
-index 551b7b5e1..34c5fa48e 100644
---- a/src/cf/linux-kernel-func.m4
-+++ b/src/cf/linux-kernel-func.m4
-@@ -76,6 +76,10 @@ AC_CHECK_LINUX_FUNC([ktime_get_coarse_real_ts64],
-                     [#include <linux/ktime.h>],
-                     [struct timespec64 *s;
-                     ktime_get_coarse_real_ts64(s);])
-+AC_CHECK_LINUX_FUNC([ktime_get_real_ts64],
-+                    [#include <linux/ktime.h>],
-+                    [struct timespec64 *s;
-+                    ktime_get_real_ts64(s);])
- AC_CHECK_LINUX_FUNC([locks_lock_file_wait],
-                     [#include <linux/fs.h>],
-                     [locks_lock_file_wait(NULL, NULL);])
diff --git a/pkgs/servers/openafs/1.8/patches/super_block.patch b/pkgs/servers/openafs/1.8/patches/super_block.patch
deleted file mode 100644
index a70ced29c0d3..000000000000
--- a/pkgs/servers/openafs/1.8/patches/super_block.patch
+++ /dev/null
@@ -1,40 +0,0 @@
-commit 3969bbca6017eb0ce6e1c3099b135f210403f661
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
-    Change-Id: I2b2199de566fbadd45e857b37d24ce63002c7736
-    Reviewed-on: https://gerrit.openafs.org/13432
-    Tested-by: BuildBot <buildbot@rampaginggeek.com>
-    Reviewed-by: Benjamin Kaduk <kaduk@mit.edu>
-
-diff --git a/src/afs/LINUX/osi_vfsops.c b/src/afs/LINUX/osi_vfsops.c
-index f87d137b3..8bbb5f225 100644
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
