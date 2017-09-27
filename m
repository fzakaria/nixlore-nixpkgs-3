From: "Travis Whitaker" <pi.boy.travis@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ghc: Add enableBootLibPIC option.
Date: Wed, 27 Sep 2017 02:00:33 +0000
Message-ID: <29829.patch.8c255b5de59a@nixpkgs.nixlore.dev>
In-Reply-To: <29829@nixpkgs.nixlore.dev>
References: <29829@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29829/commits/8c255b5de59ab035308026daf9e16951455f9a0f
X-GitHub-Login: TravisWhitaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/ghc/6.10.4.nix | 47 ++++++++++++++++++++++-
 pkgs/development/compilers/ghc/6.12.3.nix | 43 ++++++++++++++++++++-
 pkgs/development/compilers/ghc/7.0.4.nix  | 45 +++++++++++++++++++++-
 pkgs/development/compilers/ghc/7.10.2.nix | 44 ++++++++++++++++++++-
 pkgs/development/compilers/ghc/7.10.3.nix | 44 +++++++++++++++++++++
 pkgs/development/compilers/ghc/7.2.2.nix  | 44 ++++++++++++++++++++-
 pkgs/development/compilers/ghc/7.4.2.nix  | 44 ++++++++++++++++++++-
 pkgs/development/compilers/ghc/7.6.3.nix  | 44 ++++++++++++++++++++-
 pkgs/development/compilers/ghc/7.8.3.nix  | 44 ++++++++++++++++++++-
 pkgs/development/compilers/ghc/7.8.4.nix  | 44 ++++++++++++++++++++-
 pkgs/development/compilers/ghc/8.0.2.nix  | 44 +++++++++++++++++++++
 pkgs/development/compilers/ghc/8.2.1.nix  | 44 +++++++++++++++++++++
 pkgs/development/compilers/ghc/head.nix   | 45 ++++++++++++++++++++++
 13 files changed, 566 insertions(+), 10 deletions(-)

diff --git a/pkgs/development/compilers/ghc/6.10.4.nix b/pkgs/development/compilers/ghc/6.10.4.nix
index c56762edd24e..00e152e32b2c 100644
--- a/pkgs/development/compilers/ghc/6.10.4.nix
+++ b/pkgs/development/compilers/ghc/6.10.4.nix
@@ -1,4 +1,7 @@
-{stdenv, fetchurl, libedit, ghc, perl, gmp, ncurses}:
+{ stdenv, fetchurl, libedit, ghc, perl, gmp, ncurses
+  # Whether or not to build shipped libraries with position independent code.
+, enableBootLibPIC ? false
+}:
 
 stdenv.mkDerivation rec {
   version = "6.10.4";
@@ -14,6 +17,48 @@ stdenv.mkDerivation rec {
 
   hardeningDisable = [ "format" ];
 
+  picConfigString = ''
+    GhcRtsHcOpts += -fPIC
+    libraries/array_dist-install_EXTRA_HC_OPTS += -fPIC
+    libraries/base_dist-install_EXTRA_HC_OPTS += -fPIC
+    libraries/binary_dist-install_EXTRA_HC_OPTS += -fPIC
+    libraries/bytestring_dist-install_EXTRA_HC_OPTS += -fPIC
+    libraries/Cabal_dist-install_EXTRA_HC_OPTS += -fPIC
+    libraries/containers_dist-install_EXTRA_HC_OPTS += -fPIC
+    libraries/deepseq_dist-install_EXTRA_HC_OPTS += -fPIC
+    libraries/directory_dist-install_EXTRA_HC_OPTS += -fPIC
+    libraries/dph_dist-install_EXTRA_HC_OPTS += -fPIC
+    libraries/filepath_dist-install_EXTRA_HC_OPTS += -fPIC
+    libraries/ghc-boot_dist-install_EXTRA_HC_OPTS += -fPIC
+    libraries/ghc-boot-th_dist-install_EXTRA_HC_OPTS += -fPIC
+    libraries/ghc-compact_dist-install_EXTRA_HC_OPTS += -fPIC
+    libraries/ghc-prim_dist-install_EXTRA_HC_OPTS += -fPIC
+    libraries/haskeline_dist-install_EXTRA_HC_OPTS += -fPIC
+    libraries/hpc_dist-install_EXTRA_HC_OPTS += -fPIC
+    libraries/integer-gmp_dist-install_EXTRA_HC_OPTS += -fPIC
+    libraries/mtl_dist-install_EXTRA_HC_OPTS += -fPIC
+    libraries/parallel_dist-install_EXTRA_HC_OPTS += -fPIC
+    libraries/parsec_dist-install_EXTRA_HC_OPTS += -fPIC
+    libraries/pretty_dist-install_EXTRA_HC_OPTS += -fPIC
+    libraries/primitive_dist-install_EXTRA_HC_OPTS += -fPIC
+    libraries/process_dist-install_EXTRA_HC_OPTS += -fPIC
+    libraries/random_dist-install_EXTRA_HC_OPTS += -fPIC
+    libraries/stm_dist-install_EXTRA_HC_OPTS += -fPIC
+    libraries/template-haskell_dist-install_EXTRA_HC_OPTS += -fPIC
+    libraries/terminfo_dist-install_EXTRA_HC_OPTS += -fPIC
+    libraries/text_dist-install_EXTRA_HC_OPTS += -fPIC
+    libraries/time_dist-install_EXTRA_HC_OPTS += -fPIC
+    libraries/transformers_dist-install_EXTRA_HC_OPTS += -fPIC
+    libraries/unix_dist-install_EXTRA_HC_OPTS += -fPIC
+    libraries/vector_dist-install_EXTRA_HC_OPTS += -fPIC
+    libraries/xhtml_dist-install_EXTRA_HC_OPTS += -fPIC
+    libraries/integer-gmp_dist-install_EXTRA_HC_OPTS += -fPIC
+  '';
+
+  preConfigure = stdenv.lib.optionalString enableBootLibPIC ''
+    echo ${picConfigString} >> mk/build.mk
+  '';
+
   configureFlags = [
     "--with-gmp-libraries=${gmp.out}/lib"
     "--with-gmp-includes=${gmp.dev}/include"
diff --git a/pkgs/development/compilers/ghc/6.12.3.nix b/pkgs/development/compilers/ghc/6.12.3.nix
index a46ef66a8cb7..634bdfb06b51 100644
--- a/pkgs/development/compilers/ghc/6.12.3.nix
+++ b/pkgs/development/compilers/ghc/6.12.3.nix
@@ -1,4 +1,7 @@
-{stdenv, fetchurl, ghc, perl, gmp, ncurses}:
+{ stdenv, fetchurl, ghc, perl, gmp, ncurses
+  # Whether or not to build shipped libraries with position independent code.
+, enableBootLibPIC ? false
+}:
 
 stdenv.mkDerivation rec {
   version = "6.12.3";
@@ -17,6 +20,44 @@ stdenv.mkDerivation rec {
     libraries/integer-gmp_CONFIGURE_OPTS += --configure-option=--with-gmp-includes="${gmp.dev}/include"
     libraries/terminfo_CONFIGURE_OPTS += --configure-option=--with-curses-includes="${ncurses.dev}/include"
     libraries/terminfo_CONFIGURE_OPTS += --configure-option=--with-curses-libraries="${ncurses.out}/lib"
+  '' + stdenv.lib.optionalString enableBootLibPIC picConfigString;
+
+  picConfigString = ''
+    GhcRtsHcOpts += -fPIC
+    libraries/array_dist-install_EXTRA_HC_OPTS += -fPIC
+    libraries/base_dist-install_EXTRA_HC_OPTS += -fPIC
+    libraries/binary_dist-install_EXTRA_HC_OPTS += -fPIC
+    libraries/bytestring_dist-install_EXTRA_HC_OPTS += -fPIC
+    libraries/Cabal_dist-install_EXTRA_HC_OPTS += -fPIC
+    libraries/containers_dist-install_EXTRA_HC_OPTS += -fPIC
+    libraries/deepseq_dist-install_EXTRA_HC_OPTS += -fPIC
+    libraries/directory_dist-install_EXTRA_HC_OPTS += -fPIC
+    libraries/dph_dist-install_EXTRA_HC_OPTS += -fPIC
+    libraries/filepath_dist-install_EXTRA_HC_OPTS += -fPIC
+    libraries/ghc-boot_dist-install_EXTRA_HC_OPTS += -fPIC
+    libraries/ghc-boot-th_dist-install_EXTRA_HC_OPTS += -fPIC
+    libraries/ghc-compact_dist-install_EXTRA_HC_OPTS += -fPIC
+    libraries/ghc-prim_dist-install_EXTRA_HC_OPTS += -fPIC
+    libraries/haskeline_dist-install_EXTRA_HC_OPTS += -fPIC
+    libraries/hpc_dist-install_EXTRA_HC_OPTS += -fPIC
+    libraries/integer-gmp_dist-install_EXTRA_HC_OPTS += -fPIC
+    libraries/mtl_dist-install_EXTRA_HC_OPTS += -fPIC
+    libraries/parallel_dist-install_EXTRA_HC_OPTS += -fPIC
+    libraries/parsec_dist-install_EXTRA_HC_OPTS += -fPIC
+    libraries/pretty_dist-install_EXTRA_HC_OPTS += -fPIC
+    libraries/primitive_dist-install_EXTRA_HC_OPTS += -fPIC
+    libraries/process_dist-install_EXTRA_HC_OPTS += -fPIC
+    libraries/random_dist-install_EXTRA_HC_OPTS += -fPIC
+    libraries/stm_dist-install_EXTRA_HC_OPTS += -fPIC
+    libraries/template-haskell_dist-install_EXTRA_HC_OPTS += -fPIC
+    libraries/terminfo_dist-install_EXTRA_HC_OPTS += -fPIC
+    libraries/text_dist-install_EXTRA_HC_OPTS += -fPIC
+    libraries/time_dist-install_EXTRA_HC_OPTS += -fPIC
+    libraries/transformers_dist-install_EXTRA_HC_OPTS += -fPIC
+    libraries/unix_dist-install_EXTRA_HC_OPTS += -fPIC
+    libraries/vector_dist-install_EXTRA_HC_OPTS += -fPIC
+    libraries/xhtml_dist-install_EXTRA_HC_OPTS += -fPIC
+    libraries/integer-gmp_dist-install_EXTRA_HC_OPTS += -fPIC
   '';
 
   preConfigure = ''
diff --git a/pkgs/development/compilers/ghc/7.0.4.nix b/pkgs/development/compilers/ghc/7.0.4.nix
index 9d052ddb246f..46cf24f807f6 100644
--- a/pkgs/development/compilers/ghc/7.0.4.nix
+++ b/pkgs/development/compilers/ghc/7.0.4.nix
@@ -1,4 +1,7 @@
-{ stdenv, fetchurl, ghc, perl, gmp, ncurses, libiconv }:
+{ stdenv, fetchurl, ghc, perl, gmp, ncurses, libiconv
+  # Whether or not to build shipped libraries with position independent code.
+, enableBootLibPIC ? false
+}:
 
 stdenv.mkDerivation rec {
   version = "7.0.4";
@@ -13,6 +16,44 @@ stdenv.mkDerivation rec {
 
   buildInputs = [ ghc perl gmp ncurses ];
 
+  picConfigString = ''
+    GhcRtsHcOpts += -fPIC
+    libraries/array_dist-install_EXTRA_HC_OPTS += -fPIC
+    libraries/base_dist-install_EXTRA_HC_OPTS += -fPIC
+    libraries/binary_dist-install_EXTRA_HC_OPTS += -fPIC
+    libraries/bytestring_dist-install_EXTRA_HC_OPTS += -fPIC
+    libraries/Cabal_dist-install_EXTRA_HC_OPTS += -fPIC
+    libraries/containers_dist-install_EXTRA_HC_OPTS += -fPIC
+    libraries/deepseq_dist-install_EXTRA_HC_OPTS += -fPIC
+    libraries/directory_dist-install_EXTRA_HC_OPTS += -fPIC
+    libraries/dph_dist-install_EXTRA_HC_OPTS += -fPIC
+    libraries/filepath_dist-install_EXTRA_HC_OPTS += -fPIC
+    libraries/ghc-boot_dist-install_EXTRA_HC_OPTS += -fPIC
+    libraries/ghc-boot-th_dist-install_EXTRA_HC_OPTS += -fPIC
+    libraries/ghc-compact_dist-install_EXTRA_HC_OPTS += -fPIC
+    libraries/ghc-prim_dist-install_EXTRA_HC_OPTS += -fPIC
+    libraries/haskeline_dist-install_EXTRA_HC_OPTS += -fPIC
+    libraries/hpc_dist-install_EXTRA_HC_OPTS += -fPIC
+    libraries/integer-gmp_dist-install_EXTRA_HC_OPTS += -fPIC
+    libraries/mtl_dist-install_EXTRA_HC_OPTS += -fPIC
+    libraries/parallel_dist-install_EXTRA_HC_OPTS += -fPIC
+    libraries/parsec_dist-install_EXTRA_HC_OPTS += -fPIC
+    libraries/pretty_dist-install_EXTRA_HC_OPTS += -fPIC
+    libraries/primitive_dist-install_EXTRA_HC_OPTS += -fPIC
+    libraries/process_dist-install_EXTRA_HC_OPTS += -fPIC
+    libraries/random_dist-install_EXTRA_HC_OPTS += -fPIC
+    libraries/stm_dist-install_EXTRA_HC_OPTS += -fPIC
+    libraries/template-haskell_dist-install_EXTRA_HC_OPTS += -fPIC
+    libraries/terminfo_dist-install_EXTRA_HC_OPTS += -fPIC
+    libraries/text_dist-install_EXTRA_HC_OPTS += -fPIC
+    libraries/time_dist-install_EXTRA_HC_OPTS += -fPIC
+    libraries/transformers_dist-install_EXTRA_HC_OPTS += -fPIC
+    libraries/unix_dist-install_EXTRA_HC_OPTS += -fPIC
+    libraries/vector_dist-install_EXTRA_HC_OPTS += -fPIC
+    libraries/xhtml_dist-install_EXTRA_HC_OPTS += -fPIC
+    libraries/integer-gmp_dist-install_EXTRA_HC_OPTS += -fPIC
+  '';
+
   buildMK = ''
     libraries/integer-gmp_CONFIGURE_OPTS += --configure-option=--with-gmp-libraries="${gmp.out}/lib"
     libraries/integer-gmp_CONFIGURE_OPTS += --configure-option=--with-gmp-includes="${gmp.dev}/include"
@@ -22,7 +63,7 @@ stdenv.mkDerivation rec {
       libraries/base_CONFIGURE_OPTS += --configure-option=--with-iconv-includes="${libiconv}/include"
       libraries/base_CONFIGURE_OPTS += --configure-option=--with-iconv-libraries="${libiconv}/lib"
     ''}
-  '';
+  '' + stdenv.lib.optionalString enableBootLibPIC picConfigString;
 
   preConfigure = ''
     echo "${buildMK}" > mk/build.mk
diff --git a/pkgs/development/compilers/ghc/7.10.2.nix b/pkgs/development/compilers/ghc/7.10.2.nix
index 863f904e4e96..fc95edbce3d5 100644
--- a/pkgs/development/compilers/ghc/7.10.2.nix
+++ b/pkgs/development/compilers/ghc/7.10.2.nix
@@ -4,11 +4,53 @@
   # If enabled GHC will be build with the GPL-free but slower integer-simple
   # library instead of the faster but GPLed integer-gmp library.
 , enableIntegerSimple ? false, gmp
+  # Whether or not to build shipped libraries with position independent code.
+, enableBootLibPIC ? false
 }:
 
 let
   inherit (bootPkgs) ghc;
 
+  picConfigString = ''
+    GhcRtsHcOpts += -fPIC
+    libraries/array_dist-install_EXTRA_HC_OPTS += -fPIC
+    libraries/base_dist-install_EXTRA_HC_OPTS += -fPIC
+    libraries/binary_dist-install_EXTRA_HC_OPTS += -fPIC
+    libraries/bytestring_dist-install_EXTRA_HC_OPTS += -fPIC
+    libraries/Cabal_dist-install_EXTRA_HC_OPTS += -fPIC
+    libraries/containers_dist-install_EXTRA_HC_OPTS += -fPIC
+    libraries/deepseq_dist-install_EXTRA_HC_OPTS += -fPIC
+    libraries/directory_dist-install_EXTRA_HC_OPTS += -fPIC
+    libraries/dph_dist-install_EXTRA_HC_OPTS += -fPIC
+    libraries/filepath_dist-install_EXTRA_HC_OPTS += -fPIC
+    libraries/ghc-boot_dist-install_EXTRA_HC_OPTS += -fPIC
+    libraries/ghc-boot-th_dist-install_EXTRA_HC_OPTS += -fPIC
+    libraries/ghc-compact_dist-install_EXTRA_HC_OPTS += -fPIC
+    libraries/ghc-prim_dist-install_EXTRA_HC_OPTS += -fPIC
+    libraries/haskeline_dist-install_EXTRA_HC_OPTS += -fPIC
+    libraries/hpc_dist-install_EXTRA_HC_OPTS += -fPIC
+    libraries/integer-gmp_dist-install_EXTRA_HC_OPTS += -fPIC
+    libraries/mtl_dist-install_EXTRA_HC_OPTS += -fPIC
+    libraries/parallel_dist-install_EXTRA_HC_OPTS += -fPIC
+    libraries/parsec_dist-install_EXTRA_HC_OPTS += -fPIC
+    libraries/pretty_dist-install_EXTRA_HC_OPTS += -fPIC
+    libraries/primitive_dist-install_EXTRA_HC_OPTS += -fPIC
+    libraries/process_dist-install_EXTRA_HC_OPTS += -fPIC
+    libraries/random_dist-install_EXTRA_HC_OPTS += -fPIC
+    libraries/stm_dist-install_EXTRA_HC_OPTS += -fPIC
+    libraries/template-haskell_dist-install_EXTRA_HC_OPTS += -fPIC
+    libraries/terminfo_dist-install_EXTRA_HC_OPTS += -fPIC
+    libraries/text_dist-install_EXTRA_HC_OPTS += -fPIC
+    libraries/time_dist-install_EXTRA_HC_OPTS += -fPIC
+    libraries/transformers_dist-install_EXTRA_HC_OPTS += -fPIC
+    libraries/unix_dist-install_EXTRA_HC_OPTS += -fPIC
+    libraries/vector_dist-install_EXTRA_HC_OPTS += -fPIC
+    libraries/xhtml_dist-install_EXTRA_HC_OPTS += -fPIC
+  '' + ( if enableIntegerSimple
+         then "libraries/integer-simple_dist-install_EXTRA_HC_OPTS += -fPIC"
+         else "libraries/integer-gmp_dist-install_EXTRA_HC_OPTS += -fPIC"
+       );
+
   buildMK = ''
     libraries/terminfo_CONFIGURE_OPTS += --configure-option=--with-curses-includes="${ncurses.dev}/include"
     libraries/terminfo_CONFIGURE_OPTS += --configure-option=--with-curses-libraries="${ncurses.out}/lib"
@@ -21,7 +63,7 @@ let
   '' else ''
     libraries/integer-gmp_CONFIGURE_OPTS += --configure-option=--with-gmp-libraries="${gmp.out}/lib"
     libraries/integer-gmp_CONFIGURE_OPTS += --configure-option=--with-gmp-includes="${gmp.dev}/include"
-  '');
+  '') + stdenv.lib.optionalString enableBootLibPIC picConfigString;
 
 in
 
diff --git a/pkgs/development/compilers/ghc/7.10.3.nix b/pkgs/development/compilers/ghc/7.10.3.nix
index eb8f1dddd19b..108ed69d4980 100644
--- a/pkgs/development/compilers/ghc/7.10.3.nix
+++ b/pkgs/development/compilers/ghc/7.10.3.nix
@@ -4,6 +4,8 @@
   # If enabled GHC will be build with the GPL-free but slower integer-simple
   # library instead of the faster but GPLed integer-gmp library.
 , enableIntegerSimple ? false, gmp
+  # Whether or not to build shipped libraries with position independent code.
+, enableBootLibPIC ? false
 }:
 
 let
@@ -44,8 +46,50 @@ stdenv.mkDerivation rec {
     export NIX_LDFLAGS+=" -no_dtrace_dof"
   '' + stdenv.lib.optionalString enableIntegerSimple ''
     echo "INTEGER_LIBRARY=integer-simple" > mk/build.mk
+  '' + stdenv.lib.optionalString  enableBootLibPIC ''
+      echo "${picConfigString}" >> mk/build.mk
   '';
 
+  picConfigString = ''
+    GhcRtsHcOpts += -fPIC
+    libraries/array_dist-install_EXTRA_HC_OPTS += -fPIC
+    libraries/base_dist-install_EXTRA_HC_OPTS += -fPIC
+    libraries/binary_dist-install_EXTRA_HC_OPTS += -fPIC
+    libraries/bytestring_dist-install_EXTRA_HC_OPTS += -fPIC
+    libraries/Cabal_dist-install_EXTRA_HC_OPTS += -fPIC
+    libraries/containers_dist-install_EXTRA_HC_OPTS += -fPIC
+    libraries/deepseq_dist-install_EXTRA_HC_OPTS += -fPIC
+    libraries/directory_dist-install_EXTRA_HC_OPTS += -fPIC
+    libraries/dph_dist-install_EXTRA_HC_OPTS += -fPIC
+    libraries/filepath_dist-install_EXTRA_HC_OPTS += -fPIC
+    libraries/ghc-boot_dist-install_EXTRA_HC_OPTS += -fPIC
+    libraries/ghc-boot-th_dist-install_EXTRA_HC_OPTS += -fPIC
+    libraries/ghc-compact_dist-install_EXTRA_HC_OPTS += -fPIC
+    libraries/ghc-prim_dist-install_EXTRA_HC_OPTS += -fPIC
+    libraries/haskeline_dist-install_EXTRA_HC_OPTS += -fPIC
+    libraries/hpc_dist-install_EXTRA_HC_OPTS += -fPIC
+    libraries/integer-gmp_dist-install_EXTRA_HC_OPTS += -fPIC
+    libraries/mtl_dist-install_EXTRA_HC_OPTS += -fPIC
+    libraries/parallel_dist-install_EXTRA_HC_OPTS += -fPIC
+    libraries/parsec_dist-install_EXTRA_HC_OPTS += -fPIC
+    libraries/pretty_dist-install_EXTRA_HC_OPTS += -fPIC
+    libraries/primitive_dist-install_EXTRA_HC_OPTS += -fPIC
+    libraries/process_dist-install_EXTRA_HC_OPTS += -fPIC
+    libraries/random_dist-install_EXTRA_HC_OPTS += -fPIC
+    libraries/stm_dist-install_EXTRA_HC_OPTS += -fPIC
+    libraries/template-haskell_dist-install_EXTRA_HC_OPTS += -fPIC
+    libraries/terminfo_dist-install_EXTRA_HC_OPTS += -fPIC
+    libraries/text_dist-install_EXTRA_HC_OPTS += -fPIC
+    libraries/time_dist-install_EXTRA_HC_OPTS += -fPIC
+    libraries/transformers_dist-install_EXTRA_HC_OPTS += -fPIC
+    libraries/unix_dist-install_EXTRA_HC_OPTS += -fPIC
+    libraries/vector_dist-install_EXTRA_HC_OPTS += -fPIC
+    libraries/xhtml_dist-install_EXTRA_HC_OPTS += -fPIC
+  '' + ( if enableIntegerSimple
+         then "libraries/integer-simple_dist-install_EXTRA_HC_OPTS += -fPIC"
+         else "libraries/integer-gmp_dist-install_EXTRA_HC_OPTS += -fPIC"
+       );
+
   configureFlags = [
     "--with-gcc=${stdenv.cc}/bin/cc"
     "--with-curses-includes=${ncurses.dev}/include" "--with-curses-libraries=${ncurses.out}/lib"
diff --git a/pkgs/development/compilers/ghc/7.2.2.nix b/pkgs/development/compilers/ghc/7.2.2.nix
index dd3b5cb2ebcb..b71aa596d76b 100644
--- a/pkgs/development/compilers/ghc/7.2.2.nix
+++ b/pkgs/development/compilers/ghc/7.2.2.nix
@@ -3,6 +3,8 @@
   # If enabled GHC will be build with the GPL-free but slower integer-simple
   # library instead of the faster but GPLed integer-gmp library.
 , enableIntegerSimple ? false, gmp
+  # Whether or not to build shipped libraries with position independent code.
+, enableBootLibPIC ? false
 }:
 
 stdenv.mkDerivation rec {
@@ -31,7 +33,47 @@ stdenv.mkDerivation rec {
   '' else ''
     libraries/integer-gmp_CONFIGURE_OPTS += --configure-option=--with-gmp-libraries="${gmp.out}/lib"
     libraries/integer-gmp_CONFIGURE_OPTS += --configure-option=--with-gmp-includes="${gmp.dev}/include"
-  '');
+  '') + stdenv.lib.optionalString enableBootLibPIC picConfigString;
+
+  picConfigString = ''
+    GhcRtsHcOpts += -fPIC
+    libraries/array_dist-install_EXTRA_HC_OPTS += -fPIC
+    libraries/base_dist-install_EXTRA_HC_OPTS += -fPIC
+    libraries/binary_dist-install_EXTRA_HC_OPTS += -fPIC
+    libraries/bytestring_dist-install_EXTRA_HC_OPTS += -fPIC
+    libraries/Cabal_dist-install_EXTRA_HC_OPTS += -fPIC
+    libraries/containers_dist-install_EXTRA_HC_OPTS += -fPIC
+    libraries/deepseq_dist-install_EXTRA_HC_OPTS += -fPIC
+    libraries/directory_dist-install_EXTRA_HC_OPTS += -fPIC
+    libraries/dph_dist-install_EXTRA_HC_OPTS += -fPIC
+    libraries/filepath_dist-install_EXTRA_HC_OPTS += -fPIC
+    libraries/ghc-boot_dist-install_EXTRA_HC_OPTS += -fPIC
+    libraries/ghc-boot-th_dist-install_EXTRA_HC_OPTS += -fPIC
+    libraries/ghc-compact_dist-install_EXTRA_HC_OPTS += -fPIC
+    libraries/ghc-prim_dist-install_EXTRA_HC_OPTS += -fPIC
+    libraries/haskeline_dist-install_EXTRA_HC_OPTS += -fPIC
+    libraries/hpc_dist-install_EXTRA_HC_OPTS += -fPIC
+    libraries/integer-gmp_dist-install_EXTRA_HC_OPTS += -fPIC
+    libraries/mtl_dist-install_EXTRA_HC_OPTS += -fPIC
+    libraries/parallel_dist-install_EXTRA_HC_OPTS += -fPIC
+    libraries/parsec_dist-install_EXTRA_HC_OPTS += -fPIC
+    libraries/pretty_dist-install_EXTRA_HC_OPTS += -fPIC
+    libraries/primitive_dist-install_EXTRA_HC_OPTS += -fPIC
+    libraries/process_dist-install_EXTRA_HC_OPTS += -fPIC
+    libraries/random_dist-install_EXTRA_HC_OPTS += -fPIC
+    libraries/stm_dist-install_EXTRA_HC_OPTS += -fPIC
+    libraries/template-haskell_dist-install_EXTRA_HC_OPTS += -fPIC
+    libraries/terminfo_dist-install_EXTRA_HC_OPTS += -fPIC
+    libraries/text_dist-install_EXTRA_HC_OPTS += -fPIC
+    libraries/time_dist-install_EXTRA_HC_OPTS += -fPIC
+    libraries/transformers_dist-install_EXTRA_HC_OPTS += -fPIC
+    libraries/unix_dist-install_EXTRA_HC_OPTS += -fPIC
+    libraries/vector_dist-install_EXTRA_HC_OPTS += -fPIC
+    libraries/xhtml_dist-install_EXTRA_HC_OPTS += -fPIC
+  '' + ( if enableIntegerSimple
+         then "libraries/integer-simple_dist-install_EXTRA_HC_OPTS += -fPIC"
+         else "libraries/integer-gmp_dist-install_EXTRA_HC_OPTS += -fPIC"
+       );
 
   preConfigure = ''
     echo "${buildMK}" > mk/build.mk
diff --git a/pkgs/development/compilers/ghc/7.4.2.nix b/pkgs/development/compilers/ghc/7.4.2.nix
index e5bc4724c9eb..986ac9fa38a1 100644
--- a/pkgs/development/compilers/ghc/7.4.2.nix
+++ b/pkgs/development/compilers/ghc/7.4.2.nix
@@ -3,6 +3,8 @@
   # If enabled GHC will be build with the GPL-free but slower integer-simple
   # library instead of the faster but GPLed integer-gmp library.
 , enableIntegerSimple ? false, gmp
+  # Whether or not to build shipped libraries with position independent code.
+, enableBootLibPIC ? false
 }:
 
 stdenv.mkDerivation rec {
@@ -32,7 +34,47 @@ stdenv.mkDerivation rec {
   '' else ''
     libraries/integer-gmp_CONFIGURE_OPTS += --configure-option=--with-gmp-libraries="${gmp.out}/lib"
     libraries/integer-gmp_CONFIGURE_OPTS += --configure-option=--with-gmp-includes="${gmp.dev}/include"
-  '');
+  '') + stdenv.lib.optionalString enableBootLibPIC picConfigString;
+
+  picConfigString = ''
+    GhcRtsHcOpts += -fPIC
+    libraries/array_dist-install_EXTRA_HC_OPTS += -fPIC
+    libraries/base_dist-install_EXTRA_HC_OPTS += -fPIC
+    libraries/binary_dist-install_EXTRA_HC_OPTS += -fPIC
+    libraries/bytestring_dist-install_EXTRA_HC_OPTS += -fPIC
+    libraries/Cabal_dist-install_EXTRA_HC_OPTS += -fPIC
+    libraries/containers_dist-install_EXTRA_HC_OPTS += -fPIC
+    libraries/deepseq_dist-install_EXTRA_HC_OPTS += -fPIC
+    libraries/directory_dist-install_EXTRA_HC_OPTS += -fPIC
+    libraries/dph_dist-install_EXTRA_HC_OPTS += -fPIC
+    libraries/filepath_dist-install_EXTRA_HC_OPTS += -fPIC
+    libraries/ghc-boot_dist-install_EXTRA_HC_OPTS += -fPIC
+    libraries/ghc-boot-th_dist-install_EXTRA_HC_OPTS += -fPIC
+    libraries/ghc-compact_dist-install_EXTRA_HC_OPTS += -fPIC
+    libraries/ghc-prim_dist-install_EXTRA_HC_OPTS += -fPIC
+    libraries/haskeline_dist-install_EXTRA_HC_OPTS += -fPIC
+    libraries/hpc_dist-install_EXTRA_HC_OPTS += -fPIC
+    libraries/integer-gmp_dist-install_EXTRA_HC_OPTS += -fPIC
+    libraries/mtl_dist-install_EXTRA_HC_OPTS += -fPIC
+    libraries/parallel_dist-install_EXTRA_HC_OPTS += -fPIC
+    libraries/parsec_dist-install_EXTRA_HC_OPTS += -fPIC
+    libraries/pretty_dist-install_EXTRA_HC_OPTS += -fPIC
+    libraries/primitive_dist-install_EXTRA_HC_OPTS += -fPIC
+    libraries/process_dist-install_EXTRA_HC_OPTS += -fPIC
+    libraries/random_dist-install_EXTRA_HC_OPTS += -fPIC
+    libraries/stm_dist-install_EXTRA_HC_OPTS += -fPIC
+    libraries/template-haskell_dist-install_EXTRA_HC_OPTS += -fPIC
+    libraries/terminfo_dist-install_EXTRA_HC_OPTS += -fPIC
+    libraries/text_dist-install_EXTRA_HC_OPTS += -fPIC
+    libraries/time_dist-install_EXTRA_HC_OPTS += -fPIC
+    libraries/transformers_dist-install_EXTRA_HC_OPTS += -fPIC
+    libraries/unix_dist-install_EXTRA_HC_OPTS += -fPIC
+    libraries/vector_dist-install_EXTRA_HC_OPTS += -fPIC
+    libraries/xhtml_dist-install_EXTRA_HC_OPTS += -fPIC
+  '' + ( if enableIntegerSimple
+         then "libraries/integer-simple_dist-install_EXTRA_HC_OPTS += -fPIC"
+         else "libraries/integer-gmp_dist-install_EXTRA_HC_OPTS += -fPIC"
+       );
 
   preConfigure = ''
     echo "${buildMK}" > mk/build.mk
diff --git a/pkgs/development/compilers/ghc/7.6.3.nix b/pkgs/development/compilers/ghc/7.6.3.nix
index 5f951936046f..e1acdcd35dce 100644
--- a/pkgs/development/compilers/ghc/7.6.3.nix
+++ b/pkgs/development/compilers/ghc/7.6.3.nix
@@ -3,6 +3,8 @@
   # If enabled GHC will be build with the GPL-free but slower integer-simple
   # library instead of the faster but GPLed integer-gmp library.
 , enableIntegerSimple ? false, gmp
+  # Whether or not to build shipped libraries with position independent code.
+, enableBootLibPIC ? false
 }:
 
 let
@@ -43,7 +45,47 @@ in stdenv.mkDerivation rec {
   '' else ''
     libraries/integer-gmp_CONFIGURE_OPTS += --configure-option=--with-gmp-libraries="${gmp.out}/lib"
     libraries/integer-gmp_CONFIGURE_OPTS += --configure-option=--with-gmp-includes="${gmp.dev}/include"
-  '');
+  '') + stdenv.lib.optionalString enableBootLibPIC picConfigString;
+
+  picConfigString = ''
+    GhcRtsHcOpts += -fPIC
+    libraries/array_dist-install_EXTRA_HC_OPTS += -fPIC
+    libraries/base_dist-install_EXTRA_HC_OPTS += -fPIC
+    libraries/binary_dist-install_EXTRA_HC_OPTS += -fPIC
+    libraries/bytestring_dist-install_EXTRA_HC_OPTS += -fPIC
+    libraries/Cabal_dist-install_EXTRA_HC_OPTS += -fPIC
+    libraries/containers_dist-install_EXTRA_HC_OPTS += -fPIC
+    libraries/deepseq_dist-install_EXTRA_HC_OPTS += -fPIC
+    libraries/directory_dist-install_EXTRA_HC_OPTS += -fPIC
+    libraries/dph_dist-install_EXTRA_HC_OPTS += -fPIC
+    libraries/filepath_dist-install_EXTRA_HC_OPTS += -fPIC
+    libraries/ghc-boot_dist-install_EXTRA_HC_OPTS += -fPIC
+    libraries/ghc-boot-th_dist-install_EXTRA_HC_OPTS += -fPIC
+    libraries/ghc-compact_dist-install_EXTRA_HC_OPTS += -fPIC
+    libraries/ghc-prim_dist-install_EXTRA_HC_OPTS += -fPIC
+    libraries/haskeline_dist-install_EXTRA_HC_OPTS += -fPIC
+    libraries/hpc_dist-install_EXTRA_HC_OPTS += -fPIC
+    libraries/integer-gmp_dist-install_EXTRA_HC_OPTS += -fPIC
+    libraries/mtl_dist-install_EXTRA_HC_OPTS += -fPIC
+    libraries/parallel_dist-install_EXTRA_HC_OPTS += -fPIC
+    libraries/parsec_dist-install_EXTRA_HC_OPTS += -fPIC
+    libraries/pretty_dist-install_EXTRA_HC_OPTS += -fPIC
+    libraries/primitive_dist-install_EXTRA_HC_OPTS += -fPIC
+    libraries/process_dist-install_EXTRA_HC_OPTS += -fPIC
+    libraries/random_dist-install_EXTRA_HC_OPTS += -fPIC
+    libraries/stm_dist-install_EXTRA_HC_OPTS += -fPIC
+    libraries/template-haskell_dist-install_EXTRA_HC_OPTS += -fPIC
+    libraries/terminfo_dist-install_EXTRA_HC_OPTS += -fPIC
+    libraries/text_dist-install_EXTRA_HC_OPTS += -fPIC
+    libraries/time_dist-install_EXTRA_HC_OPTS += -fPIC
+    libraries/transformers_dist-install_EXTRA_HC_OPTS += -fPIC
+    libraries/unix_dist-install_EXTRA_HC_OPTS += -fPIC
+    libraries/vector_dist-install_EXTRA_HC_OPTS += -fPIC
+    libraries/xhtml_dist-install_EXTRA_HC_OPTS += -fPIC
+  '' + ( if enableIntegerSimple
+         then "libraries/integer-simple_dist-install_EXTRA_HC_OPTS += -fPIC"
+         else "libraries/integer-gmp_dist-install_EXTRA_HC_OPTS += -fPIC"
+       );
 
   preConfigure = ''
     echo "${buildMK}" > mk/build.mk
diff --git a/pkgs/development/compilers/ghc/7.8.3.nix b/pkgs/development/compilers/ghc/7.8.3.nix
index 50b0108861f0..58fdd4c85357 100644
--- a/pkgs/development/compilers/ghc/7.8.3.nix
+++ b/pkgs/development/compilers/ghc/7.8.3.nix
@@ -3,6 +3,8 @@
   # If enabled GHC will be build with the GPL-free but slower integer-simple
   # library instead of the faster but GPLed integer-gmp library.
 , enableIntegerSimple ? false, gmp
+  # Whether or not to build shipped libraries with position independent code.
+, enableBootLibPIC ? false
 }:
 
 stdenv.mkDerivation rec {
@@ -34,7 +36,47 @@ stdenv.mkDerivation rec {
   '' else ''
     libraries/integer-gmp_CONFIGURE_OPTS += --configure-option=--with-gmp-libraries="${gmp.out}/lib"
     libraries/integer-gmp_CONFIGURE_OPTS += --configure-option=--with-gmp-includes="${gmp.dev}/include"
-  '');
+  '') + stdenv.lib.optionalString enableBootLibPIC picConfigString;
+
+  picConfigString = ''
+    GhcRtsHcOpts += -fPIC
+    libraries/array_dist-install_EXTRA_HC_OPTS += -fPIC
+    libraries/base_dist-install_EXTRA_HC_OPTS += -fPIC
+    libraries/binary_dist-install_EXTRA_HC_OPTS += -fPIC
+    libraries/bytestring_dist-install_EXTRA_HC_OPTS += -fPIC
+    libraries/Cabal_dist-install_EXTRA_HC_OPTS += -fPIC
+    libraries/containers_dist-install_EXTRA_HC_OPTS += -fPIC
+    libraries/deepseq_dist-install_EXTRA_HC_OPTS += -fPIC
+    libraries/directory_dist-install_EXTRA_HC_OPTS += -fPIC
+    libraries/dph_dist-install_EXTRA_HC_OPTS += -fPIC
+    libraries/filepath_dist-install_EXTRA_HC_OPTS += -fPIC
+    libraries/ghc-boot_dist-install_EXTRA_HC_OPTS += -fPIC
+    libraries/ghc-boot-th_dist-install_EXTRA_HC_OPTS += -fPIC
+    libraries/ghc-compact_dist-install_EXTRA_HC_OPTS += -fPIC
+    libraries/ghc-prim_dist-install_EXTRA_HC_OPTS += -fPIC
+    libraries/haskeline_dist-install_EXTRA_HC_OPTS += -fPIC
+    libraries/hpc_dist-install_EXTRA_HC_OPTS += -fPIC
+    libraries/integer-gmp_dist-install_EXTRA_HC_OPTS += -fPIC
+    libraries/mtl_dist-install_EXTRA_HC_OPTS += -fPIC
+    libraries/parallel_dist-install_EXTRA_HC_OPTS += -fPIC
+    libraries/parsec_dist-install_EXTRA_HC_OPTS += -fPIC
+    libraries/pretty_dist-install_EXTRA_HC_OPTS += -fPIC
+    libraries/primitive_dist-install_EXTRA_HC_OPTS += -fPIC
+    libraries/process_dist-install_EXTRA_HC_OPTS += -fPIC
+    libraries/random_dist-install_EXTRA_HC_OPTS += -fPIC
+    libraries/stm_dist-install_EXTRA_HC_OPTS += -fPIC
+    libraries/template-haskell_dist-install_EXTRA_HC_OPTS += -fPIC
+    libraries/terminfo_dist-install_EXTRA_HC_OPTS += -fPIC
+    libraries/text_dist-install_EXTRA_HC_OPTS += -fPIC
+    libraries/time_dist-install_EXTRA_HC_OPTS += -fPIC
+    libraries/transformers_dist-install_EXTRA_HC_OPTS += -fPIC
+    libraries/unix_dist-install_EXTRA_HC_OPTS += -fPIC
+    libraries/vector_dist-install_EXTRA_HC_OPTS += -fPIC
+    libraries/xhtml_dist-install_EXTRA_HC_OPTS += -fPIC
+  '' + ( if enableIntegerSimple
+         then "libraries/integer-simple_dist-install_EXTRA_HC_OPTS += -fPIC"
+         else "libraries/integer-gmp_dist-install_EXTRA_HC_OPTS += -fPIC"
+       );
 
   preConfigure = ''
     echo "${buildMK}" > mk/build.mk
diff --git a/pkgs/development/compilers/ghc/7.8.4.nix b/pkgs/development/compilers/ghc/7.8.4.nix
index 5a380c75c69f..d19f6350c796 100644
--- a/pkgs/development/compilers/ghc/7.8.4.nix
+++ b/pkgs/development/compilers/ghc/7.8.4.nix
@@ -3,6 +3,8 @@
   # If enabled GHC will be build with the GPL-free but slower integer-simple
   # library instead of the faster but GPLed integer-gmp library.
 , enableIntegerSimple ? false, gmp
+  # Whether or not to build shipped libraries with position independent code.
+, enableBootLibPIC ? false
 }:
 
 stdenv.mkDerivation (rec {
@@ -34,7 +36,47 @@ stdenv.mkDerivation (rec {
   '' else ''
     libraries/integer-gmp_CONFIGURE_OPTS += --configure-option=--with-gmp-libraries="${gmp.out}/lib"
     libraries/integer-gmp_CONFIGURE_OPTS += --configure-option=--with-gmp-includes="${gmp.dev}/include"
-  '');
+  '') + stdenv.lib.optionalString enableBootLibPIC picConfigString;
+
+  picConfigString = ''
+    GhcRtsHcOpts += -fPIC
+    libraries/array_dist-install_EXTRA_HC_OPTS += -fPIC
+    libraries/base_dist-install_EXTRA_HC_OPTS += -fPIC
+    libraries/binary_dist-install_EXTRA_HC_OPTS += -fPIC
+    libraries/bytestring_dist-install_EXTRA_HC_OPTS += -fPIC
+    libraries/Cabal_dist-install_EXTRA_HC_OPTS += -fPIC
+    libraries/containers_dist-install_EXTRA_HC_OPTS += -fPIC
+    libraries/deepseq_dist-install_EXTRA_HC_OPTS += -fPIC
+    libraries/directory_dist-install_EXTRA_HC_OPTS += -fPIC
+    libraries/dph_dist-install_EXTRA_HC_OPTS += -fPIC
+    libraries/filepath_dist-install_EXTRA_HC_OPTS += -fPIC
+    libraries/ghc-boot_dist-install_EXTRA_HC_OPTS += -fPIC
+    libraries/ghc-boot-th_dist-install_EXTRA_HC_OPTS += -fPIC
+    libraries/ghc-compact_dist-install_EXTRA_HC_OPTS += -fPIC
+    libraries/ghc-prim_dist-install_EXTRA_HC_OPTS += -fPIC
+    libraries/haskeline_dist-install_EXTRA_HC_OPTS += -fPIC
+    libraries/hpc_dist-install_EXTRA_HC_OPTS += -fPIC
+    libraries/integer-gmp_dist-install_EXTRA_HC_OPTS += -fPIC
+    libraries/mtl_dist-install_EXTRA_HC_OPTS += -fPIC
+    libraries/parallel_dist-install_EXTRA_HC_OPTS += -fPIC
+    libraries/parsec_dist-install_EXTRA_HC_OPTS += -fPIC
+    libraries/pretty_dist-install_EXTRA_HC_OPTS += -fPIC
+    libraries/primitive_dist-install_EXTRA_HC_OPTS += -fPIC
+    libraries/process_dist-install_EXTRA_HC_OPTS += -fPIC
+    libraries/random_dist-install_EXTRA_HC_OPTS += -fPIC
+    libraries/stm_dist-install_EXTRA_HC_OPTS += -fPIC
+    libraries/template-haskell_dist-install_EXTRA_HC_OPTS += -fPIC
+    libraries/terminfo_dist-install_EXTRA_HC_OPTS += -fPIC
+    libraries/text_dist-install_EXTRA_HC_OPTS += -fPIC
+    libraries/time_dist-install_EXTRA_HC_OPTS += -fPIC
+    libraries/transformers_dist-install_EXTRA_HC_OPTS += -fPIC
+    libraries/unix_dist-install_EXTRA_HC_OPTS += -fPIC
+    libraries/vector_dist-install_EXTRA_HC_OPTS += -fPIC
+    libraries/xhtml_dist-install_EXTRA_HC_OPTS += -fPIC
+  '' + ( if enableIntegerSimple
+         then "libraries/integer-simple_dist-install_EXTRA_HC_OPTS += -fPIC"
+         else "libraries/integer-gmp_dist-install_EXTRA_HC_OPTS += -fPIC"
+       );
 
   preConfigure = ''
     echo "${buildMK}" > mk/build.mk
diff --git a/pkgs/development/compilers/ghc/8.0.2.nix b/pkgs/development/compilers/ghc/8.0.2.nix
index e50a8df7352d..d94647dd75b7 100644
--- a/pkgs/development/compilers/ghc/8.0.2.nix
+++ b/pkgs/development/compilers/ghc/8.0.2.nix
@@ -5,6 +5,8 @@
   # library instead of the faster but GPLed integer-gmp library.
 , enableIntegerSimple ? false, gmp
 , cross ? null
+  # Whether or not to build shipped libraries with position independent code.
+, enableBootLibPIC ? false
 }:
 
 let
@@ -37,8 +39,50 @@ stdenv.mkDerivation rec {
     export NIX_LDFLAGS+=" -no_dtrace_dof"
   '' + stdenv.lib.optionalString enableIntegerSimple ''
     echo "INTEGER_LIBRARY=integer-simple" > mk/build.mk
+  '' + stdenv.lib.optionalString  enableBootLibPIC ''
+      echo "${picConfigString}" >> mk/build.mk
   '';
 
+  picConfigString = ''
+    GhcRtsHcOpts += -fPIC
+    libraries/array_dist-install_EXTRA_HC_OPTS += -fPIC
+    libraries/base_dist-install_EXTRA_HC_OPTS += -fPIC
+    libraries/binary_dist-install_EXTRA_HC_OPTS += -fPIC
+    libraries/bytestring_dist-install_EXTRA_HC_OPTS += -fPIC
+    libraries/Cabal_dist-install_EXTRA_HC_OPTS += -fPIC
+    libraries/containers_dist-install_EXTRA_HC_OPTS += -fPIC
+    libraries/deepseq_dist-install_EXTRA_HC_OPTS += -fPIC
+    libraries/directory_dist-install_EXTRA_HC_OPTS += -fPIC
+    libraries/dph_dist-install_EXTRA_HC_OPTS += -fPIC
+    libraries/filepath_dist-install_EXTRA_HC_OPTS += -fPIC
+    libraries/ghc-boot_dist-install_EXTRA_HC_OPTS += -fPIC
+    libraries/ghc-boot-th_dist-install_EXTRA_HC_OPTS += -fPIC
+    libraries/ghc-compact_dist-install_EXTRA_HC_OPTS += -fPIC
+    libraries/ghc-prim_dist-install_EXTRA_HC_OPTS += -fPIC
+    libraries/haskeline_dist-install_EXTRA_HC_OPTS += -fPIC
+    libraries/hpc_dist-install_EXTRA_HC_OPTS += -fPIC
+    libraries/integer-gmp_dist-install_EXTRA_HC_OPTS += -fPIC
+    libraries/mtl_dist-install_EXTRA_HC_OPTS += -fPIC
+    libraries/parallel_dist-install_EXTRA_HC_OPTS += -fPIC
+    libraries/parsec_dist-install_EXTRA_HC_OPTS += -fPIC
+    libraries/pretty_dist-install_EXTRA_HC_OPTS += -fPIC
+    libraries/primitive_dist-install_EXTRA_HC_OPTS += -fPIC
+    libraries/process_dist-install_EXTRA_HC_OPTS += -fPIC
+    libraries/random_dist-install_EXTRA_HC_OPTS += -fPIC
+    libraries/stm_dist-install_EXTRA_HC_OPTS += -fPIC
+    libraries/template-haskell_dist-install_EXTRA_HC_OPTS += -fPIC
+    libraries/terminfo_dist-install_EXTRA_HC_OPTS += -fPIC
+    libraries/text_dist-install_EXTRA_HC_OPTS += -fPIC
+    libraries/time_dist-install_EXTRA_HC_OPTS += -fPIC
+    libraries/transformers_dist-install_EXTRA_HC_OPTS += -fPIC
+    libraries/unix_dist-install_EXTRA_HC_OPTS += -fPIC
+    libraries/vector_dist-install_EXTRA_HC_OPTS += -fPIC
+    libraries/xhtml_dist-install_EXTRA_HC_OPTS += -fPIC
+  '' + ( if enableIntegerSimple
+         then "libraries/integer-simple_dist-install_EXTRA_HC_OPTS += -fPIC"
+         else "libraries/integer-gmp_dist-install_EXTRA_HC_OPTS += -fPIC"
+       );
+
   configureFlags = [
     "--with-gcc=${stdenv.cc}/bin/cc"
     "--with-curses-includes=${ncurses.dev}/include" "--with-curses-libraries=${ncurses.out}/lib"
diff --git a/pkgs/development/compilers/ghc/8.2.1.nix b/pkgs/development/compilers/ghc/8.2.1.nix
index dde56df81313..5c608c8603af 100644
--- a/pkgs/development/compilers/ghc/8.2.1.nix
+++ b/pkgs/development/compilers/ghc/8.2.1.nix
@@ -5,12 +5,54 @@
   # If enabled GHC will be build with the GPL-free but slower integer-simple
   # library instead of the faster but GPLed integer-gmp library.
 , enableIntegerSimple ? false, gmp
+  # Whether or not to build shipped libraries with position independent code.
+, enableBootLibPIC ? false
 }:
 
 let
   inherit (bootPkgs) ghc;
   version = "8.2.1";
 
+  picConfigString = ''
+    GhcRtsHcOpts += -fPIC
+    libraries/array_dist-install_EXTRA_HC_OPTS += -fPIC
+    libraries/base_dist-install_EXTRA_HC_OPTS += -fPIC
+    libraries/binary_dist-install_EXTRA_HC_OPTS += -fPIC
+    libraries/bytestring_dist-install_EXTRA_HC_OPTS += -fPIC
+    libraries/Cabal_dist-install_EXTRA_HC_OPTS += -fPIC
+    libraries/containers_dist-install_EXTRA_HC_OPTS += -fPIC
+    libraries/deepseq_dist-install_EXTRA_HC_OPTS += -fPIC
+    libraries/directory_dist-install_EXTRA_HC_OPTS += -fPIC
+    libraries/dph_dist-install_EXTRA_HC_OPTS += -fPIC
+    libraries/filepath_dist-install_EXTRA_HC_OPTS += -fPIC
+    libraries/ghc-boot_dist-install_EXTRA_HC_OPTS += -fPIC
+    libraries/ghc-boot-th_dist-install_EXTRA_HC_OPTS += -fPIC
+    libraries/ghc-compact_dist-install_EXTRA_HC_OPTS += -fPIC
+    libraries/ghc-prim_dist-install_EXTRA_HC_OPTS += -fPIC
+    libraries/haskeline_dist-install_EXTRA_HC_OPTS += -fPIC
+    libraries/hpc_dist-install_EXTRA_HC_OPTS += -fPIC
+    libraries/integer-gmp_dist-install_EXTRA_HC_OPTS += -fPIC
+    libraries/mtl_dist-install_EXTRA_HC_OPTS += -fPIC
+    libraries/parallel_dist-install_EXTRA_HC_OPTS += -fPIC
+    libraries/parsec_dist-install_EXTRA_HC_OPTS += -fPIC
+    libraries/pretty_dist-install_EXTRA_HC_OPTS += -fPIC
+    libraries/primitive_dist-install_EXTRA_HC_OPTS += -fPIC
+    libraries/process_dist-install_EXTRA_HC_OPTS += -fPIC
+    libraries/random_dist-install_EXTRA_HC_OPTS += -fPIC
+    libraries/stm_dist-install_EXTRA_HC_OPTS += -fPIC
+    libraries/template-haskell_dist-install_EXTRA_HC_OPTS += -fPIC
+    libraries/terminfo_dist-install_EXTRA_HC_OPTS += -fPIC
+    libraries/text_dist-install_EXTRA_HC_OPTS += -fPIC
+    libraries/time_dist-install_EXTRA_HC_OPTS += -fPIC
+    libraries/transformers_dist-install_EXTRA_HC_OPTS += -fPIC
+    libraries/unix_dist-install_EXTRA_HC_OPTS += -fPIC
+    libraries/vector_dist-install_EXTRA_HC_OPTS += -fPIC
+    libraries/xhtml_dist-install_EXTRA_HC_OPTS += -fPIC
+  '' + ( if enableIntegerSimple
+         then "libraries/integer-simple_dist-install_EXTRA_HC_OPTS += -fPIC"
+         else "libraries/integer-gmp_dist-install_EXTRA_HC_OPTS += -fPIC"
+       );
+
   commonBuildInputs = [ alex autoconf automake ghc happy hscolour perl python3 sphinx ];
   commonPreConfigure =  ''
     sed -i -e 's|-isysroot /Developer/SDKs/MacOSX10.5.sdk||' configure
@@ -20,6 +62,8 @@ let
     export NIX_LDFLAGS+=" -no_dtrace_dof"
   '' + stdenv.lib.optionalString enableIntegerSimple ''
     echo "INTEGER_LIBRARY=integer-simple" > mk/build.mk
+  '' + stdenv.lib.optionalString  enableBootLibPIC ''
+      echo "${picConfigString}" >> mk/build.mk
   '';
 in stdenv.mkDerivation (rec {
   inherit version;
diff --git a/pkgs/development/compilers/ghc/head.nix b/pkgs/development/compilers/ghc/head.nix
index 362b4895b7e3..ff253dc42a65 100644
--- a/pkgs/development/compilers/ghc/head.nix
+++ b/pkgs/development/compilers/ghc/head.nix
@@ -5,6 +5,8 @@
   # If enabled GHC will be build with the GPL-free but slower integer-simple
   # library instead of the faster but GPLed integer-gmp library.
 , enableIntegerSimple ? false, gmp
+  # Whether or not to build shipped libraries with position independent code.
+, enableBootLibPIC ? false
 , version ? "8.3.20170808"
 }:
 
@@ -15,6 +17,46 @@ let
 
   rev = "14457cf6a50f708eecece8f286f08687791d51f7";
 
+  picConfigString = ''
+    GhcRtsHcOpts += -fPIC
+    libraries/array_dist-install_EXTRA_HC_OPTS += -fPIC
+    libraries/base_dist-install_EXTRA_HC_OPTS += -fPIC
+    libraries/binary_dist-install_EXTRA_HC_OPTS += -fPIC
+    libraries/bytestring_dist-install_EXTRA_HC_OPTS += -fPIC
+    libraries/Cabal_dist-install_EXTRA_HC_OPTS += -fPIC
+    libraries/containers_dist-install_EXTRA_HC_OPTS += -fPIC
+    libraries/deepseq_dist-install_EXTRA_HC_OPTS += -fPIC
+    libraries/directory_dist-install_EXTRA_HC_OPTS += -fPIC
+    libraries/dph_dist-install_EXTRA_HC_OPTS += -fPIC
+    libraries/filepath_dist-install_EXTRA_HC_OPTS += -fPIC
+    libraries/ghc-boot_dist-install_EXTRA_HC_OPTS += -fPIC
+    libraries/ghc-boot-th_dist-install_EXTRA_HC_OPTS += -fPIC
+    libraries/ghc-compact_dist-install_EXTRA_HC_OPTS += -fPIC
+    libraries/ghc-prim_dist-install_EXTRA_HC_OPTS += -fPIC
+    libraries/haskeline_dist-install_EXTRA_HC_OPTS += -fPIC
+    libraries/hpc_dist-install_EXTRA_HC_OPTS += -fPIC
+    libraries/integer-gmp_dist-install_EXTRA_HC_OPTS += -fPIC
+    libraries/mtl_dist-install_EXTRA_HC_OPTS += -fPIC
+    libraries/parallel_dist-install_EXTRA_HC_OPTS += -fPIC
+    libraries/parsec_dist-install_EXTRA_HC_OPTS += -fPIC
+    libraries/pretty_dist-install_EXTRA_HC_OPTS += -fPIC
+    libraries/primitive_dist-install_EXTRA_HC_OPTS += -fPIC
+    libraries/process_dist-install_EXTRA_HC_OPTS += -fPIC
+    libraries/random_dist-install_EXTRA_HC_OPTS += -fPIC
+    libraries/stm_dist-install_EXTRA_HC_OPTS += -fPIC
+    libraries/template-haskell_dist-install_EXTRA_HC_OPTS += -fPIC
+    libraries/terminfo_dist-install_EXTRA_HC_OPTS += -fPIC
+    libraries/text_dist-install_EXTRA_HC_OPTS += -fPIC
+    libraries/time_dist-install_EXTRA_HC_OPTS += -fPIC
+    libraries/transformers_dist-install_EXTRA_HC_OPTS += -fPIC
+    libraries/unix_dist-install_EXTRA_HC_OPTS += -fPIC
+    libraries/vector_dist-install_EXTRA_HC_OPTS += -fPIC
+    libraries/xhtml_dist-install_EXTRA_HC_OPTS += -fPIC
+  '' + ( if enableIntegerSimple
+         then "libraries/integer-simple_dist-install_EXTRA_HC_OPTS += -fPIC"
+         else "libraries/integer-gmp_dist-install_EXTRA_HC_OPTS += -fPIC"
+       );
+
   commonPreConfigure =  ''
     echo ${version} >VERSION
     echo ${rev} >GIT_COMMIT_ID
@@ -26,7 +68,10 @@ let
     export NIX_LDFLAGS+=" -no_dtrace_dof"
   '' + stdenv.lib.optionalString enableIntegerSimple ''
     echo "INTEGER_LIBRARY=integer-simple" > mk/build.mk
+  '' + stdenv.lib.optionalString  enableBootLibPIC ''
+      echo "${picConfigString}" >> mk/build.mk
   '';
+
 in stdenv.mkDerivation (rec {
   inherit version rev;
   name = "ghc-${version}";
