From: =?utf-8?q?Niklas_Hamb=C3=BCchen?= <mail@nh2.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/7] ghc: Add `enableDwarf` flag, off by default.
Date: Sat, 15 Dec 2018 18:27:52 +0000
Message-ID: <52255.patch.1a6d8496353a@nixpkgs.nixlore.dev>
In-Reply-To: <52255@nixpkgs.nixlore.dev>
References: <52255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52255/commits/1a6d8496353ad5f15ec27943f409300041390d87
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This allows our GHCs to build programs with DWARF
debug information when `-g` is passed, see
https://ghc.haskell.org/trac/ghc/wiki/DWARF.

This can make debugging of many Haskell bugs and
performance issue significantly easier.

When enabled, it is expected to increase the size of
GHC and Haskell libraries, as debugging symbols are
added to the object files.
The size of the eventual Haskell binaries that are not
explicitly built with `ghc -g` should remain
unaffected when the standard statish linking is used
(that links Haskell libraries statically, and system
libraries dynamically, which is nixpkgs' default).
---
 pkgs/development/compilers/ghc/8.2.2.nix      | 17 ++++++++
 pkgs/development/compilers/ghc/8.4.4.nix      | 17 ++++++++
 pkgs/development/compilers/ghc/8.6.1.nix      | 19 ++++++++-
 pkgs/development/compilers/ghc/8.6.2.nix      | 19 ++++++++-
 pkgs/development/compilers/ghc/8.6.3.nix      | 19 ++++++++-
 ...-for-enable-dwarf-unwind-fixed-comma.patch | 41 +++++++++++++++++++
 pkgs/development/compilers/ghc/head.nix       | 13 ++++++
 7 files changed, 142 insertions(+), 3 deletions(-)
 create mode 100644 pkgs/development/compilers/ghc/ghc-Require-libdw-for-enable-dwarf-unwind-fixed-comma.patch

diff --git a/pkgs/development/compilers/ghc/8.2.2.nix b/pkgs/development/compilers/ghc/8.2.2.nix
index 3e355dc302d6..37fed823e5fb 100644
--- a/pkgs/development/compilers/ghc/8.2.2.nix
+++ b/pkgs/development/compilers/ghc/8.2.2.nix
@@ -3,6 +3,7 @@
 # build-tools
 , bootPkgs
 , autoconf, autoreconfHook, automake, coreutils, fetchurl, fetchpatch, perl, python3, sphinx
+, elfutils # for DWARF support
 , runCommand
 
 , libiconv ? null, ncurses
@@ -17,6 +18,9 @@
   # library instead of the faster but GPLed integer-gmp library.
   enableIntegerSimple ? !(stdenv.lib.any (stdenv.lib.meta.platformMatch stdenv.hostPlatform) gmp.meta.platforms), gmp
 
+, # Allows this GHC to produce binaries that have DWARF debug symbols.
+  enableDwarf ? false # disabled by default due to https://github.com/NixOS/nixpkgs/pull/52255#issuecomment-447602333
+
 , # If enabled, use -fPIC when compiling static libs.
   enableRelocatedStaticLibs ? stdenv.targetPlatform != stdenv.hostPlatform
 
@@ -34,6 +38,9 @@
 }:
 
 assert !enableIntegerSimple -> gmp != null;
+# TODO Use stdenv.???Platform.parsed.kernel.execFormat == stdenv.lib.systems.parse.execFormats.elf
+# instead, see https://github.com/NixOS/nixpkgs/pull/52255#issuecomment-450521802
+assert enableDwarf -> !stdenv.isDarwin; # elfutils libdw supports only ELF
 
 let
   inherit (stdenv) buildPlatform hostPlatform targetPlatform;
@@ -58,6 +65,9 @@ let
     HADDOCK_DOCS = NO
     BUILD_SPHINX_HTML = NO
     BUILD_SPHINX_PDF = NO
+  '' + stdenv.lib.optionalString enableDwarf ''
+    GhcLibHcOpts += -g3
+    GhcRtsHcOpts += -g3
   '' + stdenv.lib.optionalString enableRelocatedStaticLibs ''
     GhcLibHcOpts += -fPIC
     GhcRtsHcOpts += -fPIC
@@ -68,6 +78,7 @@ let
   # Splicer will pull out correct variations
   libDeps = platform: [ ncurses ]
     ++ stdenv.lib.optional (!enableIntegerSimple) gmp
+    ++ stdenv.lib.optional enableDwarf elfutils # elfutils provides libdw
     ++ stdenv.lib.optional (platform.libc != "glibc") libiconv;
 
   toolsForTarget =
@@ -153,6 +164,10 @@ stdenv.mkDerivation (rec {
       url = "https://github.com/shlevy/ghc/commit/fec1b8d3555c447c0d8da0e96b659be67c8bb4bc.patch";
       sha256 = "1lyysz6hfd1njcigpm8xppbnkadqfs0kvrp7s8vqgb38pjswj5hg";
     })
+    # Combination backport of
+    #   https://git.haskell.org/ghc.git/commitdiff_plain/cb882fc993b4972f7f212b291229ef9e9ade0af9
+    #   https://git.haskell.org/ghc.git/commitdiff_plain/126aa794743b807b7447545697b96dd165ec3e16
+    ++ stdenv.lib.optional enableDwarf ./ghc-Require-libdw-for-enable-dwarf-unwind-fixed-comma.patch
     ++ stdenv.lib.optional stdenv.isDarwin ./backport-dylib-command-size-limit.patch;
 
   postPatch = "patchShebangs .";
@@ -195,6 +210,8 @@ stdenv.mkDerivation (rec {
     "--with-gmp-includes=${targetPackages.gmp.dev}/include" "--with-gmp-libraries=${targetPackages.gmp.out}/lib"
   ] ++ stdenv.lib.optional (targetPlatform == hostPlatform && hostPlatform.libc != "glibc") [
     "--with-iconv-includes=${libiconv}/include" "--with-iconv-libraries=${libiconv}/lib"
+  ] ++ stdenv.lib.optional enableDwarf [
+    "--enable-dwarf-unwind"
   ] ++ stdenv.lib.optionals (targetPlatform != hostPlatform) [
     "--enable-bootstrap-with-devel-snapshot"
   ] ++ stdenv.lib.optionals (targetPlatform.isAarch32) [
diff --git a/pkgs/development/compilers/ghc/8.4.4.nix b/pkgs/development/compilers/ghc/8.4.4.nix
index 874580c87aab..75cc9505104e 100644
--- a/pkgs/development/compilers/ghc/8.4.4.nix
+++ b/pkgs/development/compilers/ghc/8.4.4.nix
@@ -3,6 +3,7 @@
 # build-tools
 , bootPkgs
 , autoconf, automake, coreutils, fetchurl, fetchpatch, perl, python3, m4, sphinx
+, elfutils # for DWARF support
 
 , libiconv ? null, ncurses
 
@@ -16,6 +17,9 @@
   # library instead of the faster but GPLed integer-gmp library.
   enableIntegerSimple ? !(stdenv.lib.any (stdenv.lib.meta.platformMatch stdenv.hostPlatform) gmp.meta.platforms), gmp
 
+, # Allows this GHC to produce binaries that have DWARF debug symbols.
+  enableDwarf ? false # disabled by default due to https://github.com/NixOS/nixpkgs/pull/52255#issuecomment-447602333
+
 , # If enabled, use -fPIC when compiling static libs.
   enableRelocatedStaticLibs ? stdenv.targetPlatform != stdenv.hostPlatform
 
@@ -36,6 +40,9 @@
 }:
 
 assert !enableIntegerSimple -> gmp != null;
+# TODO Use stdenv.???Platform.parsed.kernel.execFormat == stdenv.lib.systems.parse.execFormats.elf
+# instead, see https://github.com/NixOS/nixpkgs/pull/52255#issuecomment-450521802
+assert enableDwarf -> !stdenv.isDarwin; # elfutils libdw supports only ELF
 
 let
   inherit (stdenv) buildPlatform hostPlatform targetPlatform;
@@ -60,6 +67,9 @@ let
     HADDOCK_DOCS = NO
     BUILD_SPHINX_HTML = NO
     BUILD_SPHINX_PDF = NO
+  '' + stdenv.lib.optionalString enableDwarf ''
+    GhcLibHcOpts += -g3
+    GhcRtsHcOpts += -g3
   '' + stdenv.lib.optionalString enableRelocatedStaticLibs ''
     GhcLibHcOpts += -fPIC
     GhcRtsHcOpts += -fPIC
@@ -70,6 +80,7 @@ let
   # Splicer will pull out correct variations
   libDeps = platform: stdenv.lib.optional enableTerminfo [ ncurses ]
     ++ stdenv.lib.optional (!enableIntegerSimple) gmp
+    ++ stdenv.lib.optional enableDwarf elfutils # elfutils provides libdw
     ++ stdenv.lib.optional (platform.libc != "glibc" && !targetPlatform.isWindows) libiconv;
 
   toolsForTarget =
@@ -109,6 +120,10 @@ stdenv.mkDerivation (rec {
       name = "D4388.diff";
       sha256 = "0w6sdcvnqjlnlzpvnzw20b80v150ijjyjvs9548ildc1928j0w7s";
     })
+    # Combination backport of
+    #   https://git.haskell.org/ghc.git/commitdiff_plain/cb882fc993b4972f7f212b291229ef9e9ade0af9
+    #   https://git.haskell.org/ghc.git/commitdiff_plain/126aa794743b807b7447545697b96dd165ec3e16
+    ++ stdenv.lib.optional enableDwarf ./ghc-Require-libdw-for-enable-dwarf-unwind-fixed-comma.patch
     ++ stdenv.lib.optional stdenv.isDarwin ./backport-dylib-command-size-limit.patch
     ++ stdenv.lib.optional (targetPlatform.isAarch32 || targetPlatform.isAarch64) (fetchpatch {
       url = "https://git.haskell.org/ghc.git/patch/d8495549ba9d194815c2d0eaee6797fc7c00756a";
@@ -172,6 +187,8 @@ stdenv.mkDerivation (rec {
     "--with-gmp-includes=${targetPackages.gmp.dev}/include" "--with-gmp-libraries=${targetPackages.gmp.out}/lib"
   ] ++ stdenv.lib.optional (targetPlatform == hostPlatform && hostPlatform.libc != "glibc" && !targetPlatform.isWindows) [
     "--with-iconv-includes=${libiconv}/include" "--with-iconv-libraries=${libiconv}/lib"
+  ] ++ stdenv.lib.optional enableDwarf [
+    "--enable-dwarf-unwind"
   ] ++ stdenv.lib.optionals (targetPlatform != hostPlatform) [
     "--enable-bootstrap-with-devel-snapshot"
   ] ++ stdenv.lib.optionals (targetPlatform.isAarch32) [
diff --git a/pkgs/development/compilers/ghc/8.6.1.nix b/pkgs/development/compilers/ghc/8.6.1.nix
index b54164ccc696..3c7a6be3568d 100644
--- a/pkgs/development/compilers/ghc/8.6.1.nix
+++ b/pkgs/development/compilers/ghc/8.6.1.nix
@@ -3,6 +3,7 @@
 # build-tools
 , bootPkgs
 , autoconf, automake, coreutils, fetchurl, fetchpatch, perl, python3, m4, sphinx
+, elfutils # for DWARF support
 
 , libiconv ? null, ncurses
 
@@ -16,6 +17,9 @@
   # library instead of the faster but GPLed integer-gmp library.
   enableIntegerSimple ? !(stdenv.lib.any (stdenv.lib.meta.platformMatch stdenv.hostPlatform) gmp.meta.platforms), gmp
 
+, # Allows this GHC to produce binaries that have DWARF debug symbols.
+  enableDwarf ? false # disabled by default due to https://github.com/NixOS/nixpkgs/pull/52255#issuecomment-447602333
+
 , # If enabled, use -fPIC when compiling static libs.
   enableRelocatedStaticLibs ? stdenv.targetPlatform != stdenv.hostPlatform
 
@@ -32,6 +36,9 @@
 }:
 
 assert !enableIntegerSimple -> gmp != null;
+# TODO Use stdenv.???Platform.parsed.kernel.execFormat == stdenv.lib.systems.parse.execFormats.elf
+# instead, see https://github.com/NixOS/nixpkgs/pull/52255#issuecomment-450521802
+assert enableDwarf -> !stdenv.isDarwin; # elfutils libdw supports only ELF
 
 let
   inherit (stdenv) buildPlatform hostPlatform targetPlatform;
@@ -56,6 +63,9 @@ let
     HADDOCK_DOCS = NO
     BUILD_SPHINX_HTML = NO
     BUILD_SPHINX_PDF = NO
+  '' + stdenv.lib.optionalString enableDwarf ''
+    GhcLibHcOpts += -g3
+    GhcRtsHcOpts += -g3
   '' + stdenv.lib.optionalString enableRelocatedStaticLibs ''
     GhcLibHcOpts += -fPIC
     GhcRtsHcOpts += -fPIC
@@ -66,6 +76,7 @@ let
   # Splicer will pull out correct variations
   libDeps = platform: stdenv.lib.optional enableTerminfo [ ncurses ]
     ++ stdenv.lib.optional (!enableIntegerSimple) gmp
+    ++ stdenv.lib.optional enableDwarf elfutils # elfutils provides libdw
     ++ stdenv.lib.optional (platform.libc != "glibc" && !targetPlatform.isWindows) libiconv;
 
   toolsForTarget =
@@ -94,7 +105,11 @@ stdenv.mkDerivation (rec {
     url = "http://tarballs.nixos.org/sha256/${sha256}";
     name = "D5123.diff";
     sha256 = "0nhqwdamf2y4gbwqxcgjxs0kqx23w9gv5kj0zv6450dq19rji82n";
-  })];
+  })]
+    # Combination backport of
+    #   https://git.haskell.org/ghc.git/commitdiff_plain/cb882fc993b4972f7f212b291229ef9e9ade0af9
+    #   https://git.haskell.org/ghc.git/commitdiff_plain/126aa794743b807b7447545697b96dd165ec3e16
+    ++ stdenv.lib.optional enableDwarf ./ghc-Require-libdw-for-enable-dwarf-unwind-fixed-comma.patch;
 
   postPatch = "patchShebangs .";
 
@@ -153,6 +168,8 @@ stdenv.mkDerivation (rec {
     "--with-gmp-includes=${targetPackages.gmp.dev}/include" "--with-gmp-libraries=${targetPackages.gmp.out}/lib"
   ] ++ stdenv.lib.optional (targetPlatform == hostPlatform && hostPlatform.libc != "glibc" && !targetPlatform.isWindows) [
     "--with-iconv-includes=${libiconv}/include" "--with-iconv-libraries=${libiconv}/lib"
+  ] ++ stdenv.lib.optional enableDwarf [
+    "--enable-dwarf-unwind"
   ] ++ stdenv.lib.optionals (targetPlatform != hostPlatform) [
     "--enable-bootstrap-with-devel-snapshot"
   ] ++ stdenv.lib.optionals (targetPlatform.isAarch32) [
diff --git a/pkgs/development/compilers/ghc/8.6.2.nix b/pkgs/development/compilers/ghc/8.6.2.nix
index 07d4420804dd..3566b041e6e6 100644
--- a/pkgs/development/compilers/ghc/8.6.2.nix
+++ b/pkgs/development/compilers/ghc/8.6.2.nix
@@ -3,6 +3,7 @@
 # build-tools
 , bootPkgs
 , autoconf, automake, coreutils, fetchurl, fetchpatch, perl, python3, m4, sphinx
+, elfutils # for DWARF support
 
 , libiconv ? null, ncurses
 
@@ -16,6 +17,9 @@
   # library instead of the faster but GPLed integer-gmp library.
   enableIntegerSimple ? !(stdenv.lib.any (stdenv.lib.meta.platformMatch stdenv.hostPlatform) gmp.meta.platforms), gmp
 
+, # Allows this GHC to produce binaries that have DWARF debug symbols.
+  enableDwarf ? false # disabled by default due to https://github.com/NixOS/nixpkgs/pull/52255#issuecomment-447602333
+
 , # If enabled, use -fPIC when compiling static libs.
   enableRelocatedStaticLibs ? stdenv.targetPlatform != stdenv.hostPlatform
 
@@ -32,6 +36,9 @@
 }:
 
 assert !enableIntegerSimple -> gmp != null;
+# TODO Use stdenv.???Platform.parsed.kernel.execFormat == stdenv.lib.systems.parse.execFormats.elf
+# instead, see https://github.com/NixOS/nixpkgs/pull/52255#issuecomment-450521802
+assert enableDwarf -> !stdenv.isDarwin; # elfutils libdw supports only ELF
 
 let
   inherit (stdenv) buildPlatform hostPlatform targetPlatform;
@@ -56,6 +63,9 @@ let
     HADDOCK_DOCS = NO
     BUILD_SPHINX_HTML = NO
     BUILD_SPHINX_PDF = NO
+  '' + stdenv.lib.optionalString enableDwarf ''
+    GhcLibHcOpts += -g3
+    GhcRtsHcOpts += -g3
   '' + stdenv.lib.optionalString enableRelocatedStaticLibs ''
     GhcLibHcOpts += -fPIC
     GhcRtsHcOpts += -fPIC
@@ -66,6 +76,7 @@ let
   # Splicer will pull out correct variations
   libDeps = platform: stdenv.lib.optional enableTerminfo [ ncurses ]
     ++ stdenv.lib.optional (!enableIntegerSimple) gmp
+    ++ stdenv.lib.optional enableDwarf elfutils # elfutils provides libdw
     ++ stdenv.lib.optional (platform.libc != "glibc" && !targetPlatform.isWindows) libiconv;
 
   toolsForTarget =
@@ -94,7 +105,11 @@ stdenv.mkDerivation (rec {
     url = "http://tarballs.nixos.org/sha256/${sha256}";
     name = "D5123.diff";
     sha256 = "0nhqwdamf2y4gbwqxcgjxs0kqx23w9gv5kj0zv6450dq19rji82n";
-  })];
+  })]
+    # Combination backport of
+    #   https://git.haskell.org/ghc.git/commitdiff_plain/cb882fc993b4972f7f212b291229ef9e9ade0af9
+    #   https://git.haskell.org/ghc.git/commitdiff_plain/126aa794743b807b7447545697b96dd165ec3e16
+    ++ stdenv.lib.optional enableDwarf ./ghc-Require-libdw-for-enable-dwarf-unwind-fixed-comma.patch;
 
   postPatch = "patchShebangs .";
 
@@ -153,6 +168,8 @@ stdenv.mkDerivation (rec {
     "--with-gmp-includes=${targetPackages.gmp.dev}/include" "--with-gmp-libraries=${targetPackages.gmp.out}/lib"
   ] ++ stdenv.lib.optional (targetPlatform == hostPlatform && hostPlatform.libc != "glibc" && !targetPlatform.isWindows) [
     "--with-iconv-includes=${libiconv}/include" "--with-iconv-libraries=${libiconv}/lib"
+  ] ++ stdenv.lib.optional enableDwarf [
+    "--enable-dwarf-unwind"
   ] ++ stdenv.lib.optionals (targetPlatform != hostPlatform) [
     "--enable-bootstrap-with-devel-snapshot"
   ] ++ stdenv.lib.optionals (targetPlatform.isAarch32) [
diff --git a/pkgs/development/compilers/ghc/8.6.3.nix b/pkgs/development/compilers/ghc/8.6.3.nix
index 4e1f0dd9fc72..2672daaac1d1 100644
--- a/pkgs/development/compilers/ghc/8.6.3.nix
+++ b/pkgs/development/compilers/ghc/8.6.3.nix
@@ -3,6 +3,7 @@
 # build-tools
 , bootPkgs
 , autoconf, automake, coreutils, fetchurl, fetchpatch, perl, python3, m4, sphinx
+, elfutils # for DWARF support
 
 , libiconv ? null, ncurses
 
@@ -16,6 +17,9 @@
   # library instead of the faster but GPLed integer-gmp library.
   enableIntegerSimple ? !(stdenv.lib.any (stdenv.lib.meta.platformMatch stdenv.hostPlatform) gmp.meta.platforms), gmp
 
+, # Allows this GHC to produce binaries that have DWARF debug symbols.
+  enableDwarf ? false # disabled by default due to https://github.com/NixOS/nixpkgs/pull/52255#issuecomment-447602333
+
 , # If enabled, use -fPIC when compiling static libs.
   enableRelocatedStaticLibs ? stdenv.targetPlatform != stdenv.hostPlatform
 
@@ -32,6 +36,9 @@
 }:
 
 assert !enableIntegerSimple -> gmp != null;
+# TODO Use stdenv.???Platform.parsed.kernel.execFormat == stdenv.lib.systems.parse.execFormats.elf
+# instead, see https://github.com/NixOS/nixpkgs/pull/52255#issuecomment-450521802
+assert enableDwarf -> !stdenv.isDarwin; # elfutils libdw supports only ELF
 
 let
   inherit (stdenv) buildPlatform hostPlatform targetPlatform;
@@ -56,6 +63,9 @@ let
     HADDOCK_DOCS = NO
     BUILD_SPHINX_HTML = NO
     BUILD_SPHINX_PDF = NO
+  '' + stdenv.lib.optionalString enableDwarf ''
+    GhcLibHcOpts += -g3
+    GhcRtsHcOpts += -g3
   '' + stdenv.lib.optionalString enableRelocatedStaticLibs ''
     GhcLibHcOpts += -fPIC
     GhcRtsHcOpts += -fPIC
@@ -66,6 +76,7 @@ let
   # Splicer will pull out correct variations
   libDeps = platform: stdenv.lib.optional enableTerminfo [ ncurses ]
     ++ stdenv.lib.optional (!enableIntegerSimple) gmp
+    ++ stdenv.lib.optional enableDwarf elfutils # elfutils provides libdw
     ++ stdenv.lib.optional (platform.libc != "glibc" && !targetPlatform.isWindows) libiconv;
 
   toolsForTarget =
@@ -94,7 +105,11 @@ stdenv.mkDerivation (rec {
     url = "http://tarballs.nixos.org/sha256/${sha256}";
     name = "D5123.diff";
     sha256 = "0nhqwdamf2y4gbwqxcgjxs0kqx23w9gv5kj0zv6450dq19rji82n";
-  })];
+  })]
+    # Combination backport of
+    #   https://git.haskell.org/ghc.git/commitdiff_plain/cb882fc993b4972f7f212b291229ef9e9ade0af9
+    #   https://git.haskell.org/ghc.git/commitdiff_plain/126aa794743b807b7447545697b96dd165ec3e16
+    ++ stdenv.lib.optional enableDwarf ./ghc-Require-libdw-for-enable-dwarf-unwind-fixed-comma.patch;
 
   postPatch = "patchShebangs .";
 
@@ -153,6 +168,8 @@ stdenv.mkDerivation (rec {
     "--with-gmp-includes=${targetPackages.gmp.dev}/include" "--with-gmp-libraries=${targetPackages.gmp.out}/lib"
   ] ++ stdenv.lib.optional (targetPlatform == hostPlatform && hostPlatform.libc != "glibc" && !targetPlatform.isWindows) [
     "--with-iconv-includes=${libiconv}/include" "--with-iconv-libraries=${libiconv}/lib"
+  ] ++ stdenv.lib.optional enableDwarf [
+    "--enable-dwarf-unwind"
   ] ++ stdenv.lib.optionals (targetPlatform != hostPlatform) [
     "--enable-bootstrap-with-devel-snapshot"
   ] ++ stdenv.lib.optionals (targetPlatform.isAarch32) [
diff --git a/pkgs/development/compilers/ghc/ghc-Require-libdw-for-enable-dwarf-unwind-fixed-comma.patch b/pkgs/development/compilers/ghc/ghc-Require-libdw-for-enable-dwarf-unwind-fixed-comma.patch
new file mode 100644
index 000000000000..da02f0ee1416
--- /dev/null
+++ b/pkgs/development/compilers/ghc/ghc-Require-libdw-for-enable-dwarf-unwind-fixed-comma.patch
@@ -0,0 +1,41 @@
+From: Alec Theriault <alec.theriault@gmail.com>
+Date: Sat, 8 Dec 2018 04:18:15 +0000 (-0500)
+Subject: Require 'libdw' for '--enable-dwarf-unwind'
+X-Git-Url: https://git.haskell.org/ghc.git/commitdiff_plain/cb882fc993b4972f7f212b291229ef9e9ade0af9
+
+Require 'libdw' for '--enable-dwarf-unwind'
+
+This causes './configure --enable-dwarf-unwind' to exit with a helpful
+error message when 'libdw' cannot be found (compared to the previous
+behaviour of silently pretending the user hadn't requested DWARF support
+at all).
+
+Test Plan: ./configure --enable-dwarf-unwind # on systems with/without
+libdw
+
+Reviewers: bgamari, nh2
+
+Reviewed By: nh2
+
+Subscribers: nh2, rwbarton, erikd, carter
+
+GHC Trac Issues: #15968
+
+Differential Revision: https://phabricator.haskell.org/D5424
+---
+
+diff --git a/configure.ac b/configure.ac
+index 88eddca..2cf98a7 100644
+--- a/configure.ac
++++ b/configure.ac
+@@ -1248,7 +1248,9 @@ USE_LIBDW=0
+ AC_ARG_ENABLE(dwarf-unwind,
+     [AC_HELP_STRING([--enable-dwarf-unwind],
+         [Enable DWARF unwinding support in the runtime system via elfutils' libdw [default=no]])],
+-    [AC_CHECK_LIB(dw, dwfl_attach_state, [UseLibdw=YES], [UseLibdw=NO])],
++    [AC_CHECK_LIB(dw, dwfl_attach_state,
++      [UseLibdw=YES],
++      [AC_MSG_ERROR([Cannot find system libdw (required by --enable-dwarf-unwind)])])],
+     [UseLibdw=NO]
+ )
+ AC_SUBST(UseLibdw)
diff --git a/pkgs/development/compilers/ghc/head.nix b/pkgs/development/compilers/ghc/head.nix
index 65a4a0c4ecdb..a2c6d166d85a 100644
--- a/pkgs/development/compilers/ghc/head.nix
+++ b/pkgs/development/compilers/ghc/head.nix
@@ -3,6 +3,7 @@
 # build-tools
 , bootPkgs
 , autoconf, automake, coreutils, fetchgit, perl, python3, m4, sphinx
+, elfutils # for DWARF support
 
 , libiconv ? null, ncurses
 
@@ -16,6 +17,9 @@
   # library instead of the faster but GPLed integer-gmp library.
   enableIntegerSimple ? !(stdenv.lib.any (stdenv.lib.meta.platformMatch stdenv.hostPlatform) gmp.meta.platforms), gmp
 
+, # Allows this GHC to produce binaries that have DWARF debug symbols.
+  enableDwarf ? false # disabled by default due to https://github.com/NixOS/nixpkgs/pull/52255#issuecomment-447602333
+
 , # If enabled, use -fPIC when compiling static libs.
   enableRelocatedStaticLibs ? stdenv.targetPlatform != stdenv.hostPlatform
 
@@ -33,6 +37,9 @@
 }:
 
 assert !enableIntegerSimple -> gmp != null;
+# TODO Use stdenv.???Platform.parsed.kernel.execFormat == stdenv.lib.systems.parse.execFormats.elf
+# instead, see https://github.com/NixOS/nixpkgs/pull/52255#issuecomment-450521802
+assert enableDwarf -> !stdenv.isDarwin; # elfutils libdw supports only ELF
 
 let
   inherit (stdenv) buildPlatform hostPlatform targetPlatform;
@@ -57,6 +64,9 @@ let
     HADDOCK_DOCS = NO
     BUILD_SPHINX_HTML = NO
     BUILD_SPHINX_PDF = NO
+  '' + stdenv.lib.optionalString enableDwarf ''
+    GhcLibHcOpts += -g3
+    GhcRtsHcOpts += -g3
   '' + stdenv.lib.optionalString enableRelocatedStaticLibs ''
     GhcLibHcOpts += -fPIC
     GhcRtsHcOpts += -fPIC
@@ -67,6 +77,7 @@ let
   # Splicer will pull out correct variations
   libDeps = platform: stdenv.lib.optional enableTerminfo [ ncurses ]
     ++ stdenv.lib.optional (!enableIntegerSimple) gmp
+    ++ stdenv.lib.optional enableDwarf elfutils # elfutils provides libdw
     ++ stdenv.lib.optional (platform.libc != "glibc" && !targetPlatform.isWindows) libiconv;
 
   toolsForTarget =
@@ -135,6 +146,8 @@ stdenv.mkDerivation (rec {
     "--with-gmp-includes=${gmp.dev}/include" "--with-gmp-libraries=${gmp.out}/lib"
   ] ++ stdenv.lib.optional (targetPlatform == hostPlatform && hostPlatform.libc != "glibc" && !targetPlatform.isWindows) [
     "--with-iconv-includes=${libiconv}/include" "--with-iconv-libraries=${libiconv}/lib"
+  ] ++ stdenv.lib.optional enableDwarf [
+    "--enable-dwarf-unwind"
   ] ++ stdenv.lib.optionals (targetPlatform != hostPlatform) [
     "--enable-bootstrap-with-devel-snapshot"
   ] ++ stdenv.lib.optionals (targetPlatform.isAarch32) [
