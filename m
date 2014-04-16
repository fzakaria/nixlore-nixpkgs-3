From: "Ricardo M. Correia" <rcorreia@wizy.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] qrencode: Fix libpthread handling
Date: Wed, 16 Apr 2014 03:33:06 +0000
Message-ID: <2287.patch.b8bb82b08fc8@nixpkgs.nixlore.dev>
In-Reply-To: <2287@nixpkgs.nixlore.dev>
References: <2287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2287/commits/b8bb82b08fc82c4616b3039380f1d154e4e17b6b
X-GitHub-Login: wizeman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

bitcoin would fail compiling otherwise.

Patches taken from Ubuntu.
---
 pkgs/tools/graphics/qrencode/00_configure_fix | 16 ++++++++
 .../tools/graphics/qrencode/01_pkg_config_fix | 14 +++++++
 .../qrencode/03_libpthread_handling_fix       | 41 +++++++++++++++++++
 pkgs/tools/graphics/qrencode/default.nix      |  2 +
 4 files changed, 73 insertions(+)
 create mode 100644 pkgs/tools/graphics/qrencode/00_configure_fix
 create mode 100644 pkgs/tools/graphics/qrencode/01_pkg_config_fix
 create mode 100644 pkgs/tools/graphics/qrencode/03_libpthread_handling_fix

diff --git a/pkgs/tools/graphics/qrencode/00_configure_fix b/pkgs/tools/graphics/qrencode/00_configure_fix
new file mode 100644
index 000000000000..4fb712ce7a5b
--- /dev/null
+++ b/pkgs/tools/graphics/qrencode/00_configure_fix
@@ -0,0 +1,16 @@
+Description: Fix configure.ac to enable HAVE_LIBPTHREAD (shell) variable.
+Author: NIIBE Yutaka <gniibe@fsij.org>
+
+Index: qrencode-3.2.0/configure.ac
+===================================================================
+--- qrencode-3.2.0.orig/configure.ac	2011-10-23 20:21:17.000000000 +0000
++++ qrencode-3.2.0/configure.ac	2012-03-30 02:39:37.000000000 +0000
+@@ -41,7 +41,7 @@
+ if test x$enable_thread_safety = xyes; then
+ 	AC_CHECK_LIB([pthread], [pthread_mutex_init])
+ fi
+-AM_CONDITIONAL([HAVE_LIBPTHREAD], [test "x$HAVE_LIBPTHREAD" = "xyes" ])
++AM_CONDITIONAL([HAVE_LIBPTHREAD], [test "x$ac_cv_lib_pthread_pthread_mutex_init" = "xyes" ])
+ 
+ 
+ dnl --with-tools
diff --git a/pkgs/tools/graphics/qrencode/01_pkg_config_fix b/pkgs/tools/graphics/qrencode/01_pkg_config_fix
new file mode 100644
index 000000000000..b7acda989f39
--- /dev/null
+++ b/pkgs/tools/graphics/qrencode/01_pkg_config_fix
@@ -0,0 +1,14 @@
+Description: Fix generated libqrencode.pc include correct LIBS (-lpthread).
+Author: NIIBE Yutaka <gniibe@fsij.org>
+
+Index: qrencode-3.2.0/libqrencode.pc.in
+===================================================================
+--- qrencode-3.2.0.orig/libqrencode.pc.in	2011-10-23 20:21:17.000000000 +0000
++++ qrencode-3.2.0/libqrencode.pc.in	2012-03-30 02:54:06.130468748 +0000
+@@ -6,5 +6,5 @@
+ Name: libqrencode
+ Description: A QR Code encoding library
+ Version: @VERSION@
+-Libs: -L${libdir} -lqrencode @LIBPTHREAD@
++Libs: -L${libdir} -lqrencode @LIBS@
+ Cflags: -I${includedir}
diff --git a/pkgs/tools/graphics/qrencode/03_libpthread_handling_fix b/pkgs/tools/graphics/qrencode/03_libpthread_handling_fix
new file mode 100644
index 000000000000..3ed65bf33b7e
--- /dev/null
+++ b/pkgs/tools/graphics/qrencode/03_libpthread_handling_fix
@@ -0,0 +1,41 @@
+Description: Fix handling of libpthread
+Author: NIIBE Yutaka <gniibe@fsij.org>
+
+Index: qrencode-3.3.0/configure.ac
+===================================================================
+--- qrencode-3.3.0.orig/configure.ac	2012-04-02 02:36:10.318718543 +0000
++++ qrencode-3.3.0/configure.ac	2012-04-02 02:37:07.822718976 +0000
+@@ -42,7 +42,7 @@
+  [], [enable_thread_safety=yes])
+ 
+ if test x$enable_thread_safety = xyes; then
+-	AC_CHECK_LIB([pthread], [pthread_mutex_init])
++	AC_CHECK_LIB([pthread], [pthread_mutex_init], [AC_SUBST([LIBPTHREAD], [-lpthread])])
+ fi
+ AM_CONDITIONAL([HAVE_LIBPTHREAD], [test "x$ac_cv_lib_pthread_pthread_mutex_init" = "xyes" ])
+ 
+Index: qrencode-3.3.0/libqrencode.pc.in
+===================================================================
+--- qrencode-3.3.0.orig/libqrencode.pc.in	2012-04-02 02:36:10.318718543 +0000
++++ qrencode-3.3.0/libqrencode.pc.in	2012-04-02 02:37:07.822718976 +0000
+@@ -6,5 +6,6 @@
+ Name: libqrencode
+ Description: A QR Code encoding library
+ Version: @VERSION@
+-Libs: -L${libdir} -lqrencode @LIBS@
++Libs: -L${libdir} -lqrencode
++Libs.private: @LIBPTHREAD@
+ Cflags: -I${includedir}
+Index: qrencode-3.3.0/tests/Makefile.am
+===================================================================
+--- qrencode-3.3.0.orig/tests/Makefile.am	2012-01-23 06:18:00.000000000 +0000
++++ qrencode-3.3.0/tests/Makefile.am	2012-04-02 02:37:07.822718976 +0000
+@@ -55,7 +55,7 @@
+ prof_qrencode_LDADD = ../libqrencode.la
+ 
+ pthread_qrencode_SOURCES = pthread_qrencode.c
+-pthread_qrencode_LDADD = ../libqrencode.la
++pthread_qrencode_LDADD = ../libqrencode.la -lpthread
+ 
+ create_frame_pattern_SOURCES = create_frame_pattern.c
+ create_frame_pattern_CFLAGS = $(png_CFLAGS)
diff --git a/pkgs/tools/graphics/qrencode/default.nix b/pkgs/tools/graphics/qrencode/default.nix
index 3b83a18fd36e..503e8d47647a 100644
--- a/pkgs/tools/graphics/qrencode/default.nix
+++ b/pkgs/tools/graphics/qrencode/default.nix
@@ -11,6 +11,8 @@ stdenv.mkDerivation rec {
   buildInputs = [ libpng ];
   nativeBuildInputs = [ pkgconfig ];
 
+  patches = [ ./00_configure_fix ./01_pkg_config_fix ./03_libpthread_handling_fix ];
+
   meta = {
     homepage = http://fukuchi.org/works/qrencode/;
     description = "QR code encoder";
