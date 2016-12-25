From: "aszlig" <aszlig@redmoonstudios.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/88] parted: Add pkgconfig file for libparted-fs-resize
Date: Sun, 25 Dec 2016 06:10:04 +0000
Message-ID: <21403.patch.63c521dfc073@nixpkgs.nixlore.dev>
In-Reply-To: <21403@nixpkgs.nixlore.dev>
References: <21403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21403/commits/63c521dfc073fb1919c9900a76ba36907329d898
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The patch is from Fedora:

http://pkgs.fedoraproject.org/cgit/rpms/parted.git/tree/0025-Add-libparted-fs-resize.pc.patch

It adds the pkgconfig file via configure.ac and Makefile.am, so we need
to use autoreconfHook and pkgconfig as well. The latter is needed so
that PKG_CHECK_MODULES macros are properly replaced in the resulting
configure script.

Built with success on i686-linux and x86_64-linux.

Signed-off-by: aszlig <aszlig@redmoonstudios.org>
---
 .../parted/add-libparted-fs-resize.pc.patch   | 67 +++++++++++++++++++
 pkgs/tools/misc/parted/default.nix            | 13 +++-
 2 files changed, 77 insertions(+), 3 deletions(-)
 create mode 100644 pkgs/tools/misc/parted/add-libparted-fs-resize.pc.patch

diff --git a/pkgs/tools/misc/parted/add-libparted-fs-resize.pc.patch b/pkgs/tools/misc/parted/add-libparted-fs-resize.pc.patch
new file mode 100644
index 000000000000..4d904c655243
--- /dev/null
+++ b/pkgs/tools/misc/parted/add-libparted-fs-resize.pc.patch
@@ -0,0 +1,67 @@
+From 151dd81cd1e86c1329488a892fa5df38aae132f5 Mon Sep 17 00:00:00 2001
+From: "Brian C. Lane" <bcl@redhat.com>
+Date: Mon, 29 Feb 2016 11:34:31 -0800
+Subject: [PATCH 25/28] Add libparted-fs-resize.pc
+
+Add a pkgconfig file for the filesystem resize library.
+
+(cherry picked from commit 56ede67e254132eba72b0c3e74b7b3677c22782d)
+---
+ Makefile.am               |  3 ++-
+ configure.ac              |  1 +
+ libparted-fs-resize.pc.in | 10 ++++++++++
+ 3 files changed, 13 insertions(+), 1 deletion(-)
+ create mode 100644 libparted-fs-resize.pc.in
+
+diff --git a/Makefile.am b/Makefile.am
+index 686b61c..c426b8c 100644
+--- a/Makefile.am
++++ b/Makefile.am
+@@ -6,6 +6,7 @@ EXTRA_DIST =				\
+   .prev-version				\
+   BUGS					\
+   libparted.pc.in			\
++  libparted-fs-resize.pc.in		\
+   parted.spec.in			\
+   parted.spec				\
+   scripts/data/abi/baseline_symbols.txt \
+@@ -18,7 +19,7 @@ EXTRA_DIST =				\
+ aclocaldir=$(datadir)/aclocal
+ 
+ pcdir = $(libdir)/pkgconfig
+-pc_DATA = libparted.pc
++pc_DATA = libparted.pc libparted-fs-resize.pc
+ 
+ # This is best not done via configure.ac, because automake's
+ # make distcheck target does not like auto-generated files
+diff --git a/configure.ac b/configure.ac
+index 436d0e2..3d57157 100644
+--- a/configure.ac
++++ b/configure.ac
+@@ -613,6 +613,7 @@ libparted/labels/Makefile
+ libparted/fs/Makefile
+ libparted/tests/Makefile
+ libparted.pc
++libparted-fs-resize.pc
+ parted/Makefile
+ partprobe/Makefile
+ doc/Makefile
+diff --git a/libparted-fs-resize.pc.in b/libparted-fs-resize.pc.in
+new file mode 100644
+index 0000000..ed9b3d6
+--- /dev/null
++++ b/libparted-fs-resize.pc.in
+@@ -0,0 +1,10 @@
++prefix=@prefix@
++exec_prefix=@exec_prefix@
++libdir=@libdir@
++includedir=@includedir@
++
++Name: libparted-fs-resize
++Description: The GNU Parted filesystem resize shared library
++Version: @VERSION@
++Libs: -L${libdir} -lparted-fs-resize
++Cflags: -I${includedir}
+-- 
+2.5.0
+
diff --git a/pkgs/tools/misc/parted/default.nix b/pkgs/tools/misc/parted/default.nix
index 68240210e746..fe21551daeeb 100644
--- a/pkgs/tools/misc/parted/default.nix
+++ b/pkgs/tools/misc/parted/default.nix
@@ -1,5 +1,9 @@
-{ stdenv, fetchurl, devicemapper, libuuid, gettext, readline, perl, python2
-, utillinux, check, enableStatic ? false, hurd ? null }:
+{ stdenv, fetchurl, pkgconfig, autoreconfHook, devicemapper, libuuid, gettext
+, readline, perl, python2, utillinux, check
+, hurd ? null
+
+, enableStatic ? false
+}:
 
 stdenv.mkDerivation rec {
   name = "parted-3.2";
@@ -9,12 +13,15 @@ stdenv.mkDerivation rec {
     sha256 = "1r3qpg3bhz37mgvp9chsaa3k0csby3vayfvz8ggsqz194af5i2w5";
   };
 
-  patches = stdenv.lib.optional doCheck ./gpt-unicode-test-fix.patch;
+  patches = [ ./add-libparted-fs-resize.pc.patch ]
+         ++ stdenv.lib.optional doCheck ./gpt-unicode-test-fix.patch;
 
   postPatch = stdenv.lib.optionalString doCheck ''
     patchShebangs tests
   '';
 
+  nativeBuildInputs = [ autoreconfHook pkgconfig ];
+
   buildInputs = [ libuuid ]
     ++ stdenv.lib.optional (readline != null) readline
     ++ stdenv.lib.optional (gettext != null) gettext
