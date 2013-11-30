From: "Roelof Wobben" <rwobben@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] broken patch
Date: Sat, 30 Nov 2013 19:44:34 +0000
Message-ID: <1309.patch.a3b500fa86b9@nixpkgs.nixlore.dev>
In-Reply-To: <1309@nixpkgs.nixlore.dev>
References: <1309@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1309/commits/a3b500fa86b97c7caa9837b340b37e244cc19327
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/desktops/cinnamon/cjs.nix                |  38 ++++
 pkgs/desktops/cinnamon/cjs/default.nix        |  39 ----
 .../cjs/fix_configure_ac_gobject.patch        | 186 ------------------
 .../cinnamon/fix_configure_ac_gobject.patch   |  24 +++
 pkgs/top-level/all-packages.nix               |   5 +-
 5 files changed, 66 insertions(+), 226 deletions(-)
 create mode 100644 pkgs/desktops/cinnamon/cjs.nix
 delete mode 100644 pkgs/desktops/cinnamon/cjs/default.nix
 delete mode 100644 pkgs/desktops/cinnamon/cjs/fix_configure_ac_gobject.patch
 create mode 100644 pkgs/desktops/cinnamon/fix_configure_ac_gobject.patch

diff --git a/pkgs/desktops/cinnamon/cjs.nix b/pkgs/desktops/cinnamon/cjs.nix
new file mode 100644
index 000000000000..2e5f261b2860
--- /dev/null
+++ b/pkgs/desktops/cinnamon/cjs.nix
@@ -0,0 +1,38 @@
+{ stdenv, fetchurl, pkgconfig, autoreconfHook, python
+, dbus_glib, cairo, spidermonkey_185 }:
+
+stdenv.mkDerivation rec {
+  name = "cjs";
+  version="2.0.0";
+
+  src = fetchurl {
+    url = "http://github.com/linuxmint/cjs/archive/${version}.tar.gz";
+    sha256 = "16iazd5h2z27v9jxs4a8imwls5c1c690wk7i05r5ds3c3r4nrsig";
+  };
+
+  buildInputs = [
+    pkgconfig autoreconfHook python
+    dbus_glib cairo spidermonkey_185
+  ];
+
+  patches = [ ./fix_configure_ac_gobject.patch]; 
+  
+  preBuild = "patchShebangs ./scripts";
+
+  meta = {
+    homepage = "http://cinnamon.linuxmint.com";
+    description = "JavaScript bindings for Cinnamon" ;
+
+    longDescription = ''
+       This module contains JavaScript bindings based on gobject-introspection.
+
+       Because JavaScript is pretty free-form, consistent coding style and unit tests
+       are critical to give it some structure and keep it readable.
+       We propose that all GNOME usage of JavaScript conform to the style guide
+       in doc/Style_Guide.txt to help keep things sane.
+    '';
+
+    platforms = stdenv.lib.platforms.linux;
+    maintainers = [ stdenv.lib.maintainers.roelof ];
+  };
+}
\ No newline at end of file
diff --git a/pkgs/desktops/cinnamon/cjs/default.nix b/pkgs/desktops/cinnamon/cjs/default.nix
deleted file mode 100644
index 381fd26b0360..000000000000
--- a/pkgs/desktops/cinnamon/cjs/default.nix
+++ /dev/null
@@ -1,39 +0,0 @@
-{ stdenv, autoreconfHook, fetchurl, pkgconfig, gobjectIntrospection, glib }:
-
-stdenv.mkDerivation rec {
-  name = "cjs";
-  version="2.0.0";
-
-  src = fetchurl {
-    url = "http://github.com/linuxmint/cjs/archive/${version}.tar.gz";
-    sha256 = "16iazd5h2z27v9jxs4a8imwls5c1c690wk7i05r5ds3c3r4nrsig";
-  };
-
-  buildInputs = [ autoreconfHook pkgconfig gobjectIntrospection glib];
-  
-  patches = [./fix_configure_ac_gobject.patch]; 
-  
-  configureFlags = [
-    "--disable-static"
-  ];
-
-  meta = {
-    homepage = "http://cinnamon.linuxmint.com";
-    description = " This module contains JavaScript bindings based on gobject-introspection." ;
-   
-    longDescription = ''
-       This module contains JavaScript bindings based on gobject-introspection.
-
-       Because JavaScript is pretty free-form, consistent coding style and unit tests
-       are critical to give it some structure and keep it readable.
-       We propose that all GNOME usage of JavaScript conform to the style guide
-       in doc/Style_Guide.txt to help keep things sane.      
-
-    '';
-
-    platforms = stdenv.lib.platforms.linux;
-    maintainers = [ stdenv.lib.maintainers.roelof ];
-  };
-}
-
-
diff --git a/pkgs/desktops/cinnamon/cjs/fix_configure_ac_gobject.patch b/pkgs/desktops/cinnamon/cjs/fix_configure_ac_gobject.patch
deleted file mode 100644
index a72c74d651dd..000000000000
--- a/pkgs/desktops/cinnamon/cjs/fix_configure_ac_gobject.patch
+++ /dev/null
@@ -1,186 +0,0 @@
-From 88fcac23027d35b2dc4b7dd337d1028c55f68ecc Mon Sep 17 00:00:00 2001
-From: Roelof Wobben <rwobben@hotmail.com>
-Date: Fri, 29 Nov 2013 19:01:24 +0100
-Subject: [PATCH 1/3] fix
-
----
- Makefile.am         |  2 +-
- configure.ac        |  1 +
- m4/introspection.m4 | 89 +++++++++++++++++++++++++++++++++++++++++++++++++++++
- 3 files changed, 91 insertions(+), 1 deletion(-)
- create mode 100644 m4/introspection.m4
-
-diff --git a/Makefile.am b/Makefile.am
-index 8957ede..0d82657 100644
---- a/Makefile.am
-+++ b/Makefile.am
-@@ -16,7 +16,7 @@ cjstest_files_with_tests =
- TEST_PROGS =
- check_PROGRAMS = $(TEST_PROGS)
- INTROSPECTION_GIRS =
--ACLOCAL_AMFLAGS = ${ACLOCAL_FLAGS}
-+ACLOCAL_AMFLAGS = ${ACLOCAL_FLAGS} -Im4
- 
- gjsjsdir = @gjsjsdir@
- gjsoverridedir = $(gjsjsdir)/overrides
-diff --git a/configure.ac b/configure.ac
-index a1433c8..fa208c1 100644
---- a/configure.ac
-+++ b/configure.ac
-@@ -11,6 +11,7 @@ AC_INIT([cjs], pkg_version, [http://bugzilla.gnome.org/enter_bug.cgi?product=cjs
- AM_INIT_AUTOMAKE([dist-bzip2 no-dist-gzip])
- AC_CONFIG_SRCDIR([cjs/console.c])
- AC_CONFIG_HEADER([config.h])
-+AC_CONFIG_MACRO_DIR([m4])
- 
- GETTEXT_PACKAGE=cjs
- AC_SUBST([GETTEXT_PACKAGE])
-diff --git a/m4/introspection.m4 b/m4/introspection.m4
-new file mode 100644
-index 0000000..35ab79e
---- /dev/null
-+++ b/m4/introspection.m4
-@@ -0,0 +1,89 @@
-+dnl -*- mode: autoconf -*-
-+dnl Copyright 2009 Johan Dahlin
-+dnl
-+dnl This file is free software; the author(s) gives unlimited
-+dnl permission to copy and/or distribute it, with or without
-+dnl modifications, as long as this notice is preserved.
-+dnl
-+
-+# serial 1
-+
-+m4_define([_GOBJECT_INTROSPECTION_CHECK_INTERNAL],
-+[
-+    AC_BEFORE([AC_PROG_LIBTOOL],[$0])dnl setup libtool first
-+    AC_BEFORE([AM_PROG_LIBTOOL],[$0])dnl setup libtool first
-+    AC_BEFORE([LT_INIT],[$0])dnl setup libtool first
-+
-+    dnl enable/disable introspection
-+    m4_if([$2], [require],
-+    [dnl
-+        enable_introspection=yes
-+    ],[dnl
-+        AC_ARG_ENABLE(introspection,
-+                  AS_HELP_STRING([--enable-introspection[=@<:@no/auto/yes@:>@]],
-+                                 [Enable introspection for this build]),,
-+                                 [enable_introspection=auto])
-+    ])dnl
-+
-+    AC_MSG_CHECKING([for gobject-introspection])
-+
-+    dnl presence/version checking
-+    AS_CASE([$enable_introspection],
-+    [no], [dnl
-+        found_introspection="no (disabled, use --enable-introspection to enable)"
-+    ],dnl
-+    [yes],[dnl
-+        PKG_CHECK_EXISTS([gobject-introspection-1.0],,
-+                         AC_MSG_ERROR([gobject-introspection-1.0 is not installed]))
-+        PKG_CHECK_EXISTS([gobject-introspection-1.0 >= $1],
-+                         found_introspection=yes,
-+                         AC_MSG_ERROR([You need to have gobject-introspection >= $1 installed to build AC_PACKAGE_NAME]))
-+    ],dnl
-+    [auto],[dnl
-+        PKG_CHECK_EXISTS([gobject-introspection-1.0 >= $1], found_introspection=yes, found_introspection=no)
-+    ],dnl
-+    [dnl
-+        AC_MSG_ERROR([invalid argument passed to --enable-introspection, should be one of @<:@no/auto/yes@:>@])
-+    ])dnl
-+
-+    AC_MSG_RESULT([$found_introspection])
-+
-+    INTROSPECTION_SCANNER=
-+    INTROSPECTION_COMPILER=
-+    INTROSPECTION_GENERATE=
-+    INTROSPECTION_GIRDIR=
-+    INTROSPECTION_TYPELIBDIR=
-+    if test "x$found_introspection" = "xyes"; then
-+       INTROSPECTION_SCANNER=`$PKG_CONFIG --variable=g_ir_scanner gobject-introspection-1.0`
-+       INTROSPECTION_COMPILER=`$PKG_CONFIG --variable=g_ir_compiler gobject-introspection-1.0`
-+       INTROSPECTION_GENERATE=`$PKG_CONFIG --variable=g_ir_generate gobject-introspection-1.0`
-+       INTROSPECTION_GIRDIR=`$PKG_CONFIG --variable=girdir gobject-introspection-1.0`
-+       INTROSPECTION_TYPELIBDIR="$($PKG_CONFIG --variable=typelibdir gobject-introspection-1.0)"
-+    fi
-+    AC_SUBST(INTROSPECTION_SCANNER)
-+    AC_SUBST(INTROSPECTION_COMPILER)
-+    AC_SUBST(INTROSPECTION_GENERATE)
-+    AC_SUBST(INTROSPECTION_GIRDIR)
-+    AC_SUBST(INTROSPECTION_TYPELIBDIR)
-+
-+    AM_CONDITIONAL(HAVE_INTROSPECTION, test "x$found_introspection" = "xyes")
-+])
-+
-+
-+dnl Usage:
-+dnl   GOBJECT_INTROSPECTION_CHECK([minimum-g-i-version])
-+
-+AC_DEFUN([GOBJECT_INTROSPECTION_CHECK],
-+[
-+  _GOBJECT_INTROSPECTION_CHECK_INTERNAL([$1])
-+])
-+
-+dnl Usage:
-+dnl   GOBJECT_INTROSPECTION_REQUIRE([minimum-g-i-version])
-+
-+
-+AC_DEFUN([GOBJECT_INTROSPECTION_REQUIRE],
-+[
-+  _GOBJECT_INTROSPECTION_CHECK_INTERNAL([$1], [require])
-+])
-+
--- 
-1.8.4.3
-
-
-From e6bbed9baa1eb95abe8fd2655a266295cdf70914 Mon Sep 17 00:00:00 2001
-From: Roelof Wobben <rwobben@hotmail.com>
-Date: Fri, 29 Nov 2013 19:06:21 +0100
-Subject: [PATCH 2/3] test2
-
----
- configure.ac | 2 --
- 1 file changed, 2 deletions(-)
-
-diff --git a/configure.ac b/configure.ac
-index fa208c1..efd6a29 100644
---- a/configure.ac
-+++ b/configure.ac
-@@ -119,8 +119,6 @@ else
- fi
- CFLAGS="$save_CFLAGS"
- 
--GOBJECT_INTROSPECTION_REQUIRE([1.32.0])
--
- common_packages="gmodule-2.0 gthread-2.0 gio-2.0 >= glib_required_version mozjs185"
- gjs_packages="gobject-introspection-1.0 libffi $common_packages"
- gjs_cairo_gobject_packages="cairo-gobject $common_packages"
--- 
-1.8.4.3
-
-
-From 4286d5d73b5c66af48de062c637e37d5580d2be4 Mon Sep 17 00:00:00 2001
-From: Roelof Wobben <rwobben@hotmail.com>
-Date: Fri, 29 Nov 2013 19:31:55 +0100
-Subject: [PATCH 3/3] test3
-
----
- configure.ac | 1 -
- 1 file changed, 1 deletion(-)
-
-diff --git a/configure.ac b/configure.ac
-index efd6a29..4f415ae 100644
---- a/configure.ac
-+++ b/configure.ac
-@@ -128,7 +128,6 @@ gjs_gdbus_packages="gobject-2.0 >= glib_required_version gio-2.0"
- # gjs-tests links against everything
- gjstests_packages="$gjstests_packages $gjs_packages"
- 
--PKG_CHECK_MODULES([GOBJECT], [gobject-2.0 >= glib_required_version])
- PKG_CHECK_MODULES([GJS], [$gjs_packages])
- # Prefer cairo-gobject if we have it
- PKG_CHECK_MODULES([GJS_CAIRO], [$gjs_cairo_gobject_packages], have_cairo_gobject=yes, have_cairo_gobject=no)
--- 
-1.8.4.3
-
diff --git a/pkgs/desktops/cinnamon/fix_configure_ac_gobject.patch b/pkgs/desktops/cinnamon/fix_configure_ac_gobject.patch
new file mode 100644
index 000000000000..454dde18797e
--- /dev/null
+++ b/pkgs/desktops/cinnamon/fix_configure_ac_gobject.patch
@@ -0,0 +1,24 @@
+From cf9d3296fa1077474415e248c43e3acdebef46af Mon Sep 17 00:00:00 2001
+From: Roelof Wobben <rwobben@hotmail.com>
+Date: Sat, 30 Nov 2013 17:02:27 +0100
+Subject: [PATCH] fix
+
+---
+ configure.ac | 1 +
+ 1 file changed, 1 insertion(+)
+
+diff --git a/configure.ac b/configure.ac
+index 4b34c01..34ab7f5 100644
+--- a/configure.ac
++++ b/configure.ac
+@@ -11,6 +11,7 @@ AC_INIT([cjs], pkg_version, [http://bugzilla.gnome.org/enter_bug.cgi?product=cjs
+ AM_INIT_AUTOMAKE([dist-bzip2 no-dist-gzip])
+ AC_CONFIG_SRCDIR([cjs/console.c])
+ AC_CONFIG_HEADER([config.h])
++AC_CONFIG_MACRO_DIR([m4])
+  
+ GETTEXT_PACKAGE=cjs
+ AC_SUBST([GETTEXT_PACKAGE])
+-- 
+1.8.4.3
+
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 130935a2efd9..35be4399a2f3 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -9566,7 +9566,10 @@ let
 
   ### DESKTOP ENVIRONMENTS
   
-  cjs = callPackage ../desktops/cinnamon/cjs { } ;
+cinnamon = recurseIntoAttrs {
+    cjs = callPackage ../desktops/cinnamon/cjs.nix { };
+ };
+
 
   enlightenment = callPackage ../desktops/enlightenment { };
 
