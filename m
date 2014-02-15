From: "Luca Bruno" <lucabru@src.gnome.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] glib: Enable make check, ipv6 tests are disabled
Date: Sat, 15 Feb 2014 18:17:42 +0000
Message-ID: <1753.patch.0cdf33f282f0@nixpkgs.nixlore.dev>
In-Reply-To: <1753@nixpkgs.nixlore.dev>
References: <1753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1753/commits/0cdf33f282f085fcac07cdb41781d5edcb81081b
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We build glib twice, first without doing make check because
tests depend upon desktop-file-utils and shared-mime-info,
in order to break the dependency cycle.
---
 pkgs/development/libraries/glib/default.nix   | 113 +++++++++++-------
 .../libraries/glib/disable_ipv6_test.patch    |  16 +++
 2 files changed, 87 insertions(+), 42 deletions(-)
 create mode 100644 pkgs/development/libraries/glib/disable_ipv6_test.patch

diff --git a/pkgs/development/libraries/glib/default.nix b/pkgs/development/libraries/glib/default.nix
index de0a02c56e25..f850bc02084e 100644
--- a/pkgs/development/libraries/glib/default.nix
+++ b/pkgs/development/libraries/glib/default.nix
@@ -1,5 +1,7 @@
-{ stdenv, fetchurl, pkgconfig, gettext, perl, python, autoconf, automake, libtool
-, libiconvOrEmpty, libintlOrEmpty, zlib, libffi, pcre, libelf, dbus }:
+{ stdenv, fetchurl, pkgconfig, gettext, perl, python
+, autoconf, automake, libtool, libxml2
+, libiconvOrEmpty, libintlOrEmpty, zlib, libffi
+, pcre, libelf, tzdata, pkgs }:
 
 # TODO:
 # * Add gio-module-fam
@@ -34,59 +36,86 @@ let
 
   ver_maj = "2.38";
   ver_min = "2";
-in
-with { inherit (stdenv.lib) optional optionalString; };
-
-stdenv.mkDerivation rec {
   name = "glib-${ver_maj}.${ver_min}";
 
-  src = fetchurl {
-    url = "mirror://gnome/sources/glib/${ver_maj}/${name}.tar.xz";
-    sha256 = "0d2px8m77603s5pm3md4bcm5d0ksbcsb6ik1w52hjslnq1a9hsh5";
-  };
+  glib_recipe =
+    with { inherit (stdenv.lib) optional optionalString; };
+    rec {
+      inherit name;
+
+      src = fetchurl {
+        url = "mirror://gnome/sources/glib/${ver_maj}/${name}.tar.xz";
+        sha256 = "0d2px8m77603s5pm3md4bcm5d0ksbcsb6ik1w52hjslnq1a9hsh5";
+      };
+
+      buildInputs = [ libelf ];
 
-  # configure script looks for d-bus but it is (probably) only needed for tests
-  buildInputs = [ libelf ];
+      # I don't know why the autotools are needed now, even without modifying configure scripts
+      nativeBuildInputs = [ pkgconfig gettext perl python ] ++ [ autoconf automake libtool ];
 
-  # I don't know why the autotools are needed now, even without modifying configure scripts
-  nativeBuildInputs = [ pkgconfig gettext perl python ] ++ [ autoconf automake libtool ];
+      propagatedBuildInputs = [ pcre zlib libffi ] ++ libiconvOrEmpty ++ libintlOrEmpty;
 
-  propagatedBuildInputs = [ pcre zlib libffi ] ++ libiconvOrEmpty ++ libintlOrEmpty;
+      preConfigure = "autoreconf -fi";
 
-  preConfigure = "autoreconf -fi";
+      configureFlags =
+        optional stdenv.isDarwin "--disable-compile-warnings"
+        ++ optional stdenv.isSunOS "--disable-modular-tests";
 
-  configureFlags =
-    optional stdenv.isDarwin "--disable-compile-warnings"
-    ++ optional stdenv.isSunOS "--disable-modular-tests";
+      CPPFLAGS = optionalString stdenv.isSunOS "-DBSD_COMP";
 
-  CPPFLAGS = optionalString stdenv.isSunOS "-DBSD_COMP";
+      NIX_CFLAGS_COMPILE = optionalString stdenv.isDarwin "-lintl";
 
-  NIX_CFLAGS_COMPILE = optionalString stdenv.isDarwin "-lintl";
+      enableParallelBuilding = true;
 
-  enableParallelBuilding = true;
+      postInstall = ''rm -rvf $out/share/gtk-doc'';
 
-  doCheck = false; # ToDo: fix the remaining problems, so we have checked glib by default
-  LD_LIBRARY_PATH = optionalString doCheck "${stdenv.gcc.gcc}/lib";
+      passthru = {
+         gioModuleDir = "lib/gio/modules";
+         inherit flattenInclude;
+      };
 
-  postInstall = ''rm -rvf $out/share/gtk-doc'';
+      meta = with stdenv.lib; {
+        description = "GLib, a C library of programming buildings blocks";
+        homepage    = http://www.gtk.org/;
+        license     = licenses.lgpl2Plus;
+        maintainers = with maintainers; [ lovek323 raskin urkud ];
+        platforms   = platforms.unix;
 
-  passthru = {
-     gioModuleDir = "lib/gio/modules";
-     inherit flattenInclude;
-  };
+        longDescription = ''
+          GLib provides the core application building blocks for libraries
+          and applications written in C.  It provides the core object
+          system used in GNOME, the main loop implementation, and a large
+          set of utility functions for strings and common data structures.
+        '';
+      };
+    };
 
-  meta = with stdenv.lib; {
-    description = "GLib, a C library of programming buildings blocks";
-    homepage    = http://www.gtk.org/;
-    license     = licenses.lgpl2Plus;
-    maintainers = with maintainers; [ lovek323 raskin urkud ];
-    platforms   = platforms.unix;
+  # glib tests rely on desktop-file-utils and shared-mime-info, but
+  # desktop-file-utils and shared-mime-info depend upon glib.
+  # We build a glib without doing make check to break the cycle.
+  glib_bootstrap = stdenv.mkDerivation glib_recipe;
+  dfu_bootstrap = pkgs.desktop_file_utils.override { glib = glib_bootstrap; };
+  smi_bootstrap = pkgs.shared_mime_info.override { glib = glib_bootstrap; };
 
-    longDescription = ''
-      GLib provides the core application building blocks for libraries
-      and applications written in C.  It provides the core object
-      system used in GNOME, the main loop implementation, and a large
-      set of utility functions for strings and common data structures.
+in
+
+stdenv.mkDerivation (glib_recipe // {
+  # libxml2 needed for xmllint in the tests
+  buildInputs = [ tzdata libxml2 dfu_bootstrap smi_bootstrap ] ++ glib_recipe.buildInputs;
+
+  preCheck =
+    # libgcc_s.so.1 must be installed for pthread_cancel to work
+    # also point to the glib/.libs path
+    '' export LD_LIBRARY_PATH="$(dirname $(echo ${stdenv.gcc.gcc}/lib*/libgcc_s.so)):$NIX_BUILD_TOP/${name}/glib/.libs:$LD_LIBRARY_PATH"
+       export TZDIR=${tzdata}/share/zoneinfo
+       export XDG_CACHE_HOME=$TMP
+       export XDG_RUNTIME_HOME=$TMP
+       export HOME=$TMP
+       export XDG_DATA_DIRS=${dfu_bootstrap}/share:${smi_bootstrap}/share:$XDG_DATA_DIRS
     '';
-  };
-}
+
+  doCheck = true;
+
+  patches = [ ./disable_ipv6_test.patch ];
+  patchFlags = "-p0";
+})
diff --git a/pkgs/development/libraries/glib/disable_ipv6_test.patch b/pkgs/development/libraries/glib/disable_ipv6_test.patch
new file mode 100644
index 000000000000..6567e770eb60
--- /dev/null
+++ b/pkgs/development/libraries/glib/disable_ipv6_test.patch
@@ -0,0 +1,16 @@
+--- gio/tests/socket.c.orig	2014-02-17 13:32:00.939718839 +0000
++++ gio/tests/socket.c	2014-02-17 13:32:08.891718988 +0000
+@@ -980,11 +980,12 @@
+ 
+   g_test_add_func ("/socket/ipv4_sync", test_ipv4_sync);
+   g_test_add_func ("/socket/ipv4_async", test_ipv4_async);
+-  g_test_add_func ("/socket/ipv6_sync", test_ipv6_sync);
++/*  g_test_add_func ("/socket/ipv6_sync", test_ipv6_sync);
+   g_test_add_func ("/socket/ipv6_async", test_ipv6_async);
+ #if defined (IPPROTO_IPV6) && defined (IPV6_V6ONLY)
+   g_test_add_func ("/socket/ipv6_v4mapped", test_ipv6_v4mapped);
+ #endif
++  */
+   g_test_add_func ("/socket/close_graceful", test_close_graceful);
+   g_test_add_func ("/socket/timed_wait", test_timed_wait);
+   g_test_add_func ("/socket/address", test_sockaddr);
