From: "Florian Friesdorf" <flo@chaoflow.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/41] cygwin: flag cygwin specifics to be checked
Date: Tue, 26 May 2015 10:35:01 +0000
Message-ID: <8003.patch.4c86e4aca6dc@nixpkgs.nixlore.dev>
In-Reply-To: <8003@nixpkgs.nixlore.dev>
References: <8003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8003/commits/4c86e4aca6dc897735484509a492e82bd4d7cd61
X-GitHub-Login: garbas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/scripts/hydra_eval_check                   |  1 +
 pkgs/build-support/vm/windows/cygwin-iso/default.nix   |  2 ++
 pkgs/build-support/vm/windows/default.nix              |  2 ++
 pkgs/development/compilers/mit-scheme/default.nix      |  2 ++
 pkgs/development/compilers/strategoxt/0.17.nix         |  1 +
 pkgs/development/compilers/strategoxt/0.18.nix         |  1 +
 pkgs/development/compilers/visual-c++/default.nix      |  2 ++
 pkgs/development/compilers/visual-c++/test/default.nix |  2 ++
 pkgs/development/interpreters/perl/5.16/default.nix    |  2 ++
 pkgs/development/interpreters/python/2.6/default.nix   |  2 ++
 pkgs/development/interpreters/python/2.7/default.nix   |  2 ++
 pkgs/development/libraries/apr/default.nix             |  2 ++
 pkgs/development/libraries/buddy/default.nix           |  2 ++
 pkgs/development/libraries/cln/default.nix             |  2 ++
 pkgs/development/libraries/cloog-ppl/default.nix       |  2 ++
 pkgs/development/libraries/cloog/default.nix           |  2 ++
 pkgs/development/libraries/db/db-4.4.nix               |  2 ++
 pkgs/development/libraries/db/db-4.5.nix               |  2 ++
 pkgs/development/libraries/fltk/default.nix            |  2 ++
 pkgs/development/libraries/fltk/fltk13.nix             |  2 ++
 pkgs/development/libraries/gettext/default.nix         |  2 ++
 pkgs/development/libraries/hwloc/default.nix           |  2 ++
 pkgs/development/libraries/libiconv/default.nix        |  2 ++
 pkgs/development/libraries/librsync/default.nix        |  2 ++
 pkgs/development/libraries/libunistring/default.nix    |  2 ++
 pkgs/development/libraries/openssl/default.nix         |  2 ++
 pkgs/development/libraries/pcre/default.nix            |  2 ++
 pkgs/development/libraries/zlib/default.nix            |  2 ++
 pkgs/development/misc/windows-sdk/default.nix          |  2 ++
 pkgs/development/tools/boomerang/default.nix           |  3 +++
 .../development/tools/build-managers/cmake/default.nix |  2 ++
 pkgs/development/tools/misc/autoconf/default.nix       |  2 ++
 pkgs/development/tools/misc/cflow/default.nix          |  2 ++
 pkgs/development/tools/misc/cgdb/default.nix           |  2 ++
 pkgs/development/tools/misc/gdb/default.nix            |  3 +++
 pkgs/development/tools/misc/gnum4/default.nix          |  2 ++
 pkgs/misc/emulators/ppsspp/default.nix                 |  2 ++
 pkgs/misc/freestyle/default.nix                        |  2 ++
 pkgs/misc/screensavers/alock/default.nix               |  2 ++
 pkgs/misc/screensavers/xscreensaver/default.nix        |  2 ++
 pkgs/os-specific/windows/cygwin-setup/default.nix      |  2 ++
 pkgs/servers/http/myserver/default.nix                 |  2 ++
 pkgs/servers/sql/postgresql/9.2.x.nix                  |  1 +
 pkgs/stdenv/native/default.nix                         |  2 ++
 pkgs/tools/compression/bzip2/default.nix               |  2 ++
 pkgs/tools/graphics/dcraw/default.nix                  |  3 +++
 pkgs/tools/misc/convmv/default.nix                     |  2 ++
 pkgs/tools/misc/coreutils/default.nix                  |  2 ++
 pkgs/tools/system/acct/default.nix                     |  3 +++
 pkgs/tools/system/tree/default.nix                     |  2 ++
 pkgs/tools/text/gawk/default.nix                       |  1 +
 pkgs/top-level/all-packages.nix                        | 10 +++++++++-
 pkgs/top-level/release-lib.nix                         |  2 ++
 pkgs/top-level/release-small.nix                       |  2 ++
 pkgs/top-level/release.nix                             |  2 ++
 55 files changed, 116 insertions(+), 1 deletion(-)

diff --git a/maintainers/scripts/hydra_eval_check b/maintainers/scripts/hydra_eval_check
index e16a40455a31..c8e03424f320 100755
--- a/maintainers/scripts/hydra_eval_check
+++ b/maintainers/scripts/hydra_eval_check
@@ -6,6 +6,7 @@ hydra_eval_jobs \
   --argstr system i686-linux \
   --argstr system x86_64-darwin \
   --argstr system i686-cygwin \
+  --argstr system x86_64-cygwin \
   --argstr system i686-freebsd \
   --arg officialRelease false \
   --arg nixpkgs "{ outPath = builtins.storePath ./. ; rev = 1234; }" \
diff --git a/pkgs/build-support/vm/windows/cygwin-iso/default.nix b/pkgs/build-support/vm/windows/cygwin-iso/default.nix
index b560a850a306..b1165dc14043 100644
--- a/pkgs/build-support/vm/windows/cygwin-iso/default.nix
+++ b/pkgs/build-support/vm/windows/cygwin-iso/default.nix
@@ -2,6 +2,8 @@
 , arch ? "x86_64"
 }:
 
+  # CYGWINTODO
+
 { packages ? []
 , mirror ? "http://ftp.gwdg.de/pub/linux/sources.redhat.com/cygwin"
 , extraContents ? []
diff --git a/pkgs/build-support/vm/windows/default.nix b/pkgs/build-support/vm/windows/default.nix
index f9f1d75c70d6..42308f602fcc 100644
--- a/pkgs/build-support/vm/windows/default.nix
+++ b/pkgs/build-support/vm/windows/default.nix
@@ -1,5 +1,7 @@
 pkgs:
 
+  # CYGWINTODO
+
 let
   bootstrapper = import ./bootstrap.nix {
     inherit (pkgs) stdenv vmTools writeScript writeText runCommand makeInitrd;
diff --git a/pkgs/development/compilers/mit-scheme/default.nix b/pkgs/development/compilers/mit-scheme/default.nix
index 076f3c956750..b80060edb5b2 100644
--- a/pkgs/development/compilers/mit-scheme/default.nix
+++ b/pkgs/development/compilers/mit-scheme/default.nix
@@ -82,6 +82,8 @@ stdenv.mkDerivation {
 
     maintainers = [ ];
 
+    # CYGWINTODO
+
     # Build fails on Cygwin and Darwin:
     # <http://article.gmane.org/gmane.lisp.scheme.mit-scheme.devel/489>.
     platforms = platforms.gnu ++ platforms.freebsd;
diff --git a/pkgs/development/compilers/strategoxt/0.17.nix b/pkgs/development/compilers/strategoxt/0.17.nix
index d621cbf5f0c2..7b0e4281a89a 100644
--- a/pkgs/development/compilers/strategoxt/0.17.nix
+++ b/pkgs/development/compilers/strategoxt/0.17.nix
@@ -26,6 +26,7 @@ rec {
     };
   } // ( if stdenv.system == "i686-cygwin" then { CFLAGS = "-O2 -Wl,--stack=0x2300000"; } else {} ) ) ;
 
+  # CYGWINTODO
   
   strategoxt = stdenv.mkDerivation rec {
     name = "strategoxt-0.17";
diff --git a/pkgs/development/compilers/strategoxt/0.18.nix b/pkgs/development/compilers/strategoxt/0.18.nix
index 611586c5d932..d72c75ded6a8 100644
--- a/pkgs/development/compilers/strategoxt/0.18.nix
+++ b/pkgs/development/compilers/strategoxt/0.18.nix
@@ -25,6 +25,7 @@ rec {
     };
   } // ( if stdenv.system == "i686-cygwin" then { CFLAGS = "-O2 -Wl,--stack=0x2300000"; } else {} ) ) ;
 
+  # CYGWINTODO
   
   strategoxt = stdenv.mkDerivation rec {
     name = "strategoxt-1.8pre24429";
diff --git a/pkgs/development/compilers/visual-c++/default.nix b/pkgs/development/compilers/visual-c++/default.nix
index e111da6e7a19..8fe21b6d552f 100644
--- a/pkgs/development/compilers/visual-c++/default.nix
+++ b/pkgs/development/compilers/visual-c++/default.nix
@@ -1,5 +1,7 @@
 {stdenv, fetchurl, cabextract}:
 
+# CYGWINTODO
+
 assert stdenv.system == "i686-cygwin";
 
 stdenv.mkDerivation {
diff --git a/pkgs/development/compilers/visual-c++/test/default.nix b/pkgs/development/compilers/visual-c++/test/default.nix
index 9bb7d663d0eb..8a1ce6c85b51 100644
--- a/pkgs/development/compilers/visual-c++/test/default.nix
+++ b/pkgs/development/compilers/visual-c++/test/default.nix
@@ -1,5 +1,7 @@
 {stdenv, fetchurl, visualcpp, windowssdk}:
 
+# CYGWINTODO
+
 assert stdenv.system == "i686-cygwin";
 
 stdenv.mkDerivation {
diff --git a/pkgs/development/interpreters/perl/5.16/default.nix b/pkgs/development/interpreters/perl/5.16/default.nix
index 9ed3aa54f517..a4da9098277d 100644
--- a/pkgs/development/interpreters/perl/5.16/default.nix
+++ b/pkgs/development/interpreters/perl/5.16/default.nix
@@ -45,6 +45,8 @@ stdenv.mkDerivation rec {
 
   enableParallelBuilding = true;
 
+  # CYGWINTODO
+
   preConfigure =
     ''
       configureFlags="$configureFlags -Dprefix=$out -Dman1dir=$out/share/man/man1 -Dman3dir=$out/share/man/man3"
diff --git a/pkgs/development/interpreters/python/2.6/default.nix b/pkgs/development/interpreters/python/2.6/default.nix
index 29e3ecd20b1f..6d8149f7ad15 100644
--- a/pkgs/development/interpreters/python/2.6/default.nix
+++ b/pkgs/development/interpreters/python/2.6/default.nix
@@ -29,6 +29,8 @@ let
       ./python2.6-fix-parallel-make.patch
     ];
     
+  # CYGWINTODO
+
   preConfigure = ''
       # Purity.
       for i in /usr /sw /opt /pkg; do
diff --git a/pkgs/development/interpreters/python/2.7/default.nix b/pkgs/development/interpreters/python/2.7/default.nix
index 2b9e3c3736ba..3b0e44f3da5f 100644
--- a/pkgs/development/interpreters/python/2.7/default.nix
+++ b/pkgs/development/interpreters/python/2.7/default.nix
@@ -40,6 +40,8 @@ let
       # if DETERMINISTIC_BUILD env var is set
       ./deterministic-build.patch
     ];
+    
+  # CYGWINTODO
 
   preConfigure = ''
       # Purity.
diff --git a/pkgs/development/libraries/apr/default.nix b/pkgs/development/libraries/apr/default.nix
index 08fd1fe4d5f3..610dd3741e34 100644
--- a/pkgs/development/libraries/apr/default.nix
+++ b/pkgs/development/libraries/apr/default.nix
@@ -10,6 +10,8 @@ stdenv.mkDerivation rec {
 
   patches = stdenv.lib.optionals stdenv.isDarwin [ ./is-this-a-compiler-bug.patch ];
 
+  # CYGWINTODO
+
   configureFlags =
     # Including the Windows headers breaks unistd.h.
     # Based on ftp://sourceware.org/pub/cygwin/release/libapr1/libapr1-1.3.8-2-src.tar.bz2
diff --git a/pkgs/development/libraries/buddy/default.nix b/pkgs/development/libraries/buddy/default.nix
index d23b2f27c078..9323a3353b83 100644
--- a/pkgs/development/libraries/buddy/default.nix
+++ b/pkgs/development/libraries/buddy/default.nix
@@ -18,6 +18,8 @@ stdenv.mkDerivation rec {
     description = "binary decision diagram package";
     license = "as-is";
 
+  # CYGWINTODO
+
     platforms = with stdenv.lib.platforms; allBut cygwin;
     maintainers = [ stdenv.lib.maintainers.simons ];
   };
diff --git a/pkgs/development/libraries/cln/default.nix b/pkgs/development/libraries/cln/default.nix
index 982deb29ea8c..09863ebeddbe 100644
--- a/pkgs/development/libraries/cln/default.nix
+++ b/pkgs/development/libraries/cln/default.nix
@@ -10,6 +10,8 @@ stdenv.mkDerivation rec {
 
   buildInputs = [ gmp ];
 
+  # CYGWINTODO
+
   meta = {
     description = "C/C++ library for numbers, a part of GiNaC";
     homepage = http://www.ginac.de/CLN/;
diff --git a/pkgs/development/libraries/cloog-ppl/default.nix b/pkgs/development/libraries/cloog-ppl/default.nix
index 6f730d4821e2..a41cc26f12eb 100644
--- a/pkgs/development/libraries/cloog-ppl/default.nix
+++ b/pkgs/development/libraries/cloog-ppl/default.nix
@@ -55,6 +55,8 @@ stdenv.mkDerivation rec {
 
     maintainers = [ ];
 
+  # CYGWINTODO
+
     /* Leads to an ICE on Cygwin:
 
        make[3]: Entering directory `/tmp/nix-build-9q5gw5m37q5l4f0kjfv9ar8fsc9plk27-ppl-0.10.2.drv-1/ppl-0.10.2/src'
diff --git a/pkgs/development/libraries/cloog/default.nix b/pkgs/development/libraries/cloog/default.nix
index 629cdba1fd4c..bcada615d2fc 100644
--- a/pkgs/development/libraries/cloog/default.nix
+++ b/pkgs/development/libraries/cloog/default.nix
@@ -42,6 +42,8 @@ stdenv.mkDerivation rec {
 
     maintainers = [ stdenv.lib.maintainers.shlevy ];
 
+  # CYGWINTODO
+
     /* Leads to an ICE on Cygwin:
 
        make[3]: Entering directory `/tmp/nix-build-9q5gw5m37q5l4f0kjfv9ar8fsc9plk27-ppl-0.10.2.drv-1/ppl-0.10.2/src'
diff --git a/pkgs/development/libraries/db/db-4.4.nix b/pkgs/development/libraries/db/db-4.4.nix
index 757b1f71405b..3e4965aceace 100644
--- a/pkgs/development/libraries/db/db-4.4.nix
+++ b/pkgs/development/libraries/db/db-4.4.nix
@@ -1,5 +1,7 @@
 { stdenv, fetchurl, ... } @ args:
 
+# CYGWINTODO
+
 import ./generic.nix (args // rec {
   version = "4.4.20";
   extraPatches = [ ./cygwin-4.4.patch ];
diff --git a/pkgs/development/libraries/db/db-4.5.nix b/pkgs/development/libraries/db/db-4.5.nix
index b1e4b2c47085..11ca97479130 100644
--- a/pkgs/development/libraries/db/db-4.5.nix
+++ b/pkgs/development/libraries/db/db-4.5.nix
@@ -1,5 +1,7 @@
 { stdenv, fetchurl, ... } @ args:
 
+# CYGWINTODO
+
 import ./generic.nix (args // rec {
   version = "4.5.20";
   extraPatches = [ ./cygwin-4.5.patch ./register-race-fix.patch ];
diff --git a/pkgs/development/libraries/fltk/default.nix b/pkgs/development/libraries/fltk/default.nix
index d51419f37540..2f48b83d5f80 100644
--- a/pkgs/development/libraries/fltk/default.nix
+++ b/pkgs/development/libraries/fltk/default.nix
@@ -15,6 +15,8 @@ composableDerivation.composableDerivation {} rec {
 
   buildInputs = [ pkgconfig ];
 
+  # CYGWINTODO
+
   flags =
     # this could be tidied up (?).. eg why does it require freeglut without glSupport?
     edf { name = "cygwin"; }  #         use the CygWin libraries default=no
diff --git a/pkgs/development/libraries/fltk/fltk13.nix b/pkgs/development/libraries/fltk/fltk13.nix
index df89482536f0..c4048dc79df4 100644
--- a/pkgs/development/libraries/fltk/fltk13.nix
+++ b/pkgs/development/libraries/fltk/fltk13.nix
@@ -24,6 +24,8 @@ composableDerivation.composableDerivation {} {
     automake autoconf libtool # only required because of patch
   ];
 
+  # CYGWINTODO
+
   flags =
     # this could be tidied up (?).. eg why does it require freeglut without glSupport?
     edf { name = "cygwin"; }  #         use the CygWin libraries default=no
diff --git a/pkgs/development/libraries/gettext/default.nix b/pkgs/development/libraries/gettext/default.nix
index 8f6277ca2e94..da620a9f31e6 100644
--- a/pkgs/development/libraries/gettext/default.nix
+++ b/pkgs/development/libraries/gettext/default.nix
@@ -10,6 +10,8 @@ stdenv.mkDerivation (rec {
 
   LDFLAGS = if stdenv.isSunOS then "-lm -lmd -lmp -luutil -lnvpair -lnsl -lidmap -lavl -lsec" else "";
 
+  # CYGWINTODO
+
   configureFlags = [ "--disable-csharp" "--with-xz" ]
      ++ (stdenv.lib.optionals stdenv.isCygwin
           [ # We have a static libiconv, so we can only build the static lib.
diff --git a/pkgs/development/libraries/hwloc/default.nix b/pkgs/development/libraries/hwloc/default.nix
index f5a3857ec28a..cd0641b95f36 100644
--- a/pkgs/development/libraries/hwloc/default.nix
+++ b/pkgs/development/libraries/hwloc/default.nix
@@ -12,6 +12,8 @@ stdenv.mkDerivation rec {
   # XXX: libX11 is not directly needed, but needed as a propagated dep of Cairo.
   nativeBuildInputs = [ pkgconfig ];
 
+  # CYGWINTODO
+
   # Filter out `null' inputs.  This allows users to `.override' the
   # derivation and set optional dependencies to `null'.
   buildInputs = stdenv.lib.filter (x: x != null)
diff --git a/pkgs/development/libraries/libiconv/default.nix b/pkgs/development/libraries/libiconv/default.nix
index 9e65e63ffdb8..512b045b5e85 100644
--- a/pkgs/development/libraries/libiconv/default.nix
+++ b/pkgs/development/libraries/libiconv/default.nix
@@ -10,6 +10,8 @@ stdenv.mkDerivation rec {
     sha256 = "04q6lgl3kglmmhw59igq1n7v3rp1rpkypl366cy1k1yn2znlvckj";
   };
 
+  # CYGWINTODO
+
   # On Cygwin, Libtool produces a `.dll.a', which is not a "real" DLL
   # (Windows' linker would need to be used somehow to produce an actual
   # DLL.)  Thus, build the static library too, and this is what Gettext
diff --git a/pkgs/development/libraries/librsync/default.nix b/pkgs/development/libraries/librsync/default.nix
index c5a7a7202e2c..4adbf2ae86eb 100644
--- a/pkgs/development/libraries/librsync/default.nix
+++ b/pkgs/development/libraries/librsync/default.nix
@@ -11,6 +11,8 @@ stdenv.mkDerivation rec {
     sha256 = "0rc2pksdd0mhdvk8y1yix71rf19wdx1lb2ryrkhi7vcy240rvgvc";
   };
 
+  # CYGWINTODO
+
   buildInputs = [ autoreconfHook perl zlib bzip2 popt ];
 
   configureFlags = if stdenv.isCygwin then "--enable-static" else "--enable-shared";
diff --git a/pkgs/development/libraries/libunistring/default.nix b/pkgs/development/libraries/libunistring/default.nix
index 667d620c501c..49634b2eb1bc 100644
--- a/pkgs/development/libraries/libunistring/default.nix
+++ b/pkgs/development/libraries/libunistring/default.nix
@@ -55,6 +55,8 @@ stdenv.mkDerivation (rec {
 
 //
 
+  # CYGWINTODO
+
 # On Cygwin Libtool is unable to find `libiconv.dll' if there's no explicit
 # `-L/path/to/libiconv' argument on the linker's command line; and since it
 # can't find the dll, it will only create a static library.
diff --git a/pkgs/development/libraries/openssl/default.nix b/pkgs/development/libraries/openssl/default.nix
index 7255e91f282d..42c67bf514e3 100644
--- a/pkgs/development/libraries/openssl/default.nix
+++ b/pkgs/development/libraries/openssl/default.nix
@@ -65,6 +65,8 @@ stdenv.mkDerivation {
     stdenv.lib.optionalString withCryptodev " -DHAVE_CRYPTODEV -DUSE_CRYPTODEV_DIGESTS" +
     stdenv.lib.optionalString (stdenv.system == "x86_64-cygwin") " no-asm";
 
+  # CYGWINTODO
+
   preBuild = stdenv.lib.optionalString (stdenv.system == "x86_64-cygwin") ''
     sed -i -e "s|-march=i486|-march=x86-64|g" Makefile
   '';
diff --git a/pkgs/development/libraries/pcre/default.nix b/pkgs/development/libraries/pcre/default.nix
index 71f0df40ec26..6b3be6f0bde0 100644
--- a/pkgs/development/libraries/pcre/default.nix
+++ b/pkgs/development/libraries/pcre/default.nix
@@ -18,6 +18,8 @@ stdenv.mkDerivation rec {
     ${if !cplusplusSupport then "--disable-cpp" else ""}
   '';
 
+  # CYGWINTODO
+
   doCheck = with stdenv; !(isCygwin || isFreeBSD);
     # XXX: test failure on Cygwin
     # we are running out of stack on both freeBSDs on Hydra
diff --git a/pkgs/development/libraries/zlib/default.nix b/pkgs/development/libraries/zlib/default.nix
index 162bae54d377..eda1f42e0d07 100644
--- a/pkgs/development/libraries/zlib/default.nix
+++ b/pkgs/development/libraries/zlib/default.nix
@@ -40,6 +40,8 @@ stdenv.mkDerivation (rec {
     makeFlags = [ "RANLIB=${stdenv.cross.config}-ranlib" ];
   };
 
+  # CYGWINTODO
+
   # zlib doesn't like the automatic --disable-shared from the Cygwin stdenv.
   cygwinConfigureEnableShared = true;
 
diff --git a/pkgs/development/misc/windows-sdk/default.nix b/pkgs/development/misc/windows-sdk/default.nix
index 2440f59622e9..17cb1db1b621 100644
--- a/pkgs/development/misc/windows-sdk/default.nix
+++ b/pkgs/development/misc/windows-sdk/default.nix
@@ -1,5 +1,7 @@
 {stdenv, fetchurl, cabextract}:
 
+  # CYGWINTODO
+
 #assert stdenv.system == "i686-cygwin";
 
 stdenv.mkDerivation {
diff --git a/pkgs/development/tools/boomerang/default.nix b/pkgs/development/tools/boomerang/default.nix
index a17529c28375..e079a0a0517d 100644
--- a/pkgs/development/tools/boomerang/default.nix
+++ b/pkgs/development/tools/boomerang/default.nix
@@ -12,6 +12,9 @@ stdenv.mkDerivation rec {
 
   buildInputs = [ cmake expat ];
 
+  # CYGWINTODO: check patches
+
+
   postPatch = ''
     sed -i -e 's/-std=c++0x/-std=c++11 -fpermissive/' CMakeLists.txt
 
diff --git a/pkgs/development/tools/build-managers/cmake/default.nix b/pkgs/development/tools/build-managers/cmake/default.nix
index 45bdeece45e7..289d1ebd7f1f 100644
--- a/pkgs/development/tools/build-managers/cmake/default.nix
+++ b/pkgs/development/tools/build-managers/cmake/default.nix
@@ -27,6 +27,8 @@ stdenv.mkDerivation rec {
 
   enableParallelBuilding = true;
 
+  # CYGWINTODO: check patches, they remove cygwin stuff
+
   patches =
     # Don't search in non-Nix locations such as /usr, but do search in
     # Nixpkgs' Glibc.
diff --git a/pkgs/development/tools/misc/autoconf/default.nix b/pkgs/development/tools/misc/autoconf/default.nix
index 472f437978bf..07b5ee246ca1 100644
--- a/pkgs/development/tools/misc/autoconf/default.nix
+++ b/pkgs/development/tools/misc/autoconf/default.nix
@@ -10,6 +10,8 @@ stdenv.mkDerivation rec {
 
   buildInputs = [ m4 perl ];
 
+  # CYGWINTODO
+
   # Work around a known issue in Cygwin.  See
   # http://thread.gmane.org/gmane.comp.sysutils.autoconf.bugs/6822 for
   # details.
diff --git a/pkgs/development/tools/misc/cflow/default.nix b/pkgs/development/tools/misc/cflow/default.nix
index c308c5c70199..c11d1e725a1b 100644
--- a/pkgs/development/tools/misc/cflow/default.nix
+++ b/pkgs/development/tools/misc/cflow/default.nix
@@ -14,6 +14,8 @@ stdenv.mkDerivation rec {
                 "$(cat ${stdenv.cc}/nix-support/orig-cc)/bin/cpp"
   '';
 
+  # CYGWINTODO
+
   buildInputs = [ gettext ] ++
     # We don't have Emacs/GTK/etc. on {Dar,Cyg}win.
     stdenv.lib.optional
diff --git a/pkgs/development/tools/misc/cgdb/default.nix b/pkgs/development/tools/misc/cgdb/default.nix
index fa13b4d6ebb4..11459b8702fb 100644
--- a/pkgs/development/tools/misc/cgdb/default.nix
+++ b/pkgs/development/tools/misc/cgdb/default.nix
@@ -20,6 +20,8 @@ stdenv.mkDerivation rec {
 
     license = stdenv.lib.licenses.gpl2Plus;
 
+  # CYGWINTODO
+
     platforms = with stdenv.lib.platforms; linux ++ cygwin;
     maintainers = with stdenv.lib.maintainers; [ viric ];
   };
diff --git a/pkgs/development/tools/misc/gdb/default.nix b/pkgs/development/tools/misc/gdb/default.nix
index 16ab1f8e5dc4..7bc3dd839c55 100644
--- a/pkgs/development/tools/misc/gdb/default.nix
+++ b/pkgs/development/tools/misc/gdb/default.nix
@@ -50,6 +50,9 @@ stdenv.mkDerivation rec {
     + optionalString (target != null) " --target=${target.config}"
     + optionalString (elem stdenv.system platforms.cygwin) "  --without-python";
 
+  # CYGWINTODO
+
+
   crossAttrs = {
     # Do not add --with-python here to avoid cross building it.
     configureFlags =
diff --git a/pkgs/development/tools/misc/gnum4/default.nix b/pkgs/development/tools/misc/gnum4/default.nix
index 67688254a407..193ca379d089 100644
--- a/pkgs/development/tools/misc/gnum4/default.nix
+++ b/pkgs/development/tools/misc/gnum4/default.nix
@@ -8,6 +8,8 @@ stdenv.mkDerivation rec {
     sha256 = "0w0da1chh12mczxa5lnwzjk9czi3dq6gnnndbpa6w4rj76b1yklf";
   };
 
+  # CYGWINTODO
+
   doCheck = !stdenv.isDarwin
     && !stdenv.isCygwin                    # XXX: `test-dup2' fails on Cygwin
     && !stdenv.isSunOS;                    # XXX: `test-setlocale2.sh' fails
diff --git a/pkgs/misc/emulators/ppsspp/default.nix b/pkgs/misc/emulators/ppsspp/default.nix
index 732500be0fcf..fe56e2492a26 100644
--- a/pkgs/misc/emulators/ppsspp/default.nix
+++ b/pkgs/misc/emulators/ppsspp/default.nix
@@ -21,6 +21,8 @@ in stdenv.mkDerivation {
   configurePhase = "cd Qt && qmake PPSSPPQt.pro";
   installPhase = "mkdir -p $out/bin && cp ppsspp $out/bin";
 
+  # CYGWINTODO
+
   meta = with stdenv.lib; {
     homepage = "http://www.ppsspp.org/";
     description = "A PSP emulator, the Qt4 version";
diff --git a/pkgs/misc/freestyle/default.nix b/pkgs/misc/freestyle/default.nix
index bb3520e300ab..907f6253172d 100644
--- a/pkgs/misc/freestyle/default.nix
+++ b/pkgs/misc/freestyle/default.nix
@@ -1,6 +1,8 @@
 { stdenv, fetchurl, qt4, libpng, lib3ds, freeglut, libXi, libQGLViewer
 , swig, python }:
 
+  # CYGWINTODO: see patches
+
 stdenv.mkDerivation {
   name = "freestyle-2.2.0";
 
diff --git a/pkgs/misc/screensavers/alock/default.nix b/pkgs/misc/screensavers/alock/default.nix
index 9083a90f6f51..bce5c447a204 100644
--- a/pkgs/misc/screensavers/alock/default.nix
+++ b/pkgs/misc/screensavers/alock/default.nix
@@ -35,6 +35,8 @@ stdenv.mkDerivation rec {
       xscreensaver and never will. Its just for locking the current
       X session.
     '';
+  # CYGWINTODO
+
     platforms = with stdenv.lib.platforms; allBut cygwin;
     maintainers = [ stdenv.lib.maintainers.ftrvxmtrx ];
   };
diff --git a/pkgs/misc/screensavers/xscreensaver/default.nix b/pkgs/misc/screensavers/xscreensaver/default.nix
index 1d039e0a4402..39e9e03a27f8 100644
--- a/pkgs/misc/screensavers/xscreensaver/default.nix
+++ b/pkgs/misc/screensavers/xscreensaver/default.nix
@@ -41,6 +41,8 @@ stdenv.mkDerivation rec {
     homepage = "http://www.jwz.org/xscreensaver/";
     description = "A set of screensavers";
     maintainers = with stdenv.lib.maintainers; [ raskin urkud ];
+  # CYGWINTODO
+
     platforms = with stdenv.lib.platforms; allBut cygwin;
     inherit version;
     downloadPage = "http://www.jwz.org/xscreensaver/download.html";
diff --git a/pkgs/os-specific/windows/cygwin-setup/default.nix b/pkgs/os-specific/windows/cygwin-setup/default.nix
index 71b47c5a50f9..bf069ae890f5 100644
--- a/pkgs/os-specific/windows/cygwin-setup/default.nix
+++ b/pkgs/os-specific/windows/cygwin-setup/default.nix
@@ -4,6 +4,8 @@
 
 with stdenv.lib;
 
+  # CYGWINTODO
+
 stdenv.mkDerivation rec {
   name = "cygwin-setup-${version}";
   version = "20131101";
diff --git a/pkgs/servers/http/myserver/default.nix b/pkgs/servers/http/myserver/default.nix
index 3e1c94e79b4b..0d1ffbdb8124 100644
--- a/pkgs/servers/http/myserver/default.nix
+++ b/pkgs/servers/http/myserver/default.nix
@@ -42,6 +42,8 @@ stdenv.mkDerivation rec {
 
     license = lib.licenses.gpl3Plus;
 
+  # CYGWINTODO
+
     # libevent fails to build on Cygwin and Guile has troubles on Darwin.
     platforms = lib.platforms.gnu;
 
diff --git a/pkgs/servers/sql/postgresql/9.2.x.nix b/pkgs/servers/sql/postgresql/9.2.x.nix
index 9517b4e803cc..55610d0d901f 100644
--- a/pkgs/servers/sql/postgresql/9.2.x.nix
+++ b/pkgs/servers/sql/postgresql/9.2.x.nix
@@ -8,4 +8,5 @@ callPackage ./generic.nix (args // rec {
     url = "mirror://postgresql/source/v${version}/postgresql-${version}.tar.bz2";
     sha256 = "1k5i73ninqyz76zzpi06ajj5qawf30zwr16x8wrgq6swzvsgbck5";
   };
+
 })
diff --git a/pkgs/stdenv/native/default.nix b/pkgs/stdenv/native/default.nix
index 935af7d4c36b..00d7eaa08974 100644
--- a/pkgs/stdenv/native/default.nix
+++ b/pkgs/stdenv/native/default.nix
@@ -52,6 +52,8 @@ rec {
     shopt -s expand_aliases
   '';
 
+  # CYGWINTODO
+
   prehookCygwin = ''
     ${prehookBase}
 
diff --git a/pkgs/tools/compression/bzip2/default.nix b/pkgs/tools/compression/bzip2/default.nix
index 74da91431a43..8a61d5fc12a1 100644
--- a/pkgs/tools/compression/bzip2/default.nix
+++ b/pkgs/tools/compression/bzip2/default.nix
@@ -23,6 +23,8 @@ stdenv.mkDerivation {
     '';
   };
 
+  # CYGWINTODO
+
   sharedLibrary =
     !stdenv.isDarwin && !(stdenv ? isStatic) && stdenv.system != "i686-cygwin" && !linkStatic;
 
diff --git a/pkgs/tools/graphics/dcraw/default.nix b/pkgs/tools/graphics/dcraw/default.nix
index 5dcac6a02159..9775f014e531 100644
--- a/pkgs/tools/graphics/dcraw/default.nix
+++ b/pkgs/tools/graphics/dcraw/default.nix
@@ -23,6 +23,9 @@ stdenv.mkDerivation rec {
     homepage = http://www.cybercom.net/~dcoffin/dcraw/;
     description = "Decoder for many camera raw picture formats";
     license = stdenv.lib.licenses.free;
+
+  # CYGWINTODO
+
     platforms = with stdenv.lib.platforms; allBut cygwin;
     maintainers = [ stdenv.lib.maintainers.urkud ];
   };
diff --git a/pkgs/tools/misc/convmv/default.nix b/pkgs/tools/misc/convmv/default.nix
index 7db7ebf96d6d..27f7bd62c723 100644
--- a/pkgs/tools/misc/convmv/default.nix
+++ b/pkgs/tools/misc/convmv/default.nix
@@ -24,6 +24,8 @@ stdenv.mkDerivation rec {
 
   meta = with stdenv.lib; {
     description = "Converts filenames from one encoding to another";
+  # CYGWINTODO
+
     platforms = platforms.linux ++ platforms.freebsd ++ platforms.cygwin;
     maintainers = [ maintainers.urkud ];
   };
diff --git a/pkgs/tools/misc/coreutils/default.nix b/pkgs/tools/misc/coreutils/default.nix
index 1dc5bfaccfb3..aee489048eaa 100644
--- a/pkgs/tools/misc/coreutils/default.nix
+++ b/pkgs/tools/misc/coreutils/default.nix
@@ -55,6 +55,8 @@ let
       doCheck = false;
     };
 
+  # CYGWINTODO
+
     # The tests are known broken on Cygwin
     # (http://thread.gmane.org/gmane.comp.gnu.core-utils.bugs/19025),
     # Darwin (http://thread.gmane.org/gmane.comp.gnu.core-utils.bugs/19351),
diff --git a/pkgs/tools/system/acct/default.nix b/pkgs/tools/system/acct/default.nix
index c99d20d7953e..1e0bcc389a2a 100644
--- a/pkgs/tools/system/acct/default.nix
+++ b/pkgs/tools/system/acct/default.nix
@@ -25,6 +25,9 @@ stdenv.mkDerivation rec {
     homepage = http://www.gnu.org/software/acct/;
 
     maintainers = with maintainers; [ pSub ];
+
+  # CYGWINTODO
+
     platforms = with platforms; allBut cygwin;
   };
 }
diff --git a/pkgs/tools/system/tree/default.nix b/pkgs/tools/system/tree/default.nix
index 02834b70d629..7673e2a32315 100644
--- a/pkgs/tools/system/tree/default.nix
+++ b/pkgs/tools/system/tree/default.nix
@@ -3,6 +3,8 @@
 let
   version = "1.7.0";
 
+  # CYGWINTODO
+
   # These settings are found in the Makefile, but there seems to be no
   # way to select one ore the other setting other than editing the file
   # manually, so we have to duplicate the know how here.
diff --git a/pkgs/tools/text/gawk/default.nix b/pkgs/tools/text/gawk/default.nix
index 35e0b6d927b2..5ff01c8c02fe 100644
--- a/pkgs/tools/text/gawk/default.nix
+++ b/pkgs/tools/text/gawk/default.nix
@@ -8,6 +8,7 @@ stdenv.mkDerivation rec {
     sha256 = "09d6pmx6h3i2glafm0jd1v1iyrs03vcyv2rkz12jisii3vlmbkz3";
   };
 
+  # CYGWINTODO
   doCheck = !stdenv.isCygwin; # XXX: `test-dup2' segfaults on Cygwin 6.1
 
   buildInputs = [ libsigsegv ]
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 234593906acb..ae0073df9a44 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -4738,6 +4738,8 @@ let
     fetchurl = fetchurlBoot;
   };
 
+  # CYGWINTODO
+
   perl = if system != "i686-cygwin" then perl520 else sysPerl;
 
   php = php56;
@@ -4967,6 +4969,8 @@ let
 
   srecord = callPackage ../development/tools/misc/srecord { };
 
+  # CYGWINTODO
+
   windowssdk = (
     import ../development/misc/windows-sdk {
       inherit fetchurl stdenv cabextract;
@@ -7333,7 +7337,9 @@ let
 
   nanomsg = callPackage ../development/libraries/nanomsg { };
 
-  ncurses = callPackage ../development/libraries/ncurses { };
+  ncurses = callPackage ../development/libraries/ncurses {
+    unicode = system != "i686-cygwin";
+  };
 
   neon = callPackage ../development/libraries/neon {
     compressionSupport = true;
@@ -9938,6 +9944,8 @@ let
     qt5 = null;
   };
 
+  # CYGWINTODO
+
   windows = rec {
     cygwinSetup = callPackage ../os-specific/windows/cygwin-setup { };
 
diff --git a/pkgs/top-level/release-lib.nix b/pkgs/top-level/release-lib.nix
index 1f324de8544e..2f272ced4af0 100644
--- a/pkgs/top-level/release-lib.nix
+++ b/pkgs/top-level/release-lib.nix
@@ -22,6 +22,7 @@ rec {
     else if system == "x86_64-freebsd" then pkgs_x86_64_freebsd
     else if system == "i686-freebsd" then pkgs_i686_freebsd
     else if system == "i686-cygwin" then pkgs_i686_cygwin
+    else if system == "x86_64-cygwin" then pkgs_x86_64_cygwin
     else abort "unsupported system type: ${system}";
 
   pkgs_x86_64_linux = allPackages { system = "x86_64-linux"; };
@@ -30,6 +31,7 @@ rec {
   pkgs_x86_64_freebsd = allPackages { system = "x86_64-freebsd"; };
   pkgs_i686_freebsd = allPackages { system = "i686-freebsd"; };
   pkgs_i686_cygwin = allPackages { system = "i686-cygwin"; };
+  pkgs_x86_64_cygwin = allPackages { system = "x86_64-cygwin"; };
 
 
   /* The working or failing mails for cross builds will be sent only to
diff --git a/pkgs/top-level/release-small.nix b/pkgs/top-level/release-small.nix
index 7c3f516c4944..1bf3037a93f0 100644
--- a/pkgs/top-level/release-small.nix
+++ b/pkgs/top-level/release-small.nix
@@ -5,6 +5,8 @@
 , supportedSystems ? [ "x86_64-linux" "i686-linux" "x86_64-darwin" ]
 }:
 
+# CYGWINTODO: check whether cygwin excludes here are still current
+
 with import ./release-lib.nix { inherit supportedSystems; };
 
 {
diff --git a/pkgs/top-level/release.nix b/pkgs/top-level/release.nix
index b2f1fb152624..cdb3558f71eb 100644
--- a/pkgs/top-level/release.nix
+++ b/pkgs/top-level/release.nix
@@ -15,6 +15,8 @@
   supportedSystems ? [ "x86_64-linux" "i686-linux" "x86_64-darwin" ]
 }:
 
+# CYGWINTODO: check whether cygwin excludes here are still current
+
 with import ./release-lib.nix { inherit supportedSystems; };
 
 let
