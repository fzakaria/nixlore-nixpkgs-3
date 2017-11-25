From: "danbst" <abcz2.uprola@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] WIP
Date: Sat, 25 Nov 2017 06:55:16 +0000
Message-ID: <32019.patch.cc0167c9677b@nixpkgs.nixlore.dev>
In-Reply-To: <32019@nixpkgs.nixlore.dev>
References: <32019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32019/commits/cc0167c9677b221e036e509f70df7679e5cb7ad4
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../machine-learning/sc2-headless/default.nix | 19 ++++++----
 pkgs/build-support/cc-wrapper/default.nix     | 20 +++++-----
 .../libraries/libiconv/default.nix            |  8 +++-
 .../libraries/libspotify/default.nix          |  4 +-
 .../development/libraries/libxslt/default.nix | 14 ++++---
 pkgs/development/libraries/wtk/default.nix    |  9 +++--
 .../python-modules/h5py/default.nix           |  8 ++--
 .../development/tools/misc/dialog/default.nix | 11 +++---
 pkgs/development/tools/neoload/default.nix    | 21 +++++-----
 pkgs/games/planetaryannihilation/default.nix  | 15 +++++---
 .../retroarch/kodi-advanced-launchers.nix     |  7 ++--
 pkgs/misc/foldingathome/default.nix           | 10 +++--
 pkgs/servers/http/apache-httpd/2.4.nix        | 20 +++++-----
 pkgs/tools/filesystems/fsfs/default.nix       |  8 ++--
 pkgs/top-level/aliases.nix                    |  2 +-
 pkgs/top-level/all-packages.nix               | 38 ++++++++++---------
 pkgs/top-level/python-packages.nix            | 14 +++----
 17 files changed, 134 insertions(+), 94 deletions(-)

diff --git a/pkgs/applications/science/machine-learning/sc2-headless/default.nix b/pkgs/applications/science/machine-learning/sc2-headless/default.nix
index 517edd0d7799..3afcaf17daa2 100644
--- a/pkgs/applications/science/machine-learning/sc2-headless/default.nix
+++ b/pkgs/applications/science/machine-learning/sc2-headless/default.nix
@@ -6,13 +6,17 @@
 , licenseAccepted ? false
 }:
 
-if !licenseAccepted then throw ''
-    You must accept the Blizzard® Starcraft® II AI and Machine Learning License at
-    https://blzdistsc2-a.akamaihd.net/AI_AND_MACHINE_LEARNING_LICENSE.html
-    by setting nixpkgs config option 'sc2-headless.accept_license = true;'
-  ''
-else assert licenseAccepted;
-let maps = callPackage ./maps.nix {};
+let
+  asserts =
+    if !licenseAccepted then throw ''
+      You must accept the Blizzard® Starcraft® II AI and Machine Learning License at
+      https://blzdistsc2-a.akamaihd.net/AI_AND_MACHINE_LEARNING_LICENSE.html
+      by setting nixpkgs config option 'sc2-headless.accept_license = true;'
+    ''
+    else assert licenseAccepted;
+    [];
+
+  maps = callPackage ./maps.nix {};
 in stdenv.mkDerivation rec {
   version = "3.17";
   name = "sc2-headless-${version}";
@@ -26,6 +30,7 @@ in stdenv.mkDerivation rec {
     unzip -P 'iagreetotheeula' $curSrc
   '';
 
+  buildInputs = asserts;
   nativeBuildInputs = [ unzip ];
 
   installPhase = ''
diff --git a/pkgs/build-support/cc-wrapper/default.nix b/pkgs/build-support/cc-wrapper/default.nix
index 8d8b8a42fe9f..bba7167d8913 100644
--- a/pkgs/build-support/cc-wrapper/default.nix
+++ b/pkgs/build-support/cc-wrapper/default.nix
@@ -15,16 +15,18 @@
 
 with stdenvNoCC.lib;
 
-assert nativeTools -> nativePrefix != "";
-assert !nativeTools ->
-  cc != null && binutils != null && coreutils != null && gnugrep != null;
-assert !(nativeLibc && noLibc);
-assert (noLibc || nativeLibc) == (libc == null);
+let
+  asserts =
+    assert nativeTools -> nativePrefix != "";
+    assert !nativeTools ->
+      cc != null && binutils != null && coreutils != null && gnugrep != null;
+    assert !(nativeLibc && noLibc);
+    assert (noLibc || nativeLibc) == (libc == null);
 
-# For ghdl (the vhdl language provider to gcc) we need zlib in the wrapper.
-assert cc.langVhdl or false -> zlib != null;
+    # For ghdl (the vhdl language provider to gcc) we need zlib in the wrapper.
+    assert cc.langVhdl or false -> zlib != null;
+    true;
 
-let
   stdenv = stdenvNoCC;
   inherit (stdenv) hostPlatform targetPlatform;
 
@@ -117,7 +119,7 @@ stdenv.mkDerivation {
     '';
   };
 
-  dontBuild = true;
+  dontBuild = asserts;
   dontConfigure = true;
 
   unpackPhase = ''
diff --git a/pkgs/development/libraries/libiconv/default.nix b/pkgs/development/libraries/libiconv/default.nix
index 899465124100..ee97a2467464 100644
--- a/pkgs/development/libraries/libiconv/default.nix
+++ b/pkgs/development/libraries/libiconv/default.nix
@@ -2,9 +2,12 @@
 , buildPlatform, hostPlatform
 }:
 
-assert !stdenv.isLinux || hostPlatform != buildPlatform; # TODO: improve on cross
+let
+  asserts =
+    assert !stdenv.isLinux || hostPlatform != buildPlatform; # TODO: improve on cross
+    [];
 
-stdenv.mkDerivation rec {
+in stdenv.mkDerivation rec {
   name = "libiconv-${version}";
   version = "1.15";
 
@@ -18,6 +21,7 @@ stdenv.mkDerivation rec {
       ''
         sed '/^_GL_WARN_ON_USE (gets/d' -i srclib/stdio.in.h
       '';
+  buildInputs = asserts;
 
   configureFlags =
     lib.optional stdenv.isFreeBSD "--with-pic";
diff --git a/pkgs/development/libraries/libspotify/default.nix b/pkgs/development/libraries/libspotify/default.nix
index 3a01ff2944db..c09b4ab0cdc1 100644
--- a/pkgs/development/libraries/libspotify/default.nix
+++ b/pkgs/development/libraries/libspotify/default.nix
@@ -1,4 +1,4 @@
-{ stdenv, fetchurl, libspotify, alsaLib, readline, pkgconfig, apiKey, unzip, gnused }:
+{ stdenv, fetchurl, libspotify, alsaLib, readline, pkgconfig, apiKey, unzip, gnused, removed }:
 
 let
   version = "12.1.51";
@@ -58,7 +58,7 @@ else stdenv.mkDerivation {
 
   passthru = {
     samples = if apiKey == null
-      then throw ''
+      then removed ''
         Please visit ${libspotify.meta.homepage} to get an api key then set config.libspotify.apiKey accordingly
       '' else stdenv.mkDerivation {
         name = "libspotify-samples-${version}";
diff --git a/pkgs/development/libraries/libxslt/default.nix b/pkgs/development/libraries/libxslt/default.nix
index 1c27b6e3233b..edca622274e8 100644
--- a/pkgs/development/libraries/libxslt/default.nix
+++ b/pkgs/development/libraries/libxslt/default.nix
@@ -4,12 +4,15 @@
 , pythonSupport ? buildPlatform == hostPlatform
 }:
 
-assert pythonSupport -> python2 != null;
-assert pythonSupport -> libxml2.pythonSupport;
-
 with stdenv.lib;
 
-stdenv.mkDerivation rec {
+let
+  asserts =
+    assert pythonSupport -> python2 != null;
+    assert pythonSupport -> libxml2.pythonSupport;
+    [];
+
+in stdenv.mkDerivation rec {
   name = "libxslt-1.1.29";
 
   src = fetchurl {
@@ -34,7 +37,8 @@ stdenv.mkDerivation rec {
 
   outputs = [ "bin" "dev" "out" "man" "doc" ] ++ stdenv.lib.optional pythonSupport "py";
 
-  buildInputs = [ libxml2.dev ] ++ stdenv.lib.optionals pythonSupport [ libxml2.py python2 ];
+  buildInputs = asserts ++ [ libxml2.dev ] ++
+    optionals pythonSupport [ libxml2.py python2 ];
 
   propagatedBuildInputs = [ findXMLCatalogs ];
 
diff --git a/pkgs/development/libraries/wtk/default.nix b/pkgs/development/libraries/wtk/default.nix
index 0ed4f24ef86b..7756ac277950 100644
--- a/pkgs/development/libraries/wtk/default.nix
+++ b/pkgs/development/libraries/wtk/default.nix
@@ -1,8 +1,11 @@
 { stdenv, requireFile, unzip, xorg }:
 
-assert stdenv.system == "i686-linux";
+let
+  asserts =
+    assert stdenv.system == "i686-linux";
+    [];
 
-stdenv.mkDerivation rec {
+in stdenv.mkDerivation rec {
   name = "sun-java-wtk-2.5.2_01";
 
   src = requireFile {
@@ -13,7 +16,7 @@ stdenv.mkDerivation rec {
 
   builder = ./builder.sh;
 
-  buildInputs = [ unzip ];
+  buildInputs = asserts ++ [ unzip ];
 
   libraries = [ xorg.libXpm xorg.libXt xorg.libX11 xorg.libICE xorg.libSM stdenv.cc.cc ];
 
diff --git a/pkgs/development/python-modules/h5py/default.nix b/pkgs/development/python-modules/h5py/default.nix
index e9bae3f82060..29710df8842f 100644
--- a/pkgs/development/python-modules/h5py/default.nix
+++ b/pkgs/development/python-modules/h5py/default.nix
@@ -2,11 +2,13 @@
 , numpy, hdf5, cython, six, pkgconfig
 , mpi4py ? null }:
 
-assert hdf5.mpiSupport -> mpi4py != null && hdf5.mpi == mpi4py.mpi;
-
 with stdenv.lib;
 
 let
+  asserts =
+    assert hdf5.mpiSupport -> mpi4py != null && hdf5.mpi == mpi4py.mpi;
+    []
+
   mpi = hdf5.mpi;
   mpiSupport = hdf5.mpiSupport;
 
@@ -29,7 +31,7 @@ in buildPythonPackage rec {
   preBuild = if mpiSupport then "export CC=${mpi}/bin/mpicc" else "";
 
   nativeBuildInputs = [ pkgconfig ];
-  buildInputs = [ hdf5 cython ]
+  buildInputs = asserts ++ [ hdf5 cython ]
     ++ optional mpiSupport mpi
     ;
   propagatedBuildInputs = [ numpy six]
diff --git a/pkgs/development/tools/misc/dialog/default.nix b/pkgs/development/tools/misc/dialog/default.nix
index 76d34bfd5640..ba04d0c9c324 100644
--- a/pkgs/development/tools/misc/dialog/default.nix
+++ b/pkgs/development/tools/misc/dialog/default.nix
@@ -6,12 +6,13 @@
 let optional = stdenv.lib.optional;
     optStr = stdenv.lib.optionalString;
     buildShared = !stdenv.isDarwin;
-in
 
-assert withLibrary -> libtool != null;
-assert unicodeSupport -> ncurses.unicode && ncurses != null;
+    asserts =
+      assert withLibrary -> libtool != null;
+      assert unicodeSupport -> ncurses.unicode && ncurses != null;
+      [];
 
-stdenv.mkDerivation rec {
+in stdenv.mkDerivation rec {
   name = "dialog-${version}";
   version = "1.3-20160209";
 
@@ -20,7 +21,7 @@ stdenv.mkDerivation rec {
     sha256 = "11rzh14xy9s99gxdi5i7fgmgihjqsv0ls0ksavkmip2y37rgf503";
   };
 
-  buildInputs = [ ncurses ];
+  buildInputs = asserts ++ [ ncurses ];
 
   configureFlags = ''
     --disable-rpath-hacks
diff --git a/pkgs/development/tools/neoload/default.nix b/pkgs/development/tools/neoload/default.nix
index c68c29f86dea..a80787016bd9 100644
--- a/pkgs/development/tools/neoload/default.nix
+++ b/pkgs/development/tools/neoload/default.nix
@@ -5,15 +5,18 @@
 # This can be fixed by setting a different WM name:
 # http://www.haskell.org/haskellwiki/Xmonad/Frequently_asked_questions#Using_SetWMName
 
-if !licenseAccepted then throw ''
-    You have to accept the neoload EULA at
-    https://www.neotys.com/documents/legal/eula/neoload/eula_en.html
-    by setting nixpkgs config option 'neoload.accept_license = true';
-  ''
-else assert licenseAccepted;
-
 # the installer is very picky and demands 1.7.0.07
-let dotInstall4j = path: writeTextFile { name = "dot-install4j"; text = ''
+let
+    asserts =
+      if !licenseAccepted then throw ''
+          You have to accept the neoload EULA at
+          https://www.neotys.com/documents/legal/eula/neoload/eula_en.html
+          by setting nixpkgs config option 'neoload.accept_license = true';
+        ''
+      else assert licenseAccepted;
+      [];
+
+    dotInstall4j = path: writeTextFile { name = "dot-install4j"; text = ''
       JRE_VERSION	${path}	1	7	0	7
       JRE_INFO	${path}	94
     ''; };
@@ -41,7 +44,7 @@ in stdenv.mkDerivation rec {
       { url = http://neoload.installers.neotys.com/documents/download/neoload/v4.1/neoload_4_1_4_linux_x86.sh;
         sha256 = "1z66jiwcxixsqqwa0f4q8m2p5kna4knq6lic8y8l74dgv25mw912"; } );
 
-  buildInputs = [ makeWrapper ];
+  buildInputs = asserts ++ [ makeWrapper ];
   phases = [ "installPhase" ];
 
   # TODO: load generator / monitoring agent only builds
diff --git a/pkgs/games/planetaryannihilation/default.nix b/pkgs/games/planetaryannihilation/default.nix
index 451d4b71296a..de9d60c80765 100644
--- a/pkgs/games/planetaryannihilation/default.nix
+++ b/pkgs/games/planetaryannihilation/default.nix
@@ -1,9 +1,12 @@
 { stdenv, config, fetchurl, patchelf, makeWrapper, gtk2, glib, udev, alsaLib, atk
 , nspr, fontconfig, cairo, pango, nss, freetype, gnome3, gdk_pixbuf, curl, systemd, xorg }:
 
-# TODO: use dynamic attributes once Nix 1.7 is out
-assert ((config.planetary_annihilation or null).url or null) != null;
-assert ((config.planetary_annihilation or null).sha256 or null) != null;
+let
+  asserts =
+    # TODO: use dynamic attributes once Nix 1.7 is out
+    assert ((config.planetary_annihilation or null).url or null) != null;
+    assert ((config.planetary_annihilation or null).sha256 or null) != null;
+    [];
 
 /* to setup:
  $ cat ~/.config/nixpkgs/config.nix
@@ -15,15 +18,15 @@ assert ((config.planetary_annihilation or null).sha256 or null) != null;
 }
 */
 
-stdenv.mkDerivation {
+in stdenv.mkDerivation {
   name = "planetary-annihalation";
 
   src = fetchurl {
     inherit (config.planetary_annihilation) url sha256;
   };
 
-  buildInputs = [ patchelf makeWrapper ];
- 
+  buildInputs = asserts ++ [ patchelf makeWrapper ];
+
   installPhase = ''
     mkdir -p $out/{bin,lib}
 
diff --git a/pkgs/misc/emulators/retroarch/kodi-advanced-launchers.nix b/pkgs/misc/emulators/retroarch/kodi-advanced-launchers.nix
index 6b708cccc8f8..1f35c433f774 100644
--- a/pkgs/misc/emulators/retroarch/kodi-advanced-launchers.nix
+++ b/pkgs/misc/emulators/retroarch/kodi-advanced-launchers.nix
@@ -1,10 +1,11 @@
 { stdenv, pkgs, cores }:
 
-assert cores != [];
-
 with pkgs.lib;
 
 let
+  asserts =
+    assert cores != [];
+    true;
 
   script = exec: ''
     #!${stdenv.shell}
@@ -21,7 +22,7 @@ stdenv.mkDerivation rec {
   name = "kodi-retroarch-advanced-launchers-${version}";
   version = "0.2";
 
-  dontBuild = true;
+  dontBuild = asserts;
 
   buildCommand = ''
     mkdir -p $out/bin
diff --git a/pkgs/misc/foldingathome/default.nix b/pkgs/misc/foldingathome/default.nix
index aaa932c0a1c4..27bd25860798 100644
--- a/pkgs/misc/foldingathome/default.nix
+++ b/pkgs/misc/foldingathome/default.nix
@@ -1,8 +1,11 @@
 {stdenv, fetchurl}:
 
-assert stdenv.system == "i686-linux";
+let
+  asserts =
+    assert stdenv.system == "i686-linux";
+    [];
 
-stdenv.mkDerivation {
+in stdenv.mkDerivation {
   name = "folding-at-home-6.02";
 
   src = fetchurl {
@@ -15,6 +18,7 @@ stdenv.mkDerivation {
   # Otherwise it doesn't work at all, even ldd thinks it's not a dynamic executable
   dontStrip = true;
 
+  buildInputs = asserts;
   # This program, to run with '-smp', wants to execute the program mpiexec
   # as "./mpiexec", although it also expects to write the data files into "."
   # I suggest, if someone wants to run it, in the data directory set a link
@@ -22,7 +26,7 @@ stdenv.mkDerivation {
   # be considered a gcroot.
   installPhase = ''
     BINFILES="fah6 mpiexec";
-    for a in $BINFILES; do 
+    for a in $BINFILES; do
       patchelf --set-interpreter $(cat $NIX_CC/nix-support/dynamic-linker) $a
     done
     mkdir -p $out/bin
diff --git a/pkgs/servers/http/apache-httpd/2.4.nix b/pkgs/servers/http/apache-httpd/2.4.nix
index 25097a31416d..f07f27b99dd2 100644
--- a/pkgs/servers/http/apache-httpd/2.4.nix
+++ b/pkgs/servers/http/apache-httpd/2.4.nix
@@ -1,4 +1,4 @@
-{ stdenv, fetchurl, perl, zlib, apr, aprutil, pcre, libiconv
+{ stdenv, lib, fetchurl, perl, zlib, apr, aprutil, pcre, libiconv
 , proxySupport ? true
 , sslSupport ? true, openssl
 , http2Support ? true, nghttp2
@@ -7,15 +7,17 @@
 , luaSupport ? false, lua5
 }:
 
-let optional       = stdenv.lib.optional;
-    optionalString = stdenv.lib.optionalString;
-in
+let
+  inherit (lib)
+    optional optionalString;
 
-assert sslSupport -> aprutil.sslSupport && openssl != null;
-assert ldapSupport -> aprutil.ldapSupport && openldap != null;
-assert http2Support -> nghttp2 != null;
+  asserts =
+    assert sslSupport -> aprutil.sslSupport && openssl != null;
+    assert ldapSupport -> aprutil.ldapSupport && openldap != null;
+    assert http2Support -> nghttp2 != null;
+    [];
 
-stdenv.mkDerivation rec {
+in stdenv.mkDerivation rec {
   version = "2.4.29";
   name = "apache-httpd-${version}";
 
@@ -28,7 +30,7 @@ stdenv.mkDerivation rec {
   outputs = [ "out" "dev" "man" "doc" ];
   setOutputFlags = false; # it would move $out/modules, etc.
 
-  buildInputs = [perl] ++
+  buildInputs = [perl] ++ asserts ++
     optional sslSupport openssl ++
     optional ldapSupport openldap ++    # there is no --with-ldap flag
     optional libxml2Support libxml2 ++
diff --git a/pkgs/tools/filesystems/fsfs/default.nix b/pkgs/tools/filesystems/fsfs/default.nix
index 75e5280d391d..60f9e462bea1 100644
--- a/pkgs/tools/filesystems/fsfs/default.nix
+++ b/pkgs/tools/filesystems/fsfs/default.nix
@@ -1,15 +1,17 @@
 {stdenv, fetchurl, openssl, fuse}:
 
-throw "It still does not build"
+let
+  asserts =
+    throw "It still does not build";
 
-stdenv.mkDerivation {
+in stdenv.mkDerivation {
   name = "fsfs-0.1.1";
   src = fetchurl {
     url = mirror://sourceforge/fsfs/fsfs-0.1.1.tar.gz;
     sha256 = "05wka9aq182li2r7gxcd8bb3rhpns7ads0k59v7w1jza60l57c74";
   };
 
-  buildInputs = [ fuse openssl ];
+  buildInputs = asserts ++ [ fuse openssl ];
 
   patchPhase = ''
     sed -i -e 's,CONFDIR=\(.*\),CONFDIR='$out/etc, \
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index defac535532c..faf9060b59cb 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -131,7 +131,7 @@ mapAliases (rec {
   rdmd = dtools;  # added 2017-08-19
   robomongo = robo3t; #added 2017-09-28
   rssglx = rss-glx; #added 2015-03-25
-  rubygems = throw "deprecated 2016-03-02: rubygems is now bundled with ruby";
+  rubygems = pkgs.removed "deprecated 2016-03-02: rubygems is now bundled with ruby";
   rxvt_unicode_with-plugins = rxvt_unicode-with-plugins; # added 2015-04-02
   samsungUnifiedLinuxDriver = samsung-unified-linux-driver; # added 2016-01-25
   saneBackends = sane-backends; # added 2016-01-02
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 23a9bb27fe0a..849e623ce7c1 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -56,7 +56,7 @@ with pkgs;
   stringsWithDeps = lib.stringsWithDeps;
 
   ### Evaluating the entire Nixpkgs naively will fail, make failure fast
-  AAAAAASomeThingsFailToEvaluate = throw ''
+  AAAAAASomeThingsFailToEvaluate = removed ''
     Please be informed that this pseudo-package is not the only part of
     Nixpkgs that fails to evaluate. You should not evaluate entire Nixpkgs
     without some special measures to handle failing packages, like those taken
@@ -5555,7 +5555,7 @@ with pkgs;
     stripped = false;
   }));
 
-  gccApple = throw "gccApple is no longer supported";
+  gccApple = removed "gccApple is no longer supported";
 
   libstdcxxHook = makeSetupHook
     { substitutions = { gcc = gcc-unwrapped; }; }
@@ -5571,13 +5571,13 @@ with pkgs;
 
   # The GCC used to build libc for the target platform. Normal gccs will be
   # built with, and use, that cross-compiled libc.
-  gccCrossStageStatic = assert targetPlatform != buildPlatform; let
+  gccCrossStageStatic = let
     libcCross1 =
       if targetPlatform.libc == "msvcrt" then targetPackages.windows.mingw_w64_headers
       else if targetPlatform.libc == "libSystem" then darwin.xcode
       else null;
     in wrapCCWith {
-      name = "gcc-cross-wrapper";
+      name = assert targetPlatform != buildPlatform; "gcc-cross-wrapper";
       cc = gccFun {
         # copy-pasted
         inherit noSysDirs;
@@ -5595,9 +5595,9 @@ with pkgs;
   };
 
   # Only needed for mingw builds
-  gccCrossMingw2 = assert targetPlatform != buildPlatform; wrapCCWith {
-    name = "gcc-cross-wrapper";
-    cc = gccCrossStageStatic.gcc;
+  gccCrossMingw2 = wrapCCWith {
+    name = assert targetPlatform != buildPlatform; "gcc-cross-wrapper";
+    cc = gccCrossStageStatic.gcc or gcc;
     libc = windows.mingw_headers2;
   };
 
@@ -6820,7 +6820,7 @@ with pkgs;
     samples = true;
   };
 
-  avrgcclibc = throw "avrgcclibs are now separate packages, install avrbinutils, avrgcc and avrlibc";
+  avrgcclibc = removed "avrgcclibs are now separate packages, install avrbinutils, avrgcc and avrlibc";
 
   avrbinutils = callPackage ../development/misc/avr/binutils {};
 
@@ -6882,7 +6882,9 @@ with pkgs;
 
   ### DEVELOPMENT / TOOLS
 
-  activator = throw ''
+  removed = reason: callPackage ({ stdenv }: stdenv.mkDerivation { buildInputs = throw reason; });
+
+  activator = removed ''
     Typesafe Activator was removed in 2017-05-08 as the actual package reaches end of life.
 
     See https://github.com/NixOS/nixpkgs/pull/25616
@@ -8380,7 +8382,7 @@ with pkgs;
     else if name == "libSystem" then darwin.xcode
     else throw "Unknown libc";
 
-  libcCross = assert targetPlatform != buildPlatform; libcCrossChooser targetPlatform.libc;
+  libcCross = libcCrossChooser targetPlatform.libc;
 
   # Only supported on Linux
   glibcLocales = if stdenv.isLinux then callPackage ../development/libraries/glibc/locales.nix { } else null;
@@ -9753,14 +9755,16 @@ with pkgs;
 
   libxml2 = callPackage ../development/libraries/libxml2 {
   };
-  libxml2Python = pkgs.buildEnv { # slightly hacky
-    name = "libxml2+py-${self.libxml2.version}";
-    paths = with libxml2; [ dev bin py ];
-    inherit (libxml2) passthru;
+  libxml2Python =
+    let libxml2Py = self.libxml2.override { pythonSupport = true; };
+  in pkgs.buildEnv { # slightly hacky
+    name = "libxml2+py-${libxml2Py.version}";
+    paths = with libxml2Py; [ dev bin py ];
+    inherit (libxml2Py) passthru;
     # the hook to find catalogs is hidden by buildEnv
     postBuild = ''
       mkdir "$out/nix-support"
-      cp '${libxml2.dev}/nix-support/propagated-native-build-inputs' "$out/nix-support/"
+      cp '${libxml2Py.dev}/nix-support/propagated-native-build-inputs' "$out/nix-support/"
     '';
   };
 
@@ -13116,7 +13120,7 @@ with pkgs;
 
   uclibcCross = lowPrio (callPackage ../os-specific/linux/uclibc {
     gccCross = gccCrossStageStatic;
-    cross = assert targetPlatform != buildPlatform; targetPlatform;
+    cross = targetPlatform;
   });
 
   udev = systemd;
@@ -14086,7 +14090,7 @@ with pkgs;
     enableNetworkManager = config.networking.networkmanager.enable or false;
   };
 
-  clfswm = callPackage ../applications/window-managers/clfswm { };
+  #clfswm = callPackage ../applications/window-managers/clfswm { };
 
   cligh = callPackage ../development/tools/github/cligh {};
 
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 964772425e00..8f374524fb8a 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -239,11 +239,11 @@ in {
 
   pyamf = callPackage ../development/python-modules/pyamf { };
 
-  pyatspi = if isPy3k then callPackage ../development/python-modules/pyatspi { } else throw "pyatspi not supported for interpreter ${python.executable}";
+  pyatspi = if isPy3k then callPackage ../development/python-modules/pyatspi { } else pkgs.removed "pyatspi not supported for interpreter ${python.executable}";
 
   pycairo = callPackage ../development/python-modules/pycairo { };
 
-  pycangjie = if isPy3k then callPackage ../development/python-modules/pycangjie { } else throw "pycangjie not supported for interpreter ${python.executable}";
+  pycangjie = if isPy3k then callPackage ../development/python-modules/pycangjie { } else pkgs.removed "pycangjie not supported for interpreter ${python.executable}";
 
   pycrypto = callPackage ../development/python-modules/pycrypto { };
 
@@ -10754,10 +10754,7 @@ in {
     };
   };
 
-  mathics = if (versionOlder self.django.version "1.8") ||
-               (versionAtLeast self.django.version "1.9")
-            then throw "mathics only supports django-1.8.x"
-            else buildPythonPackage rec {
+  mathics = buildPythonPackage rec {
     name = "mathics-${version}";
     version = "0.9";
     src = pkgs.fetchFromGitHub {
@@ -10769,7 +10766,10 @@ in {
 
     disabled = isPy26;
 
-    buildInputs = with self; [ pexpect ];
+    buildInputs = if (versionOlder self.django.version "1.8") ||
+               (versionAtLeast self.django.version "1.9")
+            then throw "mathics only supports django-1.8.x"
+            else with self; [ pexpect ];
 
     prePatch = ''
       substituteInPlace setup.py --replace "sympy==0.7.6" "sympy"
