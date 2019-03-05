From: "Artemis Tosini" <me@artem.ist>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] opeanfs: Add support for Linux 5.0 to openafs_1_8
Date: Tue, 05 Mar 2019 00:50:56 +0000
Message-ID: <56859.patch.7b1300ffbbb5@nixpkgs.nixlore.dev>
In-Reply-To: <56859@nixpkgs.nixlore.dev>
References: <56859@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56859/commits/7b1300ffbbb570823a1962ad1ec76827a3f0a885
X-GitHub-Login: artemist
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OpenAFS 1.8.2 does has not yet merged support for Linux 4.20 or 5.0
This patch cherry-picks commits from the git repository, and includes
them in the patches/ directory. This also replaces the amalgamated Linux 4.20
patches I added earlier with the original outputs from `git show`.

This has been tested to build on Linux 4.4, 4.14, 4.20, and 5.0.

This does not change the derivations of openafs_1_8, only
linuxPackages_*.openafs_1_8.
---
 pkgs/servers/openafs/1.8/bosserver.patch      |  30 ---
 pkgs/servers/openafs/1.8/cross-build.patch    | 223 ------------------
 pkgs/servers/openafs/1.8/default.nix          |   2 +-
 pkgs/servers/openafs/1.8/linux-4.20.patch     |  62 -----
 pkgs/servers/openafs/1.8/module.nix           |   9 +-
 .../openafs/1.8/patches/bosserver.patch       |  30 +++
 .../openafs/1.8/patches/cross-build.patch     | 223 ++++++++++++++++++
 .../1.8/patches/current_kernel_time.patch     |  63 +++++
 .../openafs/1.8/patches/do_settimeofday.patch |  60 +++++
 .../patches/ktime_get_coarse_real_ts64.patch  |  79 +++++++
 .../1.8/patches/ktime_get_real_ts64.patch     |  58 +++++
 .../openafs/1.8/patches/super_block.patch     |  40 ++++
 pkgs/servers/openafs/1.8/patches/tsmbac.patch |  62 +++++
 pkgs/servers/openafs/1.8/tsmbac.patch         |  62 -----
 14 files changed, 624 insertions(+), 379 deletions(-)
 delete mode 100644 pkgs/servers/openafs/1.8/bosserver.patch
 delete mode 100644 pkgs/servers/openafs/1.8/cross-build.patch
 delete mode 100644 pkgs/servers/openafs/1.8/linux-4.20.patch
 create mode 100644 pkgs/servers/openafs/1.8/patches/bosserver.patch
 create mode 100644 pkgs/servers/openafs/1.8/patches/cross-build.patch
 create mode 100644 pkgs/servers/openafs/1.8/patches/current_kernel_time.patch
 create mode 100644 pkgs/servers/openafs/1.8/patches/do_settimeofday.patch
 create mode 100644 pkgs/servers/openafs/1.8/patches/ktime_get_coarse_real_ts64.patch
 create mode 100644 pkgs/servers/openafs/1.8/patches/ktime_get_real_ts64.patch
 create mode 100644 pkgs/servers/openafs/1.8/patches/super_block.patch
 create mode 100644 pkgs/servers/openafs/1.8/patches/tsmbac.patch
 delete mode 100644 pkgs/servers/openafs/1.8/tsmbac.patch

diff --git a/pkgs/servers/openafs/1.8/bosserver.patch b/pkgs/servers/openafs/1.8/bosserver.patch
deleted file mode 100644
index 094d9871f64f..000000000000
--- a/pkgs/servers/openafs/1.8/bosserver.patch
+++ /dev/null
@@ -1,30 +0,0 @@
-diff -u openafs-1.8.0/src/bozo/bosserver.c /tmp/buffer-content-13110-gd
---- openafs-1.8.0/src/bozo/bosserver.c
-+++ #<buffer bosserver.c>
-@@ -244,24 +244,6 @@
- static int
- CreateDirs(const char *coredir)
- {
--    if ((!strncmp
--	 (AFSDIR_USR_DIRPATH, AFSDIR_CLIENT_ETC_DIRPATH,
--	  strlen(AFSDIR_USR_DIRPATH)))
--	||
--	(!strncmp
--	 (AFSDIR_USR_DIRPATH, AFSDIR_SERVER_BIN_DIRPATH,
--	  strlen(AFSDIR_USR_DIRPATH)))) {
--	if (MakeDir(AFSDIR_USR_DIRPATH))
--	    return errno;
--    }
--    if (!strncmp
--	(AFSDIR_SERVER_AFS_DIRPATH, AFSDIR_SERVER_BIN_DIRPATH,
--	 strlen(AFSDIR_SERVER_AFS_DIRPATH))) {
--	if (MakeDir(AFSDIR_SERVER_AFS_DIRPATH))
--	    return errno;
--    }
--    if (MakeDir(AFSDIR_SERVER_BIN_DIRPATH))
--	return errno;
-     if (MakeDir(AFSDIR_SERVER_ETC_DIRPATH))
- 	return errno;
-     if (MakeDir(AFSDIR_SERVER_LOCAL_DIRPATH))
-
-Diff finished.  Fri Jun 29 15:45:46 2018
diff --git a/pkgs/servers/openafs/1.8/cross-build.patch b/pkgs/servers/openafs/1.8/cross-build.patch
deleted file mode 100644
index 2b4fd58b23a4..000000000000
--- a/pkgs/servers/openafs/1.8/cross-build.patch
+++ /dev/null
@@ -1,223 +0,0 @@
-diff -Nur --unidirectional-new-file openafs-1.8.2/configure.ac openafs-1.8.2.new/configure.ac
---- openafs-1.8.2/configure.ac	2018-09-11 17:52:48.000000000 +0200
-+++ openafs-1.8.2.new/configure.ac	2018-10-16 15:56:36.512277860 +0200
-@@ -23,6 +23,7 @@
- 
- AC_PROG_CC
- AC_PROG_LIBTOOL
-+AX_PROG_CC_FOR_BUILD
- 
- AC_PATH_PROGS([PATH_CPP], [cpp], [${CC-cc} -E], [$PATH:/lib:/usr/ccs/lib])
- AC_SUBST([PATH_CPP])
-diff -Nur --unidirectional-new-file openafs-1.8.2/src/cf/ax_prog_cc_for_build.m4 openafs-1.8.2.new/src/cf/ax_prog_cc_for_build.m4
---- openafs-1.8.2/src/cf/ax_prog_cc_for_build.m4	1970-01-01 01:00:00.000000000 +0100
-+++ openafs-1.8.2.new/src/cf/ax_prog_cc_for_build.m4	2018-10-16 16:20:40.278641658 +0200
-@@ -0,0 +1,125 @@
-+# ===========================================================================
-+#   https://www.gnu.org/software/autoconf-archive/ax_prog_cc_for_build.html
-+# ===========================================================================
-+#
-+# SYNOPSIS
-+#
-+#   AX_PROG_CC_FOR_BUILD
-+#
-+# DESCRIPTION
-+#
-+#   This macro searches for a C compiler that generates native executables,
-+#   that is a C compiler that surely is not a cross-compiler. This can be
-+#   useful if you have to generate source code at compile-time like for
-+#   example GCC does.
-+#
-+#   The macro sets the CC_FOR_BUILD and CPP_FOR_BUILD macros to anything
-+#   needed to compile or link (CC_FOR_BUILD) and preprocess (CPP_FOR_BUILD).
-+#   The value of these variables can be overridden by the user by specifying
-+#   a compiler with an environment variable (like you do for standard CC).
-+#
-+#   It also sets BUILD_EXEEXT and BUILD_OBJEXT to the executable and object
-+#   file extensions for the build platform, and GCC_FOR_BUILD to `yes' if
-+#   the compiler we found is GCC. All these variables but GCC_FOR_BUILD are
-+#   substituted in the Makefile.
-+#
-+# LICENSE
-+#
-+#   Copyright (c) 2008 Paolo Bonzini <bonzini@gnu.org>
-+#
-+#   Copying and distribution of this file, with or without modification, are
-+#   permitted in any medium without royalty provided the copyright notice
-+#   and this notice are preserved. This file is offered as-is, without any
-+#   warranty.
-+
-+#serial 9
-+
-+AU_ALIAS([AC_PROG_CC_FOR_BUILD], [AX_PROG_CC_FOR_BUILD])
-+AC_DEFUN([AX_PROG_CC_FOR_BUILD], [dnl
-+AC_REQUIRE([AC_PROG_CC])dnl
-+AC_REQUIRE([AC_PROG_CPP])dnl
-+AC_REQUIRE([AC_EXEEXT])dnl
-+AC_REQUIRE([AC_CANONICAL_HOST])dnl
-+
-+dnl Use the standard macros, but make them use other variable names
-+dnl
-+pushdef([ac_cv_prog_CPP], ac_cv_build_prog_CPP)dnl
-+pushdef([ac_cv_prog_gcc], ac_cv_build_prog_gcc)dnl
-+pushdef([ac_cv_prog_cc_works], ac_cv_build_prog_cc_works)dnl
-+pushdef([ac_cv_prog_cc_cross], ac_cv_build_prog_cc_cross)dnl
-+pushdef([ac_cv_prog_cc_g], ac_cv_build_prog_cc_g)dnl
-+pushdef([ac_cv_exeext], ac_cv_build_exeext)dnl
-+pushdef([ac_cv_objext], ac_cv_build_objext)dnl
-+pushdef([ac_exeext], ac_build_exeext)dnl
-+pushdef([ac_objext], ac_build_objext)dnl
-+pushdef([CC], CC_FOR_BUILD)dnl
-+pushdef([CPP], CPP_FOR_BUILD)dnl
-+pushdef([CFLAGS], CFLAGS_FOR_BUILD)dnl
-+pushdef([CPPFLAGS], CPPFLAGS_FOR_BUILD)dnl
-+pushdef([LDFLAGS], LDFLAGS_FOR_BUILD)dnl
-+pushdef([host], build)dnl
-+pushdef([host_alias], build_alias)dnl
-+pushdef([host_cpu], build_cpu)dnl
-+pushdef([host_vendor], build_vendor)dnl
-+pushdef([host_os], build_os)dnl
-+pushdef([ac_cv_host], ac_cv_build)dnl
-+pushdef([ac_cv_host_alias], ac_cv_build_alias)dnl
-+pushdef([ac_cv_host_cpu], ac_cv_build_cpu)dnl
-+pushdef([ac_cv_host_vendor], ac_cv_build_vendor)dnl
-+pushdef([ac_cv_host_os], ac_cv_build_os)dnl
-+pushdef([ac_cpp], ac_build_cpp)dnl
-+pushdef([ac_compile], ac_build_compile)dnl
-+pushdef([ac_link], ac_build_link)dnl
-+
-+save_cross_compiling=$cross_compiling
-+save_ac_tool_prefix=$ac_tool_prefix
-+cross_compiling=no
-+ac_tool_prefix=
-+
-+AC_PROG_CC
-+AC_PROG_CPP
-+AC_EXEEXT
-+
-+ac_tool_prefix=$save_ac_tool_prefix
-+cross_compiling=$save_cross_compiling
-+
-+dnl Restore the old definitions
-+dnl
-+popdef([ac_link])dnl
-+popdef([ac_compile])dnl
-+popdef([ac_cpp])dnl
-+popdef([ac_cv_host_os])dnl
-+popdef([ac_cv_host_vendor])dnl
-+popdef([ac_cv_host_cpu])dnl
-+popdef([ac_cv_host_alias])dnl
-+popdef([ac_cv_host])dnl
-+popdef([host_os])dnl
-+popdef([host_vendor])dnl
-+popdef([host_cpu])dnl
-+popdef([host_alias])dnl
-+popdef([host])dnl
-+popdef([LDFLAGS])dnl
-+popdef([CPPFLAGS])dnl
-+popdef([CFLAGS])dnl
-+popdef([CPP])dnl
-+popdef([CC])dnl
-+popdef([ac_objext])dnl
-+popdef([ac_exeext])dnl
-+popdef([ac_cv_objext])dnl
-+popdef([ac_cv_exeext])dnl
-+popdef([ac_cv_prog_cc_g])dnl
-+popdef([ac_cv_prog_cc_cross])dnl
-+popdef([ac_cv_prog_cc_works])dnl
-+popdef([ac_cv_prog_gcc])dnl
-+popdef([ac_cv_prog_CPP])dnl
-+
-+dnl Finally, set Makefile variables
-+dnl
-+BUILD_EXEEXT=$ac_build_exeext
-+BUILD_OBJEXT=$ac_build_objext
-+AC_SUBST(BUILD_EXEEXT)dnl
-+AC_SUBST(BUILD_OBJEXT)dnl
-+AC_SUBST([CFLAGS_FOR_BUILD])dnl
-+AC_SUBST([CPPFLAGS_FOR_BUILD])dnl
-+AC_SUBST([LDFLAGS_FOR_BUILD])dnl
-+])
-diff -Nur --unidirectional-new-file openafs-1.8.2/src/comerr/Makefile.in openafs-1.8.2.new/src/comerr/Makefile.in
---- openafs-1.8.2/src/comerr/Makefile.in	2018-09-11 17:52:48.000000000 +0200
-+++ openafs-1.8.2.new/src/comerr/Makefile.in	2018-10-16 15:48:19.678898925 +0200
-@@ -38,11 +38,14 @@
- compile_et:	compile_et.o error_table.o
- 	$(Q)case $(SYS_NAME) in \
- 	*_linux* | *_umlinux* | *_darwin* ) \
--	$(LT_LDRULE_static_NOQ) compile_et.o error_table.o -L${TOP_LIBDIR} -lopr $(buildtool_roken) $(MT_LIBS);; \
-+	$(LT_LDRULE_static_NOQ) compile_et.o error_table.o -L${TOP_LIBDIR} -lopr_build $(buildtool_roken) $(MT_LIBS);; \
- 	* ) \
--	$(LT_LDRULE_static_NOQ) compile_et.o error_table.o -L${TOP_LIBDIR} -lopr -ll $(buildtool_roken) $(MT_LIBS);; \
-+	$(LT_LDRULE_static_NOQ) compile_et.o error_table.o -L${TOP_LIBDIR} -lopr_build -ll $(buildtool_roken) $(MT_LIBS);; \
- 	esac
- 
-+compile_et compile_et.o error_table.o: CC=$(CC_FOR_BUILD)
-+compile_et compile_et.o error_table.o: LD=$(CC_FOR_BUILD)
-+
- libafscom_err.a: $(LT_objs)
- 	$(LT_LDLIB_lwp) $(LT_objs)
- 
-diff -Nur --unidirectional-new-file openafs-1.8.2/src/config/Makefile.in openafs-1.8.2.new/src/config/Makefile.in
---- openafs-1.8.2/src/config/Makefile.in	2018-09-11 17:52:48.000000000 +0200
-+++ openafs-1.8.2.new/src/config/Makefile.in	2018-10-16 15:48:19.677898926 +0200
-@@ -54,6 +54,8 @@
- 
- config.o: config.c AFS_component_version_number.c
- 
-+config mkvers config.o mc.o: CC=$(CC_FOR_BUILD)
-+
- #
- # Include installation targets
- #
-diff -Nur --unidirectional-new-file openafs-1.8.2/src/opr/Makefile.in openafs-1.8.2.new/src/opr/Makefile.in
---- openafs-1.8.2/src/opr/Makefile.in	2018-09-11 17:52:48.000000000 +0200
-+++ openafs-1.8.2.new/src/opr/Makefile.in	2018-10-16 15:48:19.678898925 +0200
-@@ -21,7 +21,7 @@
- 	  $(TOP_INCDIR)/opr/time.h \
- 	  $(TOP_INCDIR)/opr/uuid.h
- 
--all: $(HEADERS) liboafs_opr.la $(TOP_LIBDIR)/libopr_pic.a $(TOP_LIBDIR)/libopr.a
-+all: $(HEADERS) liboafs_opr.la $(TOP_LIBDIR)/libopr_pic.a $(TOP_LIBDIR)/libopr.a $(TOP_LIBDIR)/libopr_build.a
- 
- liboafs_opr.la: liboafs_opr.la.sym $(LT_objs) $(LT_deps)
- 	$(LT_LDLIB_shlib) $(LT_objs) $(LT_deps) $(LT_libs)
-@@ -29,12 +29,26 @@
- libopr.a: $(LT_objs)
- 	$(LT_LDLIB_static) $(LT_objs)
- 
-+LT_objs_build = $(patsubst %.lo, %_build.lo, $(LT_objs))
-+
-+%_build.lo: %.c
-+	$(LT_CCRULE) $<
-+
-+libopr_build.a: $(LT_objs_build)
-+	$(LT_LDLIB_static) $(LT_objs_build)
-+
-+libopr_build.a $(LT_objs_build): CC=$(CC_FOR_BUILD)
-+libopr_build.a $(LT_objs_build): LD=$(CC_FOR_BUILD)
-+
- libopr_pic.la: $(LT_objs)
- 	$(LT_LDLIB_pic) $(LT_objs)
- 
- $(TOP_LIBDIR)/libopr.a: libopr.a
- 	$(INSTALL_DATA) libopr.a $@
- 
-+$(TOP_LIBDIR)/libopr_build.a: libopr_build.a
-+	$(INSTALL_DATA) libopr_build.a $@
-+
- $(TOP_LIBDIR)/libopr_pic.a: libopr_pic.la
- 	$(INSTALL_DATA) .libs/libopr_pic.a $@
- 
-diff -Nur --unidirectional-new-file openafs-1.8.2/src/rxgen/Makefile.in openafs-1.8.2.new/src/rxgen/Makefile.in
---- openafs-1.8.2/src/rxgen/Makefile.in	2018-09-11 17:52:48.000000000 +0200
-+++ openafs-1.8.2.new/src/rxgen/Makefile.in	2018-10-16 15:48:19.677898926 +0200
-@@ -25,6 +25,8 @@
- 
- CFLAGS_rpc_main.o= -DPATH_CPP="\"$(PATH_CPP)\""
- 
-+rxgen $(OBJS): CC=$(CC_FOR_BUILD)
-+
- #
- # Install targets
- #
diff --git a/pkgs/servers/openafs/1.8/default.nix b/pkgs/servers/openafs/1.8/default.nix
index c77bef6ad24e..00230a199cac 100644
--- a/pkgs/servers/openafs/1.8/default.nix
+++ b/pkgs/servers/openafs/1.8/default.nix
@@ -17,7 +17,7 @@ stdenv.mkDerivation rec {
 
   buildInputs = [ kerberos ncurses ];
 
-  patches = [ ./bosserver.patch ./cross-build.patch ] ++ stdenv.lib.optional (tsmbac != null) ./tsmbac.patch;
+  patches = [ ./patches/bosserver.patch ./patches/cross-build.patch ] ++ stdenv.lib.optional (tsmbac != null) ./patches/tsmbac.patch;
 
   outputs = [ "out" "dev" "man" "doc" "server" ];
 
diff --git a/pkgs/servers/openafs/1.8/linux-4.20.patch b/pkgs/servers/openafs/1.8/linux-4.20.patch
deleted file mode 100644
index bb896d82b693..000000000000
--- a/pkgs/servers/openafs/1.8/linux-4.20.patch
+++ /dev/null
@@ -1,62 +0,0 @@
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
---- a/src/afs/LINUX/osi_prototypes.h
-+++ b/src/afs/LINUX/osi_prototypes.h
-@@ -45,7 +45,6 @@ extern void osi_ioctl_init(void);
- extern void osi_ioctl_clean(void);
- 
- /* osi_misc.c */
--extern void afs_osi_SetTime(osi_timeval_t * tvp);
- extern int osi_lookupname_internal(char *aname, int followlink,
- 				   struct vfsmount **mnt, struct dentry **dpp);
- extern int osi_lookupname(char *aname, uio_seg_t seg, int followlink,
diff --git a/pkgs/servers/openafs/1.8/module.nix b/pkgs/servers/openafs/1.8/module.nix
index 36a73bf5878b..f6dd5db18ef6 100644
--- a/pkgs/servers/openafs/1.8/module.nix
+++ b/pkgs/servers/openafs/1.8/module.nix
@@ -11,7 +11,14 @@ in stdenv.mkDerivation rec {
   name = "openafs-${version}-${kernel.modDirVersion}";
   inherit version src;
 
-  patches = [ ./linux-4.20.patch ];
+  patches = [ # Linux 4.20
+              ./patches/do_settimeofday.patch
+              ./patches/current_kernel_time.patch
+              # Linux 5.0
+              ./patches/ktime_get_coarse_real_ts64.patch
+              ./patches/ktime_get_real_ts64.patch
+              ./patches/super_block.patch
+ ];
 
   nativeBuildInputs = [ autoconf automake flex libtool_2 perl which yacc ]
     ++ kernel.moduleBuildDependencies;
diff --git a/pkgs/servers/openafs/1.8/patches/bosserver.patch b/pkgs/servers/openafs/1.8/patches/bosserver.patch
new file mode 100644
index 000000000000..094d9871f64f
--- /dev/null
+++ b/pkgs/servers/openafs/1.8/patches/bosserver.patch
@@ -0,0 +1,30 @@
+diff -u openafs-1.8.0/src/bozo/bosserver.c /tmp/buffer-content-13110-gd
+--- openafs-1.8.0/src/bozo/bosserver.c
++++ #<buffer bosserver.c>
+@@ -244,24 +244,6 @@
+ static int
+ CreateDirs(const char *coredir)
+ {
+-    if ((!strncmp
+-	 (AFSDIR_USR_DIRPATH, AFSDIR_CLIENT_ETC_DIRPATH,
+-	  strlen(AFSDIR_USR_DIRPATH)))
+-	||
+-	(!strncmp
+-	 (AFSDIR_USR_DIRPATH, AFSDIR_SERVER_BIN_DIRPATH,
+-	  strlen(AFSDIR_USR_DIRPATH)))) {
+-	if (MakeDir(AFSDIR_USR_DIRPATH))
+-	    return errno;
+-    }
+-    if (!strncmp
+-	(AFSDIR_SERVER_AFS_DIRPATH, AFSDIR_SERVER_BIN_DIRPATH,
+-	 strlen(AFSDIR_SERVER_AFS_DIRPATH))) {
+-	if (MakeDir(AFSDIR_SERVER_AFS_DIRPATH))
+-	    return errno;
+-    }
+-    if (MakeDir(AFSDIR_SERVER_BIN_DIRPATH))
+-	return errno;
+     if (MakeDir(AFSDIR_SERVER_ETC_DIRPATH))
+ 	return errno;
+     if (MakeDir(AFSDIR_SERVER_LOCAL_DIRPATH))
+
+Diff finished.  Fri Jun 29 15:45:46 2018
diff --git a/pkgs/servers/openafs/1.8/patches/cross-build.patch b/pkgs/servers/openafs/1.8/patches/cross-build.patch
new file mode 100644
index 000000000000..2b4fd58b23a4
--- /dev/null
+++ b/pkgs/servers/openafs/1.8/patches/cross-build.patch
@@ -0,0 +1,223 @@
+diff -Nur --unidirectional-new-file openafs-1.8.2/configure.ac openafs-1.8.2.new/configure.ac
+--- openafs-1.8.2/configure.ac	2018-09-11 17:52:48.000000000 +0200
++++ openafs-1.8.2.new/configure.ac	2018-10-16 15:56:36.512277860 +0200
+@@ -23,6 +23,7 @@
+ 
+ AC_PROG_CC
+ AC_PROG_LIBTOOL
++AX_PROG_CC_FOR_BUILD
+ 
+ AC_PATH_PROGS([PATH_CPP], [cpp], [${CC-cc} -E], [$PATH:/lib:/usr/ccs/lib])
+ AC_SUBST([PATH_CPP])
+diff -Nur --unidirectional-new-file openafs-1.8.2/src/cf/ax_prog_cc_for_build.m4 openafs-1.8.2.new/src/cf/ax_prog_cc_for_build.m4
+--- openafs-1.8.2/src/cf/ax_prog_cc_for_build.m4	1970-01-01 01:00:00.000000000 +0100
++++ openafs-1.8.2.new/src/cf/ax_prog_cc_for_build.m4	2018-10-16 16:20:40.278641658 +0200
+@@ -0,0 +1,125 @@
++# ===========================================================================
++#   https://www.gnu.org/software/autoconf-archive/ax_prog_cc_for_build.html
++# ===========================================================================
++#
++# SYNOPSIS
++#
++#   AX_PROG_CC_FOR_BUILD
++#
++# DESCRIPTION
++#
++#   This macro searches for a C compiler that generates native executables,
++#   that is a C compiler that surely is not a cross-compiler. This can be
++#   useful if you have to generate source code at compile-time like for
++#   example GCC does.
++#
++#   The macro sets the CC_FOR_BUILD and CPP_FOR_BUILD macros to anything
++#   needed to compile or link (CC_FOR_BUILD) and preprocess (CPP_FOR_BUILD).
++#   The value of these variables can be overridden by the user by specifying
++#   a compiler with an environment variable (like you do for standard CC).
++#
++#   It also sets BUILD_EXEEXT and BUILD_OBJEXT to the executable and object
++#   file extensions for the build platform, and GCC_FOR_BUILD to `yes' if
++#   the compiler we found is GCC. All these variables but GCC_FOR_BUILD are
++#   substituted in the Makefile.
++#
++# LICENSE
++#
++#   Copyright (c) 2008 Paolo Bonzini <bonzini@gnu.org>
++#
++#   Copying and distribution of this file, with or without modification, are
++#   permitted in any medium without royalty provided the copyright notice
++#   and this notice are preserved. This file is offered as-is, without any
++#   warranty.
++
++#serial 9
++
++AU_ALIAS([AC_PROG_CC_FOR_BUILD], [AX_PROG_CC_FOR_BUILD])
++AC_DEFUN([AX_PROG_CC_FOR_BUILD], [dnl
++AC_REQUIRE([AC_PROG_CC])dnl
++AC_REQUIRE([AC_PROG_CPP])dnl
++AC_REQUIRE([AC_EXEEXT])dnl
++AC_REQUIRE([AC_CANONICAL_HOST])dnl
++
++dnl Use the standard macros, but make them use other variable names
++dnl
++pushdef([ac_cv_prog_CPP], ac_cv_build_prog_CPP)dnl
++pushdef([ac_cv_prog_gcc], ac_cv_build_prog_gcc)dnl
++pushdef([ac_cv_prog_cc_works], ac_cv_build_prog_cc_works)dnl
++pushdef([ac_cv_prog_cc_cross], ac_cv_build_prog_cc_cross)dnl
++pushdef([ac_cv_prog_cc_g], ac_cv_build_prog_cc_g)dnl
++pushdef([ac_cv_exeext], ac_cv_build_exeext)dnl
++pushdef([ac_cv_objext], ac_cv_build_objext)dnl
++pushdef([ac_exeext], ac_build_exeext)dnl
++pushdef([ac_objext], ac_build_objext)dnl
++pushdef([CC], CC_FOR_BUILD)dnl
++pushdef([CPP], CPP_FOR_BUILD)dnl
++pushdef([CFLAGS], CFLAGS_FOR_BUILD)dnl
++pushdef([CPPFLAGS], CPPFLAGS_FOR_BUILD)dnl
++pushdef([LDFLAGS], LDFLAGS_FOR_BUILD)dnl
++pushdef([host], build)dnl
++pushdef([host_alias], build_alias)dnl
++pushdef([host_cpu], build_cpu)dnl
++pushdef([host_vendor], build_vendor)dnl
++pushdef([host_os], build_os)dnl
++pushdef([ac_cv_host], ac_cv_build)dnl
++pushdef([ac_cv_host_alias], ac_cv_build_alias)dnl
++pushdef([ac_cv_host_cpu], ac_cv_build_cpu)dnl
++pushdef([ac_cv_host_vendor], ac_cv_build_vendor)dnl
++pushdef([ac_cv_host_os], ac_cv_build_os)dnl
++pushdef([ac_cpp], ac_build_cpp)dnl
++pushdef([ac_compile], ac_build_compile)dnl
++pushdef([ac_link], ac_build_link)dnl
++
++save_cross_compiling=$cross_compiling
++save_ac_tool_prefix=$ac_tool_prefix
++cross_compiling=no
++ac_tool_prefix=
++
++AC_PROG_CC
++AC_PROG_CPP
++AC_EXEEXT
++
++ac_tool_prefix=$save_ac_tool_prefix
++cross_compiling=$save_cross_compiling
++
++dnl Restore the old definitions
++dnl
++popdef([ac_link])dnl
++popdef([ac_compile])dnl
++popdef([ac_cpp])dnl
++popdef([ac_cv_host_os])dnl
++popdef([ac_cv_host_vendor])dnl
++popdef([ac_cv_host_cpu])dnl
++popdef([ac_cv_host_alias])dnl
++popdef([ac_cv_host])dnl
++popdef([host_os])dnl
++popdef([host_vendor])dnl
++popdef([host_cpu])dnl
++popdef([host_alias])dnl
++popdef([host])dnl
++popdef([LDFLAGS])dnl
++popdef([CPPFLAGS])dnl
++popdef([CFLAGS])dnl
++popdef([CPP])dnl
++popdef([CC])dnl
++popdef([ac_objext])dnl
++popdef([ac_exeext])dnl
++popdef([ac_cv_objext])dnl
++popdef([ac_cv_exeext])dnl
++popdef([ac_cv_prog_cc_g])dnl
++popdef([ac_cv_prog_cc_cross])dnl
++popdef([ac_cv_prog_cc_works])dnl
++popdef([ac_cv_prog_gcc])dnl
++popdef([ac_cv_prog_CPP])dnl
++
++dnl Finally, set Makefile variables
++dnl
++BUILD_EXEEXT=$ac_build_exeext
++BUILD_OBJEXT=$ac_build_objext
++AC_SUBST(BUILD_EXEEXT)dnl
++AC_SUBST(BUILD_OBJEXT)dnl
++AC_SUBST([CFLAGS_FOR_BUILD])dnl
++AC_SUBST([CPPFLAGS_FOR_BUILD])dnl
++AC_SUBST([LDFLAGS_FOR_BUILD])dnl
++])
+diff -Nur --unidirectional-new-file openafs-1.8.2/src/comerr/Makefile.in openafs-1.8.2.new/src/comerr/Makefile.in
+--- openafs-1.8.2/src/comerr/Makefile.in	2018-09-11 17:52:48.000000000 +0200
++++ openafs-1.8.2.new/src/comerr/Makefile.in	2018-10-16 15:48:19.678898925 +0200
+@@ -38,11 +38,14 @@
+ compile_et:	compile_et.o error_table.o
+ 	$(Q)case $(SYS_NAME) in \
+ 	*_linux* | *_umlinux* | *_darwin* ) \
+-	$(LT_LDRULE_static_NOQ) compile_et.o error_table.o -L${TOP_LIBDIR} -lopr $(buildtool_roken) $(MT_LIBS);; \
++	$(LT_LDRULE_static_NOQ) compile_et.o error_table.o -L${TOP_LIBDIR} -lopr_build $(buildtool_roken) $(MT_LIBS);; \
+ 	* ) \
+-	$(LT_LDRULE_static_NOQ) compile_et.o error_table.o -L${TOP_LIBDIR} -lopr -ll $(buildtool_roken) $(MT_LIBS);; \
++	$(LT_LDRULE_static_NOQ) compile_et.o error_table.o -L${TOP_LIBDIR} -lopr_build -ll $(buildtool_roken) $(MT_LIBS);; \
+ 	esac
+ 
++compile_et compile_et.o error_table.o: CC=$(CC_FOR_BUILD)
++compile_et compile_et.o error_table.o: LD=$(CC_FOR_BUILD)
++
+ libafscom_err.a: $(LT_objs)
+ 	$(LT_LDLIB_lwp) $(LT_objs)
+ 
+diff -Nur --unidirectional-new-file openafs-1.8.2/src/config/Makefile.in openafs-1.8.2.new/src/config/Makefile.in
+--- openafs-1.8.2/src/config/Makefile.in	2018-09-11 17:52:48.000000000 +0200
++++ openafs-1.8.2.new/src/config/Makefile.in	2018-10-16 15:48:19.677898926 +0200
+@@ -54,6 +54,8 @@
+ 
+ config.o: config.c AFS_component_version_number.c
+ 
++config mkvers config.o mc.o: CC=$(CC_FOR_BUILD)
++
+ #
+ # Include installation targets
+ #
+diff -Nur --unidirectional-new-file openafs-1.8.2/src/opr/Makefile.in openafs-1.8.2.new/src/opr/Makefile.in
+--- openafs-1.8.2/src/opr/Makefile.in	2018-09-11 17:52:48.000000000 +0200
++++ openafs-1.8.2.new/src/opr/Makefile.in	2018-10-16 15:48:19.678898925 +0200
+@@ -21,7 +21,7 @@
+ 	  $(TOP_INCDIR)/opr/time.h \
+ 	  $(TOP_INCDIR)/opr/uuid.h
+ 
+-all: $(HEADERS) liboafs_opr.la $(TOP_LIBDIR)/libopr_pic.a $(TOP_LIBDIR)/libopr.a
++all: $(HEADERS) liboafs_opr.la $(TOP_LIBDIR)/libopr_pic.a $(TOP_LIBDIR)/libopr.a $(TOP_LIBDIR)/libopr_build.a
+ 
+ liboafs_opr.la: liboafs_opr.la.sym $(LT_objs) $(LT_deps)
+ 	$(LT_LDLIB_shlib) $(LT_objs) $(LT_deps) $(LT_libs)
+@@ -29,12 +29,26 @@
+ libopr.a: $(LT_objs)
+ 	$(LT_LDLIB_static) $(LT_objs)
+ 
++LT_objs_build = $(patsubst %.lo, %_build.lo, $(LT_objs))
++
++%_build.lo: %.c
++	$(LT_CCRULE) $<
++
++libopr_build.a: $(LT_objs_build)
++	$(LT_LDLIB_static) $(LT_objs_build)
++
++libopr_build.a $(LT_objs_build): CC=$(CC_FOR_BUILD)
++libopr_build.a $(LT_objs_build): LD=$(CC_FOR_BUILD)
++
+ libopr_pic.la: $(LT_objs)
+ 	$(LT_LDLIB_pic) $(LT_objs)
+ 
+ $(TOP_LIBDIR)/libopr.a: libopr.a
+ 	$(INSTALL_DATA) libopr.a $@
+ 
++$(TOP_LIBDIR)/libopr_build.a: libopr_build.a
++	$(INSTALL_DATA) libopr_build.a $@
++
+ $(TOP_LIBDIR)/libopr_pic.a: libopr_pic.la
+ 	$(INSTALL_DATA) .libs/libopr_pic.a $@
+ 
+diff -Nur --unidirectional-new-file openafs-1.8.2/src/rxgen/Makefile.in openafs-1.8.2.new/src/rxgen/Makefile.in
+--- openafs-1.8.2/src/rxgen/Makefile.in	2018-09-11 17:52:48.000000000 +0200
++++ openafs-1.8.2.new/src/rxgen/Makefile.in	2018-10-16 15:48:19.677898926 +0200
+@@ -25,6 +25,8 @@
+ 
+ CFLAGS_rpc_main.o= -DPATH_CPP="\"$(PATH_CPP)\""
+ 
++rxgen $(OBJS): CC=$(CC_FOR_BUILD)
++
+ #
+ # Install targets
+ #
diff --git a/pkgs/servers/openafs/1.8/patches/current_kernel_time.patch b/pkgs/servers/openafs/1.8/patches/current_kernel_time.patch
new file mode 100644
index 000000000000..206add20a12e
--- /dev/null
+++ b/pkgs/servers/openafs/1.8/patches/current_kernel_time.patch
@@ -0,0 +1,63 @@
+commit 3c454b39d04f4886536267c211171dae30dc0344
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
+    Change-Id: I4ff622ad40cc6d398267276d13493d819b877350
+    Reviewed-on: https://gerrit.openafs.org/13391
+    Tested-by: Mark Vitale <mvitale@sinenomine.net>
+    Reviewed-by: Benjamin Kaduk <kaduk@mit.edu>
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
diff --git a/pkgs/servers/openafs/1.8/patches/do_settimeofday.patch b/pkgs/servers/openafs/1.8/patches/do_settimeofday.patch
new file mode 100644
index 000000000000..affed00b6008
--- /dev/null
+++ b/pkgs/servers/openafs/1.8/patches/do_settimeofday.patch
@@ -0,0 +1,60 @@
+commit aa80f892ec39e2984818090a6bb2047430836ee2
+Author: Mark Vitale <mvitale@sinenomine.net>
+Date:   Thu Nov 15 15:31:37 2018 -0500
+
+    Linux 4.20: do_settimeofday is gone
+    
+    With Linux commit 976516404ff3fab2a8caa8bd6f5efc1437fed0b8 'y2038:
+    remove unused time interfaces', do_settimeofday() is gone.
+    
+    However, OpenAFS only calls do_settimeofday() from afs_osi_SetTime(),
+    which has been dead code since -settime support was removed from afsd
+    with commit 1d9888be486198868983048eeffabdfef5afa94b 'Remove
+    -settime/RXAFS_GetTime client support'.
+    
+    Instead of fixing afs_osi_SetTime() to use a current Linux API, remove
+    it as dead code.
+    
+    No functional change is incurred by this commit.  However, this change
+    is required in order to build OpenAFS on Linux 4.20.
+    
+    Change-Id: I74913deb249de66b0da71539f2596c971f0fd99a
+    Reviewed-on: https://gerrit.openafs.org/13392
+    Reviewed-by: Benjamin Kaduk <kaduk@mit.edu>
+    Tested-by: Benjamin Kaduk <kaduk@mit.edu>
+
+diff --git a/src/afs/LINUX/osi_misc.c b/src/afs/LINUX/osi_misc.c
+index 077d4edfb..655076779 100644
+--- a/src/afs/LINUX/osi_misc.c
++++ b/src/afs/LINUX/osi_misc.c
+@@ -28,18 +28,6 @@
+ int afs_osicred_initialized = 0;
+ afs_ucred_t afs_osi_cred;
+ 
+-void
+-afs_osi_SetTime(osi_timeval_t * tvp)
+-{
+-    struct timespec tv;
+-    tv.tv_sec = tvp->tv_sec;
+-    tv.tv_nsec = tvp->tv_usec * NSEC_PER_USEC;
+-
+-    AFS_STATCNT(osi_SetTime);
+-
+-    do_settimeofday(&tv);
+-}
+-
+ void
+ osi_linux_mask(void)
+ {
+diff --git a/src/afs/LINUX/osi_prototypes.h b/src/afs/LINUX/osi_prototypes.h
+index 438b07789..130b5660e 100644
+--- a/src/afs/LINUX/osi_prototypes.h
++++ b/src/afs/LINUX/osi_prototypes.h
+@@ -44,7 +44,6 @@ extern void osi_ioctl_init(void);
+ extern void osi_ioctl_clean(void);
+ 
+ /* osi_misc.c */
+-extern void afs_osi_SetTime(osi_timeval_t * tvp);
+ extern int osi_lookupname_internal(char *aname, int followlink,
+ 				   struct vfsmount **mnt, struct dentry **dpp);
+ extern int osi_lookupname(char *aname, uio_seg_t seg, int followlink,
diff --git a/pkgs/servers/openafs/1.8/patches/ktime_get_coarse_real_ts64.patch b/pkgs/servers/openafs/1.8/patches/ktime_get_coarse_real_ts64.patch
new file mode 100644
index 000000000000..37929ef7663e
--- /dev/null
+++ b/pkgs/servers/openafs/1.8/patches/ktime_get_coarse_real_ts64.patch
@@ -0,0 +1,79 @@
+commit 21ad6a0c826c150c4227ece50554101641ab4626
+Author: Cheyenne Wills <cwills@sinenomine.net>
+Date:   Fri Jan 18 17:22:44 2019 -0700
+
+    Linux_5.0: replaced current_kernel_time with ktime_get_coarse_real_ts64
+    
+    In Kernel commit fb7fcc96a86cfaef0f6dcc0665516aa68611e736 the
+    current_kernel_time/current_kernel_time64 functions where renamed
+    and the calling was standardized.
+    
+    According to the Linux Documentation/core-api/timekeeping.rst
+    ktime_get_coarse_real_ts64 is the direct replacement for
+    current_kernel_time64.  Because of year 2038 issues, there is no
+    replacement for current_kernel_time.
+    
+    Updated code that used current_kernel_time to use new name and calling
+    convention.
+    
+    Updated autoconf test that sets IATTR_TAKES_64BIT_TIME as well.
+    
+    Change-Id: I607bdcf6f023425975e5bb747e0e780b3d2a7ce5
+    Reviewed-on: https://gerrit.openafs.org/13434
+    Tested-by: BuildBot <buildbot@rampaginggeek.com>
+    Reviewed-by: Michael Meffie <mmeffie@sinenomine.net>
+    Reviewed-by: Mark Vitale <mvitale@sinenomine.net>
+    Reviewed-by: Benjamin Kaduk <kaduk@mit.edu>
+
+diff --git a/src/afs/LINUX/osi_file.c b/src/afs/LINUX/osi_file.c
+index a920b8164..213d5efb5 100644
+--- a/src/afs/LINUX/osi_file.c
++++ b/src/afs/LINUX/osi_file.c
+@@ -23,11 +23,17 @@
+ #include "osi_compat.h"
+ 
+ #ifndef CURRENT_TIME
+-# ifdef IATTR_TAKES_64BIT_TIME
+-#  define CURRENT_TIME		(current_kernel_time64())
++# if defined(HAVE_LINUX_KTIME_GET_COARSE_REAL_TS64)
++#   define AFS_CURRENT_TIME(x) (ktime_get_coarse_real_ts64((x)))
+ # else
+-#  define CURRENT_TIME            (current_kernel_time())
++#  ifdef IATTR_TAKES_64BIT_TIME
++#    define AFS_CURRENT_TIME(x) do {*(x) = current_kernel_time64();} while (0)
++#  else
++#    define AFS_CURRENT_TIME(x) do {*(x) = current_kernel_time();} while (0)
++#  endif
+ # endif
++#else
++# define AFS_CURRENT_TIME(x) do {*(x) = CURRENT_TIME;} while(0)
+ #endif
+ 
+ int cache_fh_type = -1;
+@@ -196,7 +202,7 @@ osi_UFSTruncate(struct osi_file *afile, afs_int32 asize)
+ #endif
+     newattrs.ia_size = asize;
+     newattrs.ia_valid = ATTR_SIZE | ATTR_CTIME;
+-    newattrs.ia_ctime = CURRENT_TIME;
++    AFS_CURRENT_TIME(&newattrs.ia_ctime);
+ 
+     /* avoid notify_change() since it wants to update dentry->d_parent */
+ #ifdef HAVE_LINUX_SETATTR_PREPARE
+diff --git a/src/cf/linux-test4.m4 b/src/cf/linux-test4.m4
+index 50b8a0ede..cf8205675 100644
+--- a/src/cf/linux-test4.m4
++++ b/src/cf/linux-test4.m4
+@@ -189,7 +189,12 @@ AC_DEFUN([LINUX_IATTR_64BIT_TIME], [
+                        [#include <linux/fs.h>
+                         #include <linux/timekeeping.h>],
+                        [struct iattr _attrs;
+-                        _attrs.ia_ctime = current_kernel_time64();],
++                       #if defined(HAVE_LINUX_KTIME_GET_COARSE_REAL_TS64)
++                        ktime_get_coarse_real_ts64(&_attrs.ia_ctime);
++                       #else
++                        _attrs.ia_ctime = current_kernel_time64();
++                       #endif
++                       ],
+                        [IATTR_TAKES_64BIT_TIME],
+                        [define if struct iattr->ia_ctime takes struct timespec64],
+                        [])
diff --git a/pkgs/servers/openafs/1.8/patches/ktime_get_real_ts64.patch b/pkgs/servers/openafs/1.8/patches/ktime_get_real_ts64.patch
new file mode 100644
index 000000000000..171e0d17f8b2
--- /dev/null
+++ b/pkgs/servers/openafs/1.8/patches/ktime_get_real_ts64.patch
@@ -0,0 +1,58 @@
+commit b892fb127815bdf72103ae41ee70aadd87931b0c
+Author: Cheyenne Wills <cwills@sinenomine.net>
+Date:   Fri Jan 18 16:53:58 2019 -0700
+
+    Linux_5.0: replace do_gettimeofday with ktime_get_real_ts64
+    
+    In Kernel commit e4b92b108c6cd6b311e4b6e85d6a87a34599a6e3 the
+    do_gettimeofday function was removed.
+    
+    According to the Linux Documentation/core-api/timekeeping.rst
+    ktime_get_real_ts64 is the direct replacement for do_gettimeofday
+    
+    Updated the macro osi_GetTime to use ktime_get_real_ts64 if it is
+    available.
+    
+    Change-Id: I7fcd49958de83a6a040e40bd310a228247c481b2
+    Reviewed-on: https://gerrit.openafs.org/13433
+    Reviewed-by: Benjamin Kaduk <kaduk@mit.edu>
+    Tested-by: BuildBot <buildbot@rampaginggeek.com>
+
+diff --git a/src/afs/LINUX/osi_machdep.h b/src/afs/LINUX/osi_machdep.h
+index a1a2f57c0..6832c3ee0 100644
+--- a/src/afs/LINUX/osi_machdep.h
++++ b/src/afs/LINUX/osi_machdep.h
+@@ -92,9 +92,15 @@ static inline time_t osi_Time(void) {
+ # define osi_Time() (xtime.tv_sec)
+ #endif
+ 
+-
+-
+-#ifdef AFS_LINUX_64BIT_KERNEL
++#if defined(HAVE_LINUX_KTIME_GET_REAL_TS64)
++# define osi_GetTime(V)                                      \
++    do {                                                     \
++	struct timespec64 __afs_tv;                          \
++	ktime_get_real_ts64(&__afs_tv);                      \
++	(V)->tv_sec = (afs_int32)__afs_tv.tv_sec;            \
++	(V)->tv_usec = (afs_int32)__afs_tv.tv_nsec / 1000;   \
++    } while(0)
++#elif defined(AFS_LINUX_64BIT_KERNEL)
+ # define osi_GetTime(V)                                 \
+     do {                                               \
+        struct timeval __afs_tv;                              \
+diff --git a/src/cf/linux-kernel-func.m4 b/src/cf/linux-kernel-func.m4
+index 551b7b5e1..34c5fa48e 100644
+--- a/src/cf/linux-kernel-func.m4
++++ b/src/cf/linux-kernel-func.m4
+@@ -76,6 +76,10 @@ AC_CHECK_LINUX_FUNC([ktime_get_coarse_real_ts64],
+                     [#include <linux/ktime.h>],
+                     [struct timespec64 *s;
+                     ktime_get_coarse_real_ts64(s);])
++AC_CHECK_LINUX_FUNC([ktime_get_real_ts64],
++                    [#include <linux/ktime.h>],
++                    [struct timespec64 *s;
++                    ktime_get_real_ts64(s);])
+ AC_CHECK_LINUX_FUNC([locks_lock_file_wait],
+                     [#include <linux/fs.h>],
+                     [locks_lock_file_wait(NULL, NULL);])
diff --git a/pkgs/servers/openafs/1.8/patches/super_block.patch b/pkgs/servers/openafs/1.8/patches/super_block.patch
new file mode 100644
index 000000000000..a70ced29c0d3
--- /dev/null
+++ b/pkgs/servers/openafs/1.8/patches/super_block.patch
@@ -0,0 +1,40 @@
+commit 3969bbca6017eb0ce6e1c3099b135f210403f661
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
+    Change-Id: I2b2199de566fbadd45e857b37d24ce63002c7736
+    Reviewed-on: https://gerrit.openafs.org/13432
+    Tested-by: BuildBot <buildbot@rampaginggeek.com>
+    Reviewed-by: Benjamin Kaduk <kaduk@mit.edu>
+
+diff --git a/src/afs/LINUX/osi_vfsops.c b/src/afs/LINUX/osi_vfsops.c
+index f87d137b3..8bbb5f225 100644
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
diff --git a/pkgs/servers/openafs/1.8/patches/tsmbac.patch b/pkgs/servers/openafs/1.8/patches/tsmbac.patch
new file mode 100644
index 000000000000..f68c777b6f09
--- /dev/null
+++ b/pkgs/servers/openafs/1.8/patches/tsmbac.patch
@@ -0,0 +1,62 @@
+diff -ru openafs-1.8.0/src/butc/afsxbsa.c openafs-1.8.0.new/src/butc/afsxbsa.c
+--- openafs-1.8.0/src/butc/afsxbsa.c	2018-04-06 03:21:12.000000000 +0200
++++ openafs-1.8.0.new/src/butc/afsxbsa.c	2018-06-12 16:26:26.272522305 +0200
+@@ -651,7 +651,7 @@
+ #if defined(AFS_AIX_ENV)
+         dynlib = dlopen("/usr/lib/libApiDS.a(dsmapish.o)", RTLD_NOW | RTLD_LOCAL | RTLD_MEMBER);
+ #elif defined (AFS_AMD64_LINUX26_ENV)
+-	dynlib = dlopen("/usr/lib64/libApiTSM64.so", RTLD_NOW | RTLD_LOCAL);
++	dynlib = dlopen(XBSA_TSMLIB, RTLD_NOW | RTLD_LOCAL);
+ #elif defined(AFS_SUN5_ENV) || defined(AFS_LINUX26_ENV)
+         dynlib = dlopen("/usr/lib/libApiDS.so", RTLD_NOW | RTLD_LOCAL);
+ #else
+diff -ru openafs-1.8.0/src/cf/tivoli.m4 openafs-1.8.0.new/src/cf/tivoli.m4
+--- openafs-1.8.0/src/cf/tivoli.m4	2018-04-06 03:21:12.000000000 +0200
++++ openafs-1.8.0.new/src/cf/tivoli.m4	2018-06-12 16:26:26.072522485 +0200
+@@ -1,45 +1,7 @@
+ AC_DEFUN([OPENAFS_TIVOLI_TESTS],[
+ dnl check for tivoli
+ AC_MSG_CHECKING(for tivoli tsm butc support)
+-XBSA_CFLAGS=""
+-if test "$enable_tivoli_tsm" = "yes"; then
+-        XBSADIR1=/usr/tivoli/tsm/client/api/bin/xopen
+-        XBSADIR2=/opt/tivoli/tsm/client/api/bin/xopen
+-        XBSADIR3=/usr/tivoli/tsm/client/api/bin/sample
+-        XBSADIR4=/opt/tivoli/tsm/client/api/bin/sample
+-        XBSADIR5=/usr/tivoli/tsm/client/api/bin64/sample
+-        XBSADIR6=/opt/tivoli/tsm/client/api/bin64/sample
+-
+-        if test -r "$XBSADIR3/dsmapifp.h"; then
+-                XBSA_CFLAGS="-Dxbsa -DNEW_XBSA -I$XBSADIR3"
+-                XBSA_XLIBS="-ldl"
+-                AC_MSG_RESULT([yes, $XBSA_CFLAGS])
+-        elif test -r "$XBSADIR4/dsmapifp.h"; then
+-                XBSA_CFLAGS="-Dxbsa -DNEW_XBSA -I$XBSADIR4"
+-                XBSA_XLIBS="-ldl"
+-                AC_MSG_RESULT([yes, $XBSA_CFLAGS])
+-        elif test -r "$XBSADIR5/dsmapifp.h"; then
+-                XBSA_CFLAGS="-Dxbsa -DNEW_XBSA -I$XBSADIR5"
+-                XBSA_XLIBS="-ldl"
+-                AC_MSG_RESULT([yes, $XBSA_CFLAGS])
+-        elif test -r "$XBSADIR6/dsmapifp.h"; then
+-                XBSA_CFLAGS="-Dxbsa -DNEW_XBSA -I$XBSADIR6"
+-                XBSA_XLIBS="-ldl"
+-                AC_MSG_RESULT([yes, $XBSA_CFLAGS])
+-        elif test -r "$XBSADIR1/xbsa.h"; then
+-                XBSA_CFLAGS="-Dxbsa -I$XBSADIR1"
+-                XBSA_XLIBS=""
+-                AC_MSG_RESULT([yes, $XBSA_CFLAGS])
+-        elif test -r "$XBSADIR2/xbsa.h"; then
+-                XBSA_CFLAGS="-Dxbsa -I$XBSADIR2"
+-                XBSA_XLIBS=""
+-                AC_MSG_RESULT([yes, $XBSA_CFLAGS])
+-        else
+-                AC_MSG_RESULT([no, missing xbsa.h and dsmapifp.h header files])
+-        fi
+-else
+-        AC_MSG_RESULT([no])
+-fi
++AC_MSG_RESULT([yes])
+ AC_SUBST(XBSA_CFLAGS)
+ AC_SUBST(XBSA_XLIBS)
+ XLIBS="$XBSA_XLIBS $XLIBS"
diff --git a/pkgs/servers/openafs/1.8/tsmbac.patch b/pkgs/servers/openafs/1.8/tsmbac.patch
deleted file mode 100644
index f68c777b6f09..000000000000
--- a/pkgs/servers/openafs/1.8/tsmbac.patch
+++ /dev/null
@@ -1,62 +0,0 @@
-diff -ru openafs-1.8.0/src/butc/afsxbsa.c openafs-1.8.0.new/src/butc/afsxbsa.c
---- openafs-1.8.0/src/butc/afsxbsa.c	2018-04-06 03:21:12.000000000 +0200
-+++ openafs-1.8.0.new/src/butc/afsxbsa.c	2018-06-12 16:26:26.272522305 +0200
-@@ -651,7 +651,7 @@
- #if defined(AFS_AIX_ENV)
-         dynlib = dlopen("/usr/lib/libApiDS.a(dsmapish.o)", RTLD_NOW | RTLD_LOCAL | RTLD_MEMBER);
- #elif defined (AFS_AMD64_LINUX26_ENV)
--	dynlib = dlopen("/usr/lib64/libApiTSM64.so", RTLD_NOW | RTLD_LOCAL);
-+	dynlib = dlopen(XBSA_TSMLIB, RTLD_NOW | RTLD_LOCAL);
- #elif defined(AFS_SUN5_ENV) || defined(AFS_LINUX26_ENV)
-         dynlib = dlopen("/usr/lib/libApiDS.so", RTLD_NOW | RTLD_LOCAL);
- #else
-diff -ru openafs-1.8.0/src/cf/tivoli.m4 openafs-1.8.0.new/src/cf/tivoli.m4
---- openafs-1.8.0/src/cf/tivoli.m4	2018-04-06 03:21:12.000000000 +0200
-+++ openafs-1.8.0.new/src/cf/tivoli.m4	2018-06-12 16:26:26.072522485 +0200
-@@ -1,45 +1,7 @@
- AC_DEFUN([OPENAFS_TIVOLI_TESTS],[
- dnl check for tivoli
- AC_MSG_CHECKING(for tivoli tsm butc support)
--XBSA_CFLAGS=""
--if test "$enable_tivoli_tsm" = "yes"; then
--        XBSADIR1=/usr/tivoli/tsm/client/api/bin/xopen
--        XBSADIR2=/opt/tivoli/tsm/client/api/bin/xopen
--        XBSADIR3=/usr/tivoli/tsm/client/api/bin/sample
--        XBSADIR4=/opt/tivoli/tsm/client/api/bin/sample
--        XBSADIR5=/usr/tivoli/tsm/client/api/bin64/sample
--        XBSADIR6=/opt/tivoli/tsm/client/api/bin64/sample
--
--        if test -r "$XBSADIR3/dsmapifp.h"; then
--                XBSA_CFLAGS="-Dxbsa -DNEW_XBSA -I$XBSADIR3"
--                XBSA_XLIBS="-ldl"
--                AC_MSG_RESULT([yes, $XBSA_CFLAGS])
--        elif test -r "$XBSADIR4/dsmapifp.h"; then
--                XBSA_CFLAGS="-Dxbsa -DNEW_XBSA -I$XBSADIR4"
--                XBSA_XLIBS="-ldl"
--                AC_MSG_RESULT([yes, $XBSA_CFLAGS])
--        elif test -r "$XBSADIR5/dsmapifp.h"; then
--                XBSA_CFLAGS="-Dxbsa -DNEW_XBSA -I$XBSADIR5"
--                XBSA_XLIBS="-ldl"
--                AC_MSG_RESULT([yes, $XBSA_CFLAGS])
--        elif test -r "$XBSADIR6/dsmapifp.h"; then
--                XBSA_CFLAGS="-Dxbsa -DNEW_XBSA -I$XBSADIR6"
--                XBSA_XLIBS="-ldl"
--                AC_MSG_RESULT([yes, $XBSA_CFLAGS])
--        elif test -r "$XBSADIR1/xbsa.h"; then
--                XBSA_CFLAGS="-Dxbsa -I$XBSADIR1"
--                XBSA_XLIBS=""
--                AC_MSG_RESULT([yes, $XBSA_CFLAGS])
--        elif test -r "$XBSADIR2/xbsa.h"; then
--                XBSA_CFLAGS="-Dxbsa -I$XBSADIR2"
--                XBSA_XLIBS=""
--                AC_MSG_RESULT([yes, $XBSA_CFLAGS])
--        else
--                AC_MSG_RESULT([no, missing xbsa.h and dsmapifp.h header files])
--        fi
--else
--        AC_MSG_RESULT([no])
--fi
-+AC_MSG_RESULT([yes])
- AC_SUBST(XBSA_CFLAGS)
- AC_SUBST(XBSA_XLIBS)
- XLIBS="$XBSA_XLIBS $XLIBS"
