From: "Rok Garbas" <rok@garbas.si>
To: nixpkgs@nixlore.dev
Subject: [PATCH 41/41] cygwin: removing CYGWINTODO comments
Date: Tue, 26 May 2015 10:35:41 +0000
Message-ID: <8003.patch.7d53a6f9d183@nixpkgs.nixlore.dev>
In-Reply-To: <8003@nixpkgs.nixlore.dev>
References: <8003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8003/commits/7d53a6f9d183765efb66e6407b587f356641e3a4
X-GitHub-Login: garbas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/vm/windows/cygwin-iso/default.nix    | 2 --
 pkgs/build-support/vm/windows/default.nix               | 2 --
 pkgs/development/compilers/mit-scheme/default.nix       | 2 --
 pkgs/development/compilers/strategoxt/0.17.nix          | 2 --
 pkgs/development/compilers/strategoxt/0.18.nix          | 2 --
 pkgs/development/compilers/visual-c++/default.nix       | 2 --
 pkgs/development/compilers/visual-c++/test/default.nix  | 2 --
 pkgs/development/interpreters/perl/5.16/default.nix     | 2 --
 pkgs/development/interpreters/python/2.6/default.nix    | 2 --
 pkgs/development/libraries/apr/default.nix              | 2 --
 pkgs/development/libraries/buddy/default.nix            | 3 ---
 pkgs/development/libraries/cln/default.nix              | 2 --
 pkgs/development/libraries/cloog-ppl/default.nix        | 2 --
 pkgs/development/libraries/cloog/default.nix            | 2 --
 pkgs/development/libraries/db/db-4.4.nix                | 2 --
 pkgs/development/libraries/db/db-4.5.nix                | 2 --
 pkgs/development/libraries/fltk/default.nix             | 2 --
 pkgs/development/libraries/fltk/fltk13.nix              | 2 --
 pkgs/development/libraries/hwloc/default.nix            | 2 --
 pkgs/development/libraries/librsync/default.nix         | 2 --
 pkgs/development/libraries/libunistring/default.nix     | 2 --
 pkgs/development/libraries/pcre/default.nix             | 2 --
 pkgs/development/misc/windows-sdk/default.nix           | 2 --
 pkgs/development/tools/boomerang/default.nix            | 3 ---
 pkgs/development/tools/build-managers/cmake/default.nix | 2 --
 pkgs/development/tools/misc/autoconf/default.nix        | 2 --
 pkgs/development/tools/misc/cflow/default.nix           | 2 --
 pkgs/development/tools/misc/cgdb/default.nix            | 2 --
 pkgs/development/tools/misc/gdb/default.nix             | 3 ---
 pkgs/misc/emulators/ppsspp/default.nix                  | 4 +---
 pkgs/misc/freestyle/default.nix                         | 2 --
 pkgs/misc/screensavers/alock/default.nix                | 2 --
 pkgs/misc/screensavers/xscreensaver/default.nix         | 2 --
 pkgs/os-specific/windows/cygwin-setup/default.nix       | 2 --
 pkgs/servers/http/myserver/default.nix                  | 2 --
 pkgs/tools/compression/bzip2/default.nix                | 2 --
 pkgs/tools/graphics/dcraw/default.nix                   | 3 ---
 pkgs/tools/misc/convmv/default.nix                      | 2 --
 pkgs/tools/system/acct/default.nix                      | 2 --
 pkgs/tools/system/tree/default.nix                      | 2 --
 pkgs/tools/text/gawk/default.nix                        | 1 -
 pkgs/top-level/all-packages.nix                         | 4 ----
 pkgs/top-level/release-small.nix                        | 2 --
 pkgs/top-level/release.nix                              | 2 --
 44 files changed, 1 insertion(+), 94 deletions(-)

diff --git a/pkgs/build-support/vm/windows/cygwin-iso/default.nix b/pkgs/build-support/vm/windows/cygwin-iso/default.nix
index b1165dc14043..b560a850a306 100644
--- a/pkgs/build-support/vm/windows/cygwin-iso/default.nix
+++ b/pkgs/build-support/vm/windows/cygwin-iso/default.nix
@@ -2,8 +2,6 @@
 , arch ? "x86_64"
 }:
 
-  # CYGWINTODO
-
 { packages ? []
 , mirror ? "http://ftp.gwdg.de/pub/linux/sources.redhat.com/cygwin"
 , extraContents ? []
diff --git a/pkgs/build-support/vm/windows/default.nix b/pkgs/build-support/vm/windows/default.nix
index 42308f602fcc..f9f1d75c70d6 100644
--- a/pkgs/build-support/vm/windows/default.nix
+++ b/pkgs/build-support/vm/windows/default.nix
@@ -1,7 +1,5 @@
 pkgs:
 
-  # CYGWINTODO
-
 let
   bootstrapper = import ./bootstrap.nix {
     inherit (pkgs) stdenv vmTools writeScript writeText runCommand makeInitrd;
diff --git a/pkgs/development/compilers/mit-scheme/default.nix b/pkgs/development/compilers/mit-scheme/default.nix
index b80060edb5b2..076f3c956750 100644
--- a/pkgs/development/compilers/mit-scheme/default.nix
+++ b/pkgs/development/compilers/mit-scheme/default.nix
@@ -82,8 +82,6 @@ stdenv.mkDerivation {
 
     maintainers = [ ];
 
-    # CYGWINTODO
-
     # Build fails on Cygwin and Darwin:
     # <http://article.gmane.org/gmane.lisp.scheme.mit-scheme.devel/489>.
     platforms = platforms.gnu ++ platforms.freebsd;
diff --git a/pkgs/development/compilers/strategoxt/0.17.nix b/pkgs/development/compilers/strategoxt/0.17.nix
index 7b0e4281a89a..eb130d5e2598 100644
--- a/pkgs/development/compilers/strategoxt/0.17.nix
+++ b/pkgs/development/compilers/strategoxt/0.17.nix
@@ -26,8 +26,6 @@ rec {
     };
   } // ( if stdenv.system == "i686-cygwin" then { CFLAGS = "-O2 -Wl,--stack=0x2300000"; } else {} ) ) ;
 
-  # CYGWINTODO
-  
   strategoxt = stdenv.mkDerivation rec {
     name = "strategoxt-0.17";
 
diff --git a/pkgs/development/compilers/strategoxt/0.18.nix b/pkgs/development/compilers/strategoxt/0.18.nix
index d72c75ded6a8..87892d06ac80 100644
--- a/pkgs/development/compilers/strategoxt/0.18.nix
+++ b/pkgs/development/compilers/strategoxt/0.18.nix
@@ -25,8 +25,6 @@ rec {
     };
   } // ( if stdenv.system == "i686-cygwin" then { CFLAGS = "-O2 -Wl,--stack=0x2300000"; } else {} ) ) ;
 
-  # CYGWINTODO
-  
   strategoxt = stdenv.mkDerivation rec {
     name = "strategoxt-1.8pre24429";
 
diff --git a/pkgs/development/compilers/visual-c++/default.nix b/pkgs/development/compilers/visual-c++/default.nix
index 8fe21b6d552f..e111da6e7a19 100644
--- a/pkgs/development/compilers/visual-c++/default.nix
+++ b/pkgs/development/compilers/visual-c++/default.nix
@@ -1,7 +1,5 @@
 {stdenv, fetchurl, cabextract}:
 
-# CYGWINTODO
-
 assert stdenv.system == "i686-cygwin";
 
 stdenv.mkDerivation {
diff --git a/pkgs/development/compilers/visual-c++/test/default.nix b/pkgs/development/compilers/visual-c++/test/default.nix
index 8a1ce6c85b51..9bb7d663d0eb 100644
--- a/pkgs/development/compilers/visual-c++/test/default.nix
+++ b/pkgs/development/compilers/visual-c++/test/default.nix
@@ -1,7 +1,5 @@
 {stdenv, fetchurl, visualcpp, windowssdk}:
 
-# CYGWINTODO
-
 assert stdenv.system == "i686-cygwin";
 
 stdenv.mkDerivation {
diff --git a/pkgs/development/interpreters/perl/5.16/default.nix b/pkgs/development/interpreters/perl/5.16/default.nix
index a4da9098277d..9ed3aa54f517 100644
--- a/pkgs/development/interpreters/perl/5.16/default.nix
+++ b/pkgs/development/interpreters/perl/5.16/default.nix
@@ -45,8 +45,6 @@ stdenv.mkDerivation rec {
 
   enableParallelBuilding = true;
 
-  # CYGWINTODO
-
   preConfigure =
     ''
       configureFlags="$configureFlags -Dprefix=$out -Dman1dir=$out/share/man/man1 -Dman3dir=$out/share/man/man3"
diff --git a/pkgs/development/interpreters/python/2.6/default.nix b/pkgs/development/interpreters/python/2.6/default.nix
index 6d8149f7ad15..29e3ecd20b1f 100644
--- a/pkgs/development/interpreters/python/2.6/default.nix
+++ b/pkgs/development/interpreters/python/2.6/default.nix
@@ -29,8 +29,6 @@ let
       ./python2.6-fix-parallel-make.patch
     ];
     
-  # CYGWINTODO
-
   preConfigure = ''
       # Purity.
       for i in /usr /sw /opt /pkg; do
diff --git a/pkgs/development/libraries/apr/default.nix b/pkgs/development/libraries/apr/default.nix
index 610dd3741e34..08fd1fe4d5f3 100644
--- a/pkgs/development/libraries/apr/default.nix
+++ b/pkgs/development/libraries/apr/default.nix
@@ -10,8 +10,6 @@ stdenv.mkDerivation rec {
 
   patches = stdenv.lib.optionals stdenv.isDarwin [ ./is-this-a-compiler-bug.patch ];
 
-  # CYGWINTODO
-
   configureFlags =
     # Including the Windows headers breaks unistd.h.
     # Based on ftp://sourceware.org/pub/cygwin/release/libapr1/libapr1-1.3.8-2-src.tar.bz2
diff --git a/pkgs/development/libraries/buddy/default.nix b/pkgs/development/libraries/buddy/default.nix
index 9323a3353b83..ebd4b9dba9da 100644
--- a/pkgs/development/libraries/buddy/default.nix
+++ b/pkgs/development/libraries/buddy/default.nix
@@ -17,9 +17,6 @@ stdenv.mkDerivation rec {
     homepage = "http://sourceforge.net/projects/buddy/";
     description = "binary decision diagram package";
     license = "as-is";
-
-  # CYGWINTODO
-
     platforms = with stdenv.lib.platforms; allBut cygwin;
     maintainers = [ stdenv.lib.maintainers.simons ];
   };
diff --git a/pkgs/development/libraries/cln/default.nix b/pkgs/development/libraries/cln/default.nix
index 09863ebeddbe..982deb29ea8c 100644
--- a/pkgs/development/libraries/cln/default.nix
+++ b/pkgs/development/libraries/cln/default.nix
@@ -10,8 +10,6 @@ stdenv.mkDerivation rec {
 
   buildInputs = [ gmp ];
 
-  # CYGWINTODO
-
   meta = {
     description = "C/C++ library for numbers, a part of GiNaC";
     homepage = http://www.ginac.de/CLN/;
diff --git a/pkgs/development/libraries/cloog-ppl/default.nix b/pkgs/development/libraries/cloog-ppl/default.nix
index a41cc26f12eb..6f730d4821e2 100644
--- a/pkgs/development/libraries/cloog-ppl/default.nix
+++ b/pkgs/development/libraries/cloog-ppl/default.nix
@@ -55,8 +55,6 @@ stdenv.mkDerivation rec {
 
     maintainers = [ ];
 
-  # CYGWINTODO
-
     /* Leads to an ICE on Cygwin:
 
        make[3]: Entering directory `/tmp/nix-build-9q5gw5m37q5l4f0kjfv9ar8fsc9plk27-ppl-0.10.2.drv-1/ppl-0.10.2/src'
diff --git a/pkgs/development/libraries/cloog/default.nix b/pkgs/development/libraries/cloog/default.nix
index bcada615d2fc..629cdba1fd4c 100644
--- a/pkgs/development/libraries/cloog/default.nix
+++ b/pkgs/development/libraries/cloog/default.nix
@@ -42,8 +42,6 @@ stdenv.mkDerivation rec {
 
     maintainers = [ stdenv.lib.maintainers.shlevy ];
 
-  # CYGWINTODO
-
     /* Leads to an ICE on Cygwin:
 
        make[3]: Entering directory `/tmp/nix-build-9q5gw5m37q5l4f0kjfv9ar8fsc9plk27-ppl-0.10.2.drv-1/ppl-0.10.2/src'
diff --git a/pkgs/development/libraries/db/db-4.4.nix b/pkgs/development/libraries/db/db-4.4.nix
index 3e4965aceace..757b1f71405b 100644
--- a/pkgs/development/libraries/db/db-4.4.nix
+++ b/pkgs/development/libraries/db/db-4.4.nix
@@ -1,7 +1,5 @@
 { stdenv, fetchurl, ... } @ args:
 
-# CYGWINTODO
-
 import ./generic.nix (args // rec {
   version = "4.4.20";
   extraPatches = [ ./cygwin-4.4.patch ];
diff --git a/pkgs/development/libraries/db/db-4.5.nix b/pkgs/development/libraries/db/db-4.5.nix
index 11ca97479130..b1e4b2c47085 100644
--- a/pkgs/development/libraries/db/db-4.5.nix
+++ b/pkgs/development/libraries/db/db-4.5.nix
@@ -1,7 +1,5 @@
 { stdenv, fetchurl, ... } @ args:
 
-# CYGWINTODO
-
 import ./generic.nix (args // rec {
   version = "4.5.20";
   extraPatches = [ ./cygwin-4.5.patch ./register-race-fix.patch ];
diff --git a/pkgs/development/libraries/fltk/default.nix b/pkgs/development/libraries/fltk/default.nix
index 2f48b83d5f80..d51419f37540 100644
--- a/pkgs/development/libraries/fltk/default.nix
+++ b/pkgs/development/libraries/fltk/default.nix
@@ -15,8 +15,6 @@ composableDerivation.composableDerivation {} rec {
 
   buildInputs = [ pkgconfig ];
 
-  # CYGWINTODO
-
   flags =
     # this could be tidied up (?).. eg why does it require freeglut without glSupport?
     edf { name = "cygwin"; }  #         use the CygWin libraries default=no
diff --git a/pkgs/development/libraries/fltk/fltk13.nix b/pkgs/development/libraries/fltk/fltk13.nix
index c4048dc79df4..df89482536f0 100644
--- a/pkgs/development/libraries/fltk/fltk13.nix
+++ b/pkgs/development/libraries/fltk/fltk13.nix
@@ -24,8 +24,6 @@ composableDerivation.composableDerivation {} {
     automake autoconf libtool # only required because of patch
   ];
 
-  # CYGWINTODO
-
   flags =
     # this could be tidied up (?).. eg why does it require freeglut without glSupport?
     edf { name = "cygwin"; }  #         use the CygWin libraries default=no
diff --git a/pkgs/development/libraries/hwloc/default.nix b/pkgs/development/libraries/hwloc/default.nix
index cd0641b95f36..f5a3857ec28a 100644
--- a/pkgs/development/libraries/hwloc/default.nix
+++ b/pkgs/development/libraries/hwloc/default.nix
@@ -12,8 +12,6 @@ stdenv.mkDerivation rec {
   # XXX: libX11 is not directly needed, but needed as a propagated dep of Cairo.
   nativeBuildInputs = [ pkgconfig ];
 
-  # CYGWINTODO
-
   # Filter out `null' inputs.  This allows users to `.override' the
   # derivation and set optional dependencies to `null'.
   buildInputs = stdenv.lib.filter (x: x != null)
diff --git a/pkgs/development/libraries/librsync/default.nix b/pkgs/development/libraries/librsync/default.nix
index 4adbf2ae86eb..c5a7a7202e2c 100644
--- a/pkgs/development/libraries/librsync/default.nix
+++ b/pkgs/development/libraries/librsync/default.nix
@@ -11,8 +11,6 @@ stdenv.mkDerivation rec {
     sha256 = "0rc2pksdd0mhdvk8y1yix71rf19wdx1lb2ryrkhi7vcy240rvgvc";
   };
 
-  # CYGWINTODO
-
   buildInputs = [ autoreconfHook perl zlib bzip2 popt ];
 
   configureFlags = if stdenv.isCygwin then "--enable-static" else "--enable-shared";
diff --git a/pkgs/development/libraries/libunistring/default.nix b/pkgs/development/libraries/libunistring/default.nix
index 49634b2eb1bc..667d620c501c 100644
--- a/pkgs/development/libraries/libunistring/default.nix
+++ b/pkgs/development/libraries/libunistring/default.nix
@@ -55,8 +55,6 @@ stdenv.mkDerivation (rec {
 
 //
 
-  # CYGWINTODO
-
 # On Cygwin Libtool is unable to find `libiconv.dll' if there's no explicit
 # `-L/path/to/libiconv' argument on the linker's command line; and since it
 # can't find the dll, it will only create a static library.
diff --git a/pkgs/development/libraries/pcre/default.nix b/pkgs/development/libraries/pcre/default.nix
index 6b3be6f0bde0..71f0df40ec26 100644
--- a/pkgs/development/libraries/pcre/default.nix
+++ b/pkgs/development/libraries/pcre/default.nix
@@ -18,8 +18,6 @@ stdenv.mkDerivation rec {
     ${if !cplusplusSupport then "--disable-cpp" else ""}
   '';
 
-  # CYGWINTODO
-
   doCheck = with stdenv; !(isCygwin || isFreeBSD);
     # XXX: test failure on Cygwin
     # we are running out of stack on both freeBSDs on Hydra
diff --git a/pkgs/development/misc/windows-sdk/default.nix b/pkgs/development/misc/windows-sdk/default.nix
index 17cb1db1b621..2440f59622e9 100644
--- a/pkgs/development/misc/windows-sdk/default.nix
+++ b/pkgs/development/misc/windows-sdk/default.nix
@@ -1,7 +1,5 @@
 {stdenv, fetchurl, cabextract}:
 
-  # CYGWINTODO
-
 #assert stdenv.system == "i686-cygwin";
 
 stdenv.mkDerivation {
diff --git a/pkgs/development/tools/boomerang/default.nix b/pkgs/development/tools/boomerang/default.nix
index e079a0a0517d..a17529c28375 100644
--- a/pkgs/development/tools/boomerang/default.nix
+++ b/pkgs/development/tools/boomerang/default.nix
@@ -12,9 +12,6 @@ stdenv.mkDerivation rec {
 
   buildInputs = [ cmake expat ];
 
-  # CYGWINTODO: check patches
-
-
   postPatch = ''
     sed -i -e 's/-std=c++0x/-std=c++11 -fpermissive/' CMakeLists.txt
 
diff --git a/pkgs/development/tools/build-managers/cmake/default.nix b/pkgs/development/tools/build-managers/cmake/default.nix
index 62f65631613d..f8b2e65036c3 100644
--- a/pkgs/development/tools/build-managers/cmake/default.nix
+++ b/pkgs/development/tools/build-managers/cmake/default.nix
@@ -27,8 +27,6 @@ stdenv.mkDerivation rec {
 
   enableParallelBuilding = true;
 
-  # CYGWINTODO: check patches, they remove cygwin stuff
-
   patches =
     # Don't search in non-Nix locations such as /usr, but do search in
     # Nixpkgs' Glibc.
diff --git a/pkgs/development/tools/misc/autoconf/default.nix b/pkgs/development/tools/misc/autoconf/default.nix
index 07b5ee246ca1..472f437978bf 100644
--- a/pkgs/development/tools/misc/autoconf/default.nix
+++ b/pkgs/development/tools/misc/autoconf/default.nix
@@ -10,8 +10,6 @@ stdenv.mkDerivation rec {
 
   buildInputs = [ m4 perl ];
 
-  # CYGWINTODO
-
   # Work around a known issue in Cygwin.  See
   # http://thread.gmane.org/gmane.comp.sysutils.autoconf.bugs/6822 for
   # details.
diff --git a/pkgs/development/tools/misc/cflow/default.nix b/pkgs/development/tools/misc/cflow/default.nix
index c11d1e725a1b..c308c5c70199 100644
--- a/pkgs/development/tools/misc/cflow/default.nix
+++ b/pkgs/development/tools/misc/cflow/default.nix
@@ -14,8 +14,6 @@ stdenv.mkDerivation rec {
                 "$(cat ${stdenv.cc}/nix-support/orig-cc)/bin/cpp"
   '';
 
-  # CYGWINTODO
-
   buildInputs = [ gettext ] ++
     # We don't have Emacs/GTK/etc. on {Dar,Cyg}win.
     stdenv.lib.optional
diff --git a/pkgs/development/tools/misc/cgdb/default.nix b/pkgs/development/tools/misc/cgdb/default.nix
index 11459b8702fb..fa13b4d6ebb4 100644
--- a/pkgs/development/tools/misc/cgdb/default.nix
+++ b/pkgs/development/tools/misc/cgdb/default.nix
@@ -20,8 +20,6 @@ stdenv.mkDerivation rec {
 
     license = stdenv.lib.licenses.gpl2Plus;
 
-  # CYGWINTODO
-
     platforms = with stdenv.lib.platforms; linux ++ cygwin;
     maintainers = with stdenv.lib.maintainers; [ viric ];
   };
diff --git a/pkgs/development/tools/misc/gdb/default.nix b/pkgs/development/tools/misc/gdb/default.nix
index 7bc3dd839c55..16ab1f8e5dc4 100644
--- a/pkgs/development/tools/misc/gdb/default.nix
+++ b/pkgs/development/tools/misc/gdb/default.nix
@@ -50,9 +50,6 @@ stdenv.mkDerivation rec {
     + optionalString (target != null) " --target=${target.config}"
     + optionalString (elem stdenv.system platforms.cygwin) "  --without-python";
 
-  # CYGWINTODO
-
-
   crossAttrs = {
     # Do not add --with-python here to avoid cross building it.
     configureFlags =
diff --git a/pkgs/misc/emulators/ppsspp/default.nix b/pkgs/misc/emulators/ppsspp/default.nix
index fe56e2492a26..cd6f3725c04f 100644
--- a/pkgs/misc/emulators/ppsspp/default.nix
+++ b/pkgs/misc/emulators/ppsspp/default.nix
@@ -21,8 +21,6 @@ in stdenv.mkDerivation {
   configurePhase = "cd Qt && qmake PPSSPPQt.pro";
   installPhase = "mkdir -p $out/bin && cp ppsspp $out/bin";
 
-  # CYGWINTODO
-
   meta = with stdenv.lib; {
     homepage = "http://www.ppsspp.org/";
     description = "A PSP emulator, the Qt4 version";
@@ -30,4 +28,4 @@ in stdenv.mkDerivation {
     maintainers = [ maintainers.fuuzetsu ];
     platforms = platforms.linux ++ platforms.darwin ++ platforms.cygwin;
   };
-}
\ No newline at end of file
+}
diff --git a/pkgs/misc/freestyle/default.nix b/pkgs/misc/freestyle/default.nix
index 907f6253172d..bb3520e300ab 100644
--- a/pkgs/misc/freestyle/default.nix
+++ b/pkgs/misc/freestyle/default.nix
@@ -1,8 +1,6 @@
 { stdenv, fetchurl, qt4, libpng, lib3ds, freeglut, libXi, libQGLViewer
 , swig, python }:
 
-  # CYGWINTODO: see patches
-
 stdenv.mkDerivation {
   name = "freestyle-2.2.0";
 
diff --git a/pkgs/misc/screensavers/alock/default.nix b/pkgs/misc/screensavers/alock/default.nix
index bce5c447a204..9083a90f6f51 100644
--- a/pkgs/misc/screensavers/alock/default.nix
+++ b/pkgs/misc/screensavers/alock/default.nix
@@ -35,8 +35,6 @@ stdenv.mkDerivation rec {
       xscreensaver and never will. Its just for locking the current
       X session.
     '';
-  # CYGWINTODO
-
     platforms = with stdenv.lib.platforms; allBut cygwin;
     maintainers = [ stdenv.lib.maintainers.ftrvxmtrx ];
   };
diff --git a/pkgs/misc/screensavers/xscreensaver/default.nix b/pkgs/misc/screensavers/xscreensaver/default.nix
index 39e9e03a27f8..1d039e0a4402 100644
--- a/pkgs/misc/screensavers/xscreensaver/default.nix
+++ b/pkgs/misc/screensavers/xscreensaver/default.nix
@@ -41,8 +41,6 @@ stdenv.mkDerivation rec {
     homepage = "http://www.jwz.org/xscreensaver/";
     description = "A set of screensavers";
     maintainers = with stdenv.lib.maintainers; [ raskin urkud ];
-  # CYGWINTODO
-
     platforms = with stdenv.lib.platforms; allBut cygwin;
     inherit version;
     downloadPage = "http://www.jwz.org/xscreensaver/download.html";
diff --git a/pkgs/os-specific/windows/cygwin-setup/default.nix b/pkgs/os-specific/windows/cygwin-setup/default.nix
index bf069ae890f5..71b47c5a50f9 100644
--- a/pkgs/os-specific/windows/cygwin-setup/default.nix
+++ b/pkgs/os-specific/windows/cygwin-setup/default.nix
@@ -4,8 +4,6 @@
 
 with stdenv.lib;
 
-  # CYGWINTODO
-
 stdenv.mkDerivation rec {
   name = "cygwin-setup-${version}";
   version = "20131101";
diff --git a/pkgs/servers/http/myserver/default.nix b/pkgs/servers/http/myserver/default.nix
index 0d1ffbdb8124..3e1c94e79b4b 100644
--- a/pkgs/servers/http/myserver/default.nix
+++ b/pkgs/servers/http/myserver/default.nix
@@ -42,8 +42,6 @@ stdenv.mkDerivation rec {
 
     license = lib.licenses.gpl3Plus;
 
-  # CYGWINTODO
-
     # libevent fails to build on Cygwin and Guile has troubles on Darwin.
     platforms = lib.platforms.gnu;
 
diff --git a/pkgs/tools/compression/bzip2/default.nix b/pkgs/tools/compression/bzip2/default.nix
index 8a61d5fc12a1..74da91431a43 100644
--- a/pkgs/tools/compression/bzip2/default.nix
+++ b/pkgs/tools/compression/bzip2/default.nix
@@ -23,8 +23,6 @@ stdenv.mkDerivation {
     '';
   };
 
-  # CYGWINTODO
-
   sharedLibrary =
     !stdenv.isDarwin && !(stdenv ? isStatic) && stdenv.system != "i686-cygwin" && !linkStatic;
 
diff --git a/pkgs/tools/graphics/dcraw/default.nix b/pkgs/tools/graphics/dcraw/default.nix
index 9775f014e531..5dcac6a02159 100644
--- a/pkgs/tools/graphics/dcraw/default.nix
+++ b/pkgs/tools/graphics/dcraw/default.nix
@@ -23,9 +23,6 @@ stdenv.mkDerivation rec {
     homepage = http://www.cybercom.net/~dcoffin/dcraw/;
     description = "Decoder for many camera raw picture formats";
     license = stdenv.lib.licenses.free;
-
-  # CYGWINTODO
-
     platforms = with stdenv.lib.platforms; allBut cygwin;
     maintainers = [ stdenv.lib.maintainers.urkud ];
   };
diff --git a/pkgs/tools/misc/convmv/default.nix b/pkgs/tools/misc/convmv/default.nix
index 27f7bd62c723..7db7ebf96d6d 100644
--- a/pkgs/tools/misc/convmv/default.nix
+++ b/pkgs/tools/misc/convmv/default.nix
@@ -24,8 +24,6 @@ stdenv.mkDerivation rec {
 
   meta = with stdenv.lib; {
     description = "Converts filenames from one encoding to another";
-  # CYGWINTODO
-
     platforms = platforms.linux ++ platforms.freebsd ++ platforms.cygwin;
     maintainers = [ maintainers.urkud ];
   };
diff --git a/pkgs/tools/system/acct/default.nix b/pkgs/tools/system/acct/default.nix
index 1e0bcc389a2a..8eed7cb20a74 100644
--- a/pkgs/tools/system/acct/default.nix
+++ b/pkgs/tools/system/acct/default.nix
@@ -26,8 +26,6 @@ stdenv.mkDerivation rec {
 
     maintainers = with maintainers; [ pSub ];
 
-  # CYGWINTODO
-
     platforms = with platforms; allBut cygwin;
   };
 }
diff --git a/pkgs/tools/system/tree/default.nix b/pkgs/tools/system/tree/default.nix
index 7673e2a32315..02834b70d629 100644
--- a/pkgs/tools/system/tree/default.nix
+++ b/pkgs/tools/system/tree/default.nix
@@ -3,8 +3,6 @@
 let
   version = "1.7.0";
 
-  # CYGWINTODO
-
   # These settings are found in the Makefile, but there seems to be no
   # way to select one ore the other setting other than editing the file
   # manually, so we have to duplicate the know how here.
diff --git a/pkgs/tools/text/gawk/default.nix b/pkgs/tools/text/gawk/default.nix
index 5f6e07dec628..c6eb7ba11019 100644
--- a/pkgs/tools/text/gawk/default.nix
+++ b/pkgs/tools/text/gawk/default.nix
@@ -8,7 +8,6 @@ stdenv.mkDerivation rec {
     sha256 = "09d6pmx6h3i2glafm0jd1v1iyrs03vcyv2rkz12jisii3vlmbkz3";
   };
 
-  # CYGWINTODO
   doCheck = !stdenv.isCygwin; # XXX: `test-dup2' segfaults on Cygwin 6.1
 
   buildInputs = stdenv.lib.optional (stdenv.system != "x86_64-cygwin") libsigsegv
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index a882e003cd65..6db51e036ce5 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -4965,8 +4965,6 @@ let
 
   srecord = callPackage ../development/tools/misc/srecord { };
 
-  # CYGWINTODO
-
   windowssdk = (
     import ../development/misc/windows-sdk {
       inherit fetchurl stdenv cabextract;
@@ -9940,8 +9938,6 @@ let
     qt5 = null;
   };
 
-  # CYGWINTODO
-
   windows = rec {
     cygwinSetup = callPackage ../os-specific/windows/cygwin-setup { };
 
diff --git a/pkgs/top-level/release-small.nix b/pkgs/top-level/release-small.nix
index 1bf3037a93f0..7c3f516c4944 100644
--- a/pkgs/top-level/release-small.nix
+++ b/pkgs/top-level/release-small.nix
@@ -5,8 +5,6 @@
 , supportedSystems ? [ "x86_64-linux" "i686-linux" "x86_64-darwin" ]
 }:
 
-# CYGWINTODO: check whether cygwin excludes here are still current
-
 with import ./release-lib.nix { inherit supportedSystems; };
 
 {
diff --git a/pkgs/top-level/release.nix b/pkgs/top-level/release.nix
index cdb3558f71eb..b2f1fb152624 100644
--- a/pkgs/top-level/release.nix
+++ b/pkgs/top-level/release.nix
@@ -15,8 +15,6 @@
   supportedSystems ? [ "x86_64-linux" "i686-linux" "x86_64-darwin" ]
 }:
 
-# CYGWINTODO: check whether cygwin excludes here are still current
-
 with import ./release-lib.nix { inherit supportedSystems; };
 
 let
