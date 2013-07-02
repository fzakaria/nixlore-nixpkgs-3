From: "Sergey Mironov" <grrwlf@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pic32-gcc: add cross-compiler for pic32mx processors
Date: Tue, 02 Jul 2013 05:21:36 +0000
Message-ID: <705.patch.e32f9d252b9f@nixpkgs.nixlore.dev>
In-Reply-To: <705@nixpkgs.nixlore.dev>
References: <705@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/705/commits/e32f9d252b9f1b506719ab20d527675aa920c2dc
X-GitHub-Login: sergei-mironov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/misc/pic32-gcc/default.nix | 59 +++++++++++++++++++++
 pkgs/top-level/all-packages.nix             |  2 +
 2 files changed, 61 insertions(+)
 create mode 100644 pkgs/development/misc/pic32-gcc/default.nix

diff --git a/pkgs/development/misc/pic32-gcc/default.nix b/pkgs/development/misc/pic32-gcc/default.nix
new file mode 100644
index 000000000000..cfc2c4b138bc
--- /dev/null
+++ b/pkgs/development/misc/pic32-gcc/default.nix
@@ -0,0 +1,59 @@
+{ stdenv, fetchsvn, coreutils, gnumake, gcc, gnutar, bzip2
+  , gnugrep, gnused, gawk, diffutils, patch
+  , gmp, mpfr, mpc, bison, flex, writeTextFile }:
+
+stdenv.mkDerivation rec {
+  name = "pic32-gcc";
+
+  version = "v105";
+
+  src = fetchsvn {
+    url = "svn://svn.code.sf.net/p/microchipopen/code/ccompiler4pic32/src/branches/${version}-freeze";
+    sha256 = "1vc6f8zdci5qsxk331anr0xkpd2g88nidsxj36dn9qx723s7c1qd";
+  };
+
+  envPATH = stdenv.lib.makeSearchPath "bin" [
+    coreutils gnumake gnutar bzip2 gnugrep
+    gnused gawk diffutils patch bison flex
+    gcc
+  ];
+
+  builder = writeTextFile {
+    name = "pic32-gcc-builder";
+    text =  ''
+      PATH=$envPATH
+
+      # FIXME: Probably will break if cross-compiling NixOS
+      # FIXME: Figure out how to do it in a more saner way
+      for i in `cat ${gcc}/nix-support/propagated-user-env-packages` \
+               `cat ${bison}/nix-support/propagated-native-build-inputs` ; do
+        echo adding $i
+        PATH=$PATH:$i/bin
+      done
+
+      mkdir -p "$out"
+      export > env-vars
+
+      # Following flags were taken from 
+      # http://sourceforge.net/p/microchipopen/code/40/tree/ccompiler4pic32/buildscripts/trunk/build.sh
+      # buildscript, provided by microchip.
+      $src/configure --target=pic32mx --program-prefix=pic32- --enable-languages=c --prefix=$out --libexecdir=$out/pic32mx/bin --disable-nls --disable-tui --disable-gdbtk --disable-shared --enable-static --disable-threads --disable-bootstrap --with-dwarf2 --enable-multilib --enable-sim --without-headers --with-lib-path=: --with-pkgversion="Unsupported community build of C Compiler for PIC32 v1.10b" --with-bugurl="http://www.microchipopen.com"
+
+      make clean all install
+    '';
+  };
+
+  meta = { 
+      license = stdenv.lib.licenses.gpl2;
+      platforms = stdenv.lib.platforms.linux;
+      maintainers = [ stdenv.lib.maintainers.smironov ];
+      description = "pic32mx gcc cross-compiler";
+      homepage = ["http://sourceforge.net/p/microchipopen/code/40/tree/ccompiler4pic32/"];
+      longDescription = ''
+        GCC compiler for pic32, obtained from Microchip Open repositories. It does not
+        include pic headers (pic32xxxx.h and others), they may be obtained from the
+        proprietary xc32 distribution.
+      '';
+  };
+}
+
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 1db460827c5c..642e29debc6f 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -3129,6 +3129,8 @@ let
 
   avrgcclibc = callPackage ../development/misc/avr-gcc-with-avr-libc {};
 
+  pic32gcc = callPackage ../development/misc/pic32-gcc {};
+
   avr8burnomat = callPackage ../development/misc/avr8-burn-omat { };
 
   sourceFromHead = import ../build-support/source-from-head-fun.nix {
