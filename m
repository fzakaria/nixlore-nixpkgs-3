From: "Travis Athougies" <travis@athougies.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 77/80] Updates for borgbackup on musl
Date: Thu, 23 May 2019 20:55:26 +0000
Message-ID: <61972.patch.72a2f22db80f@nixpkgs.nixlore.dev>
In-Reply-To: <61972@nixpkgs.nixlore.dev>
References: <61972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61972/commits/72a2f22db80fc66b8120d952b3e9776514421084
X-GitHub-Login: tathougies
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/ti-rpc/default.nix |  1 +
 .../python-modules/llfuse/default.nix         |  5 +-
 .../python-modules/pkgconfig/default.nix      |  2 +-
 pkgs/servers/xinetd/default.nix               | 22 +++++-
 pkgs/servers/xinetd/xinetd-cross.patch        | 72 +++++++++++++++++++
 pkgs/servers/xinetd/xinetd-musl.patch         | 12 ++++
 pkgs/tools/backup/borg/default.nix            | 22 +++---
 pkgs/tools/networking/socat/default.nix       |  4 +-
 pkgs/tools/networking/socat/socat-musl.patch  | 16 +++++
 9 files changed, 141 insertions(+), 15 deletions(-)
 create mode 100644 pkgs/servers/xinetd/xinetd-cross.patch
 create mode 100644 pkgs/servers/xinetd/xinetd-musl.patch
 create mode 100644 pkgs/tools/networking/socat/socat-musl.patch

diff --git a/pkgs/development/libraries/ti-rpc/default.nix b/pkgs/development/libraries/ti-rpc/default.nix
index c139b5be1027..041a2379d27e 100644
--- a/pkgs/development/libraries/ti-rpc/default.nix
+++ b/pkgs/development/libraries/ti-rpc/default.nix
@@ -20,6 +20,7 @@ stdenv.mkDerivation rec {
 
   nativeBuildInputs = [ autoreconfHook ];
   propagatedBuildInputs = [ libkrb5 ];
+  configureFlags = stdenv.lib.optional stdenv.hostPlatform.isMusl "--disable-gssapi";
 
   preConfigure = ''
     sed -es"|/etc/netconfig|$out/etc/netconfig|g" -i doc/Makefile.in tirpc/netconfig.h
diff --git a/pkgs/development/python-modules/llfuse/default.nix b/pkgs/development/python-modules/llfuse/default.nix
index 78daa85ea806..f03edd450cd1 100644
--- a/pkgs/development/python-modules/llfuse/default.nix
+++ b/pkgs/development/python-modules/llfuse/default.nix
@@ -1,5 +1,5 @@
 { stdenv, fetchurl, buildPythonPackage, pkgconfig, pytest, fuse, attr, which
-, contextlib2
+, contextlib2, buildPackages
 }:
 
 buildPythonPackage rec {
@@ -12,7 +12,8 @@ buildPythonPackage rec {
     sha256 = "6e412a3d9be69162d49b8a4d6fb3c343d1c1fba847f4535d229e0ece2548ead8";
   };
 
-  nativeBuildInputs = [ pkgconfig ];
+  # need to explicitly scope, otherwise, we bring in the python pkgconfig package
+  nativeBuildInputs = [ buildPackages.pkgconfig ];
   buildInputs = [ pytest fuse attr which ];
 
   propagatedBuildInputs = [ contextlib2 ];
diff --git a/pkgs/development/python-modules/pkgconfig/default.nix b/pkgs/development/python-modules/pkgconfig/default.nix
index 96c0ea566821..293aaff9828a 100644
--- a/pkgs/development/python-modules/pkgconfig/default.nix
+++ b/pkgs/development/python-modules/pkgconfig/default.nix
@@ -11,7 +11,7 @@ buildPythonPackage rec {
 
   checkInputs = [ nose ];
 
-  propagatedBuildInputs = [ pkgconfig ];
+  propagatedNativeBuildInputs = [ pkgconfig ];
 
   checkPhase = ''
     nosetests
diff --git a/pkgs/servers/xinetd/default.nix b/pkgs/servers/xinetd/default.nix
index 445c6c57bbf1..37b69b20045c 100644
--- a/pkgs/servers/xinetd/default.nix
+++ b/pkgs/servers/xinetd/default.nix
@@ -1,4 +1,4 @@
-{ fetchurl, fetchpatch, stdenv }:
+{ lib, fetchurl, fetchpatch, stdenv, libtirpc, pkgconfig }:
 
 stdenv.mkDerivation rec {
   name = "xinetd-2.3.15";
@@ -14,7 +14,25 @@ stdenv.mkDerivation rec {
       name = "CVE-2013-4342.patch";
       sha256 = "1iqcrqzgisz4b6vamprzg2y6chai7qpifqcihisrwbjwbc4wzj8v";
     })
-  ];
+  ] ++ lib.optional (stdenv.hostPlatform.isMusl) ./xinetd-musl.patch
+    ++ lib.optional (stdenv.hostPlatform.config != stdenv.buildPlatform.config) ./xinetd-cross.patch;
+
+  postPatch = lib.optionalString (stdenv.hostPlatform.config != stdenv.buildPlatform.config) ''
+    substituteInPlace libs/src/portable/Makefile.in --replace @ar@ ${stdenv.cc.targetPrefix}ar
+    substituteInPlace libs/src/sio/Makefile.in --replace @ar@ ${stdenv.cc.targetPrefix}ar
+    substituteInPlace libs/src/str/Makefile.in --replace @ar@ ${stdenv.cc.targetPrefix}ar
+    substituteInPlace libs/src/misc/Makefile.in --replace @ar@ ${stdenv.cc.targetPrefix}ar
+    substituteInPlace libs/src/pset/Makefile.in --replace @ar@ ${stdenv.cc.targetPrefix}ar
+    substituteInPlace libs/src/xlog/Makefile.in --replace @ar@ ${stdenv.cc.targetPrefix}ar
+  '' + lib.optionalString stdenv.hostPlatform.isMusl ''
+         substituteInPlace xinetd/Makefile.in --replace @LIBS@ "`pkg-config --libs libtirpc` @LIBS@" --replace @CFLAGS@ "`pkg-config --cflags libtirpc`"
+         echo $NIX_CFLAGS_COMPILE
+       '';
+
+  buildInputs = lib.optional (stdenv.hostPlatform.isMusl) libtirpc;
+  nativeBuildInputs = lib.optional (stdenv.hostPlatform.isMusl) pkgconfig;
+
+  NIX_CFLAGS_COMPILE = lib.optionalString (stdenv.hostPlatform.isMusl) "-isystem ${libtirpc}/include/tirpc";
 
   meta = {
     description = "Secure replacement for inetd";
diff --git a/pkgs/servers/xinetd/xinetd-cross.patch b/pkgs/servers/xinetd/xinetd-cross.patch
new file mode 100644
index 000000000000..898b8ee4a771
--- /dev/null
+++ b/pkgs/servers/xinetd/xinetd-cross.patch
@@ -0,0 +1,72 @@
+diff -ur xinetd-2.3.15.orig/libs/src/misc/Makefile.in xinetd-2.3.15/libs/src/misc/Makefile.in
+--- xinetd-2.3.15.orig/libs/src/misc/Makefile.in	2019-02-16 23:16:14.280019439 -0800
++++ xinetd-2.3.15/libs/src/misc/Makefile.in	2019-02-16 23:17:19.621941823 -0800
+@@ -62,7 +62,7 @@
+ 
+ 
+ $(LIBNAME): $(OBJECTS)
+-	ar r $@ $?
++	@ar@ r $@ $?
+ 	$(RANLIB) $@
+ 
+ install: $(LIBNAME)
+diff -ur xinetd-2.3.15.orig/libs/src/portable/Makefile.in xinetd-2.3.15/libs/src/portable/Makefile.in
+--- xinetd-2.3.15.orig/libs/src/portable/Makefile.in	2019-02-16 23:16:14.280019439 -0800
++++ xinetd-2.3.15/libs/src/portable/Makefile.in	2019-02-16 23:16:31.704265602 -0800
+@@ -57,7 +57,7 @@
+ 
+ 
+ $(LIBNAME): $(OBJECTS)
+-	ar r $@ $?
++	@ar@ r $@ $?
+ 	$(RANLIB) $@
+ 
+ install: $(LIBNAME)
+diff -ur xinetd-2.3.15.orig/libs/src/pset/Makefile.in xinetd-2.3.15/libs/src/pset/Makefile.in
+--- xinetd-2.3.15.orig/libs/src/pset/Makefile.in	2019-02-16 23:16:14.279019425 -0800
++++ xinetd-2.3.15/libs/src/pset/Makefile.in	2019-02-16 23:17:12.428840374 -0800
+@@ -53,7 +53,7 @@
+ 	mv $(LIBNAME) $(LIBDIR)/optimized
+ 
+ $(LIBNAME): $(OBJECTS)
+-	ar r $@ $?
++	@ar@ r $@ $?
+ 	$(RANLIB) $@
+ 
+ install: $(LIBNAME)
+diff -ur xinetd-2.3.15.orig/libs/src/sio/Makefile.in xinetd-2.3.15/libs/src/sio/Makefile.in
+--- xinetd-2.3.15.orig/libs/src/sio/Makefile.in	2019-02-16 23:16:14.279019425 -0800
++++ xinetd-2.3.15/libs/src/sio/Makefile.in	2019-02-16 23:16:50.308528266 -0800
+@@ -52,7 +52,7 @@
+ 	$(INSTALL) $(FMODE) $(LIBNAME) $(LIBDIR)/optimized
+ 
+ $(LIBNAME): $(OBJECTS)
+-	ar r $@ $?
++	@ar@ r $@ $?
+ 	$(RANLIB) $@
+ 
+ install: $(LIBNAME)
+diff -ur xinetd-2.3.15.orig/libs/src/str/Makefile.in xinetd-2.3.15/libs/src/str/Makefile.in
+--- xinetd-2.3.15.orig/libs/src/str/Makefile.in	2019-02-16 23:16:14.280019439 -0800
++++ xinetd-2.3.15/libs/src/str/Makefile.in	2019-02-16 23:17:00.014665238 -0800
+@@ -63,7 +63,7 @@
+ 	$(INSTALL) $(FMODE) $(LIBNAME) $(LIBDIR)-O
+ 
+ $(LIBNAME): $(OBJECTS)
+-	ar r $@ $?
++	@ar@ r $@ $?
+ 	$(RANLIB) $@
+ 
+ LINT_IGNORE=possible pointer alignment|RCSid unused
+diff -ur xinetd-2.3.15.orig/libs/src/xlog/Makefile.in xinetd-2.3.15/libs/src/xlog/Makefile.in
+--- xinetd-2.3.15.orig/libs/src/xlog/Makefile.in	2019-02-16 23:16:14.280019439 -0800
++++ xinetd-2.3.15/libs/src/xlog/Makefile.in	2019-02-16 23:17:27.533053373 -0800
+@@ -58,7 +58,7 @@
+ 	$(INSTALL) $(FMODE) $(LIBNAME) $(LIBDIR)/optimized
+ 
+ $(LIBNAME): $(OBJECTS)
+-	ar r $@ $?
++	@ar@ r $@ $?
+ 	$(RANLIB) $@
+ 
+ install: $(LIBNAME)
diff --git a/pkgs/servers/xinetd/xinetd-musl.patch b/pkgs/servers/xinetd/xinetd-musl.patch
new file mode 100644
index 000000000000..6809257d7ac8
--- /dev/null
+++ b/pkgs/servers/xinetd/xinetd-musl.patch
@@ -0,0 +1,12 @@
+--- xinetd-2.3.15.orig/configure	2007-09-20 16:58:27.000000000 +0200
++++ xinetd-2.3.15/configure	2014-09-16 17:20:22.787665449 +0200
+@@ -7909,7 +7909,7 @@
+ cat confdefs.h >>conftest.$ac_ext
+ cat >>conftest.$ac_ext <<_ACEOF
+ /* end confdefs.h.  */
+-#include <sys/types.h>
++#include <sys/resource.h>
+ #if STDC_HEADERS
+ #include <stdlib.h>
+ #endif
+--
\ No newline at end of file
diff --git a/pkgs/tools/backup/borg/default.nix b/pkgs/tools/backup/borg/default.nix
index 72f6cd03e038..2c645ecd79cd 100644
--- a/pkgs/tools/backup/borg/default.nix
+++ b/pkgs/tools/backup/borg/default.nix
@@ -1,4 +1,5 @@
-{ stdenv, fetchpatch, python3Packages, acl, libb2, lz4, zstd, openssl, openssh }:
+{ stdenv, fetchpatch, python3Packages, acl, libb2, lz4, zstd, openssl, openssh,
+  lib, buildPackages, withDocs ? true }:
 
 python3Packages.buildPythonApplication rec {
   pname = "borgbackup";
@@ -18,15 +19,16 @@ python3Packages.buildPythonApplication rec {
     })
   ];
 
-  nativeBuildInputs = with python3Packages; [
+  nativeBuildInputs = with python3Packages; lib.optionals withDocs [
     # For building documentation:
     sphinx guzzle_sphinx_theme
   ];
   buildInputs = [
     libb2 lz4 zstd openssl python3Packages.setuptools_scm
   ] ++ stdenv.lib.optionals stdenv.isLinux [ acl ];
+  propagatedNativeBuildInputs = with buildPackages.python3Packages; [ cython ];
   propagatedBuildInputs = with python3Packages; [
-    cython msgpack-python
+    msgpack-python
   ] ++ stdenv.lib.optionals (!stdenv.isDarwin) [ llfuse ];
 
   preConfigure = ''
@@ -41,13 +43,15 @@ python3Packages.buildPythonApplication rec {
   ];
 
   postInstall = ''
-    make -C docs singlehtml
-    mkdir -p $out/share/doc/borg
-    cp -R docs/_build/singlehtml $out/share/doc/borg/html
+    ${lib.optionalString withDocs ''
+       make -C docs singlehtml
+       mkdir -p $out/share/doc/borg
+       cp -R docs/_build/singlehtml $out/share/doc/borg/html
 
-    make -C docs man
-    mkdir -p $out/share/man
-    cp -R docs/_build/man $out/share/man/man1
+       make -C docs man
+       mkdir -p $out/share/man
+       cp -R docs/_build/man $out/share/man/man1
+       ''}
 
     mkdir -p $out/share/bash-completion/completions
     cp scripts/shell_completions/bash/borg $out/share/bash-completion/completions/
diff --git a/pkgs/tools/networking/socat/default.nix b/pkgs/tools/networking/socat/default.nix
index 37fe3398ae8b..28f6d54cc3fa 100644
--- a/pkgs/tools/networking/socat/default.nix
+++ b/pkgs/tools/networking/socat/default.nix
@@ -1,4 +1,4 @@
-{ stdenv, fetchurl, openssl, readline, which, nettools }:
+{ stdenv, lib, fetchurl, openssl, readline, which, nettools }:
 
 stdenv.mkDerivation rec {
   name = "socat-1.7.3.2";
@@ -8,6 +8,8 @@ stdenv.mkDerivation rec {
     sha256 = "0lcj6zpra33xhgvhmz9l3cqz10v8ybafb8dd1yqkwf1rhy01ymp3";
   };
 
+  patches = lib.optional (stdenv.hostPlatform.isMusl) ./socat-musl.patch;
+
   postPatch = ''
     patchShebangs test.sh
     substituteInPlace test.sh \
diff --git a/pkgs/tools/networking/socat/socat-musl.patch b/pkgs/tools/networking/socat/socat-musl.patch
new file mode 100644
index 000000000000..25a514a5e8cc
--- /dev/null
+++ b/pkgs/tools/networking/socat/socat-musl.patch
@@ -0,0 +1,16 @@
+diff --git a/compat.h b/compat.h
+index c8bee4d..bfb013a 100644
+--- a/compat.h
++++ b/compat.h
+@@ -666,6 +666,10 @@ typedef int sig_atomic_t;
+ #  define NETDB_INTERNAL h_NETDB_INTERNAL
+ #endif
+ 
++#if !defined(NETDB_INTERNAL)
++#  define NETDB_INTERNAL (-1)
++#endif
++
+ #ifndef INET_ADDRSTRLEN
+ #  define INET_ADDRSTRLEN sizeof(struct sockaddr_in)
+ #endif
+--
\ No newline at end of file
