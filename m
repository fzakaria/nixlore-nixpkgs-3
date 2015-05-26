From: "Rok Garbas" <rok@garbas.si>
To: nixpkgs@nixlore.dev
Subject: [PATCH 33/41] remove sed-i alias and libiconvOrNull->libiconv
Date: Tue, 26 May 2015 10:35:33 +0000
Message-ID: <8003.patch.bc05b0c99784@nixpkgs.nixlore.dev>
In-Reply-To: <8003@nixpkgs.nixlore.dev>
References: <8003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8003/commits/bc05b0c99784380343be821ad079cec531933f29
X-GitHub-Login: garbas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/browsers/w3m/default.nix | 4 ++--
 pkgs/development/interpreters/python/2.7/default.nix  | 6 +++---
 pkgs/development/libraries/gettext/default.nix        | 2 +-
 pkgs/development/libraries/libatomic_ops/default.nix  | 2 +-
 pkgs/development/libraries/ncurses/default.nix        | 2 +-
 pkgs/development/tools/misc/pkgconfig/default.nix     | 4 ++--
 pkgs/stdenv/linux/default.nix                         | 1 -
 pkgs/stdenv/native/default.nix                        | 4 ----
 pkgs/tools/archivers/zip/default.nix                  | 4 ++--
 pkgs/tools/text/sgml/opensp/default.nix               | 4 ++--
 10 files changed, 14 insertions(+), 19 deletions(-)

diff --git a/pkgs/applications/networking/browsers/w3m/default.nix b/pkgs/applications/networking/browsers/w3m/default.nix
index b571dd4f83b0..953adc9b7353 100644
--- a/pkgs/applications/networking/browsers/w3m/default.nix
+++ b/pkgs/applications/networking/browsers/w3m/default.nix
@@ -34,8 +34,8 @@ stdenv.mkDerivation rec {
     + stdenv.lib.optionalString graphicsSupport " --enable-image=x11,fb";
 
   preConfigure = ''
-    sed-i ./configure -e "s,/lib|/usr/lib|/usr/local/lib|/usr/ucblib|/usr/ccslib|/usr/ccs/lib|/lib64|/usr/lib64,/no-such-path,"
-    sed-i ./configure -e "s,/usr,/no-such-path,"
+    sed -i"" ./configure -e "s,/lib|/usr/lib|/usr/local/lib|/usr/ucblib|/usr/ccslib|/usr/ccs/lib|/lib64|/usr/lib64,/no-such-path,"
+    sed -i"" ./configure -e "s,/usr,/no-such-path,"
   '';
 
   enableParallelBuilding = false;
diff --git a/pkgs/development/interpreters/python/2.7/default.nix b/pkgs/development/interpreters/python/2.7/default.nix
index e2e35244fbb3..968edbba4f39 100644
--- a/pkgs/development/interpreters/python/2.7/default.nix
+++ b/pkgs/development/interpreters/python/2.7/default.nix
@@ -55,9 +55,9 @@ let
 
   preConfigure = ''
       # Purity.
-      sed-i setup.py -e 's,/(usr|sw|opt|pkg),/no-such-path,'
+      sed -i"" setup.py -e 's,/(usr|sw|opt|pkg),/no-such-path,'
     '' + optionalString (stdenv ? cc && stdenv.cc.libc != null) ''
-      sed-i Lib/plat-*/regen -e 's,/usr/include/,${stdenv.cc.libc}/include/,'
+      sed -i"" Lib/plat-*/regen -e 's,/usr/include/,${stdenv.cc.libc}/include/,'
     '';
 
   configureFlags = [
@@ -98,7 +98,7 @@ let
     setupHook = ./setup-hook.sh;
 
     postConfigure = if stdenv.isCygwin then ''
-      sed-i Makefile -e 's,PYTHONPATH="$(srcdir),PYTHONPATH="$(abs_srcdir),'
+      sed -i"" Makefile -e 's,PYTHONPATH="$(srcdir),PYTHONPATH="$(abs_srcdir),'
     '' else null;
 
     postInstall =
diff --git a/pkgs/development/libraries/gettext/default.nix b/pkgs/development/libraries/gettext/default.nix
index fe72b9178c94..07c6913f403d 100644
--- a/pkgs/development/libraries/gettext/default.nix
+++ b/pkgs/development/libraries/gettext/default.nix
@@ -31,7 +31,7 @@ stdenv.mkDerivation (rec {
       configureFlags="$configureFlags --cache-file=`pwd`/cachefile"
     fi
   '' + stdenv.lib.optionalString stdenv.isCygwin ''
-    sed-i -e "s/\(am_libgettextlib_la_OBJECTS = \)error.lo/\\1/" gettext-tools/gnulib-lib/Makefile.in
+    sed -i"" -e "s/\(am_libgettextlib_la_OBJECTS = \)error.lo/\\1/" gettext-tools/gnulib-lib/Makefile.in
   '';
 
   buildInputs = [ xz ] ++ stdenv.lib.optional (!stdenv.isLinux) libiconv;
diff --git a/pkgs/development/libraries/libatomic_ops/default.nix b/pkgs/development/libraries/libatomic_ops/default.nix
index ad1e3c803a57..da00f117cea2 100644
--- a/pkgs/development/libraries/libatomic_ops/default.nix
+++ b/pkgs/development/libraries/libatomic_ops/default.nix
@@ -21,7 +21,7 @@ in stdenv.mkDerivation {
   };
 
   preConfigure = if stdenv.isCygwin then ''
-      sed-i -e "/libatomic_ops_gpl_la_SOURCES/a libatomic_ops_gpl_la_LIBADD = libatomic_ops.la" src/Makefile.am
+      sed -i"" -e "/libatomic_ops_gpl_la_SOURCES/a libatomic_ops_gpl_la_LIBADD = libatomic_ops.la" src/Makefile.am
       ./autogen.sh
   '' else null;
 
diff --git a/pkgs/development/libraries/ncurses/default.nix b/pkgs/development/libraries/ncurses/default.nix
index 833588dc3ad9..d37d30e247da 100644
--- a/pkgs/development/libraries/ncurses/default.nix
+++ b/pkgs/development/libraries/ncurses/default.nix
@@ -69,7 +69,7 @@ stdenv.mkDerivation rec {
     export PKG_CONFIG_LIBDIR="$out/lib/pkgconfig"
     mkdir -p "$PKG_CONFIG_LIBDIR"
   '' + lib.optionalString stdenv.isCygwin ''
-    sed-i -e 's,LIB_SUFFIX="t,LIB_SUFFIX=",' configure
+    sed -i"" -e 's,LIB_SUFFIX="t,LIB_SUFFIX=",' configure
   '';
 
   selfNativeBuildInput = true;
diff --git a/pkgs/development/tools/misc/pkgconfig/default.nix b/pkgs/development/tools/misc/pkgconfig/default.nix
index ff13567b6683..195eb5039bd9 100644
--- a/pkgs/development/tools/misc/pkgconfig/default.nix
+++ b/pkgs/development/tools/misc/pkgconfig/default.nix
@@ -1,4 +1,4 @@
-{stdenv, fetchurl, automake, libiconvOrNull, vanilla ? false}:
+{stdenv, fetchurl, automake, libiconv, vanilla ? false}:
 
 stdenv.mkDerivation (rec {
   name = "pkg-config-0.28";
@@ -10,7 +10,7 @@ stdenv.mkDerivation (rec {
     sha256 = "0igqq5m204w71m11y0nipbdf5apx87hwfll6axs12hn4dqfb6vkb";
   };
 
-  buildInputs = [ libiconvOrNull ];
+  buildInputs = [ libiconv ];
 
   configureFlags = [ "--with-internal-glib" ];
 
diff --git a/pkgs/stdenv/linux/default.nix b/pkgs/stdenv/linux/default.nix
index 4558ea8605eb..722d40bf7fbe 100644
--- a/pkgs/stdenv/linux/default.nix
+++ b/pkgs/stdenv/linux/default.nix
@@ -25,7 +25,6 @@ rec {
 
   commonPreHook =
     ''
-      alias sed-i='sed -i""'
       export NIX_ENFORCE_PURITY=1
       ${if system == "x86_64-linux" then "NIX_LIB64_IN_SELF_RPATH=1" else ""}
       ${if system == "mips64el-linux" then "NIX_LIB32_IN_SELF_RPATH=1" else ""}
diff --git a/pkgs/stdenv/native/default.nix b/pkgs/stdenv/native/default.nix
index 3153dedf3a9a..4617ce53ccea 100644
--- a/pkgs/stdenv/native/default.nix
+++ b/pkgs/stdenv/native/default.nix
@@ -25,7 +25,6 @@ rec {
     alias make=gmake
     alias tar=gtar
     alias sed=gsed
-    alias sed-i='gsed -i""'
     export MAKE=gmake
     shopt -s expand_aliases
   '';
@@ -38,7 +37,6 @@ rec {
     alias mv=gmv
     alias ln=gln
     alias sed=gsed
-    alias sed-i='gsed -i""'
     alias tar=gtar
 
     export MAKE=gmake
@@ -50,7 +48,6 @@ rec {
 
     alias make=gmake
     alias sed=gsed
-    alias sed-i='gsed -i""'
     alias tar=gtar
     export MAKE=gmake
     shopt -s expand_aliases
@@ -60,7 +57,6 @@ rec {
   preHookCygwin = ''
     ${preHookBase}
 
-    alias sed-i='sed -i""'
     shopt -s expand_aliases
 
     # prevent libtool from failing to find dynamic libraries
diff --git a/pkgs/tools/archivers/zip/default.nix b/pkgs/tools/archivers/zip/default.nix
index 1e78f5502b00..4c642bb863ef 100644
--- a/pkgs/tools/archivers/zip/default.nix
+++ b/pkgs/tools/archivers/zip/default.nix
@@ -1,4 +1,4 @@
-{ stdenv, fetchurl, enableNLS ? true, libnatspec ? null, libiconvOrNull }:
+{ stdenv, fetchurl, enableNLS ? true, libnatspec ? null, libiconv }:
 
 assert enableNLS -> libnatspec != null;
 
@@ -19,7 +19,7 @@ stdenv.mkDerivation {
 
   patches = stdenv.lib.optionals (enableNLS && !stdenv.isCygwin) [ ./natspec-gentoo.patch.bz2 ];
 
-  buildInputs = [ libiconvOrNull ] ++ stdenv.lib.optional enableNLS libnatspec;
+  buildInputs = [ libiconv ] ++ stdenv.lib.optional enableNLS libnatspec;
 
   meta = {
     description = "Compressor/archiver for creating and modifying zipfiles";
diff --git a/pkgs/tools/text/sgml/opensp/default.nix b/pkgs/tools/text/sgml/opensp/default.nix
index 5a6b808ec418..8ae730c9e82a 100644
--- a/pkgs/tools/text/sgml/opensp/default.nix
+++ b/pkgs/tools/text/sgml/opensp/default.nix
@@ -1,4 +1,4 @@
-{ lib, stdenv, fetchurl, xmlto, docbook_xml_dtd_412, libxslt, docbook_xsl, autoconf, automake, gettext, libiconvOrNull, libtool}:
+{ lib, stdenv, fetchurl, xmlto, docbook_xml_dtd_412, libxslt, docbook_xsl, autoconf, automake, gettext, libiconv, libtool}:
 
 stdenv.mkDerivation {
   name = "opensp-1.5.2";
@@ -30,7 +30,7 @@ stdenv.mkDerivation {
 
   # need autoconf, automake, gettext, and libtool for reconfigure
   buildInputs = stdenv.lib.optionals stdenv.isCygwin [ autoconf automake gettext libtool ]
-    ++ [ libiconvOrNull xmlto docbook_xml_dtd_412 libxslt docbook_xsl ];
+    ++ [ libiconv xmlto docbook_xml_dtd_412 libxslt docbook_xsl ];
 
   meta = {
     description = "A suite of SGML/XML processing tools";
