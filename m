From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] haskell.compiler.ghc622Bootstrap: support aarch64-linux and riscv64-linux
Date: Mon, 21 Dec 2026 10:47:37 +0000
Message-ID: <605430.patch.309b391554d8@nixpkgs.nixlore.dev>
In-Reply-To: <605430@nixpkgs.nixlore.dev>
References: <605430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605430/commits/309b391554d8ba74df39322f6564f5b448e7617e
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: T3 Code (Claude Opus 5.5)
---
 .../6.2.2/configure-aarch64-riscv64.patch     | 59 +++++++++++++++++++
 .../compilers/ghc/bootstrap/6.2.2/default.nix |  5 +-
 .../compilers/ghc/bootstrap/6.2.2/inst.nix    | 19 ++++--
 .../6.2.2/rts-heap-base-aarch64-riscv64.patch | 25 ++++++++
 .../compilers/ghc/bootstrap/6.2.2/rts.nix     | 14 +++--
 .../compilers/ghc/bootstrap/6.2.2/tree.nix    | 14 ++++-
 .../compilers/ghc/bootstrap/default.nix       |  6 +-
 7 files changed, 128 insertions(+), 14 deletions(-)
 create mode 100644 pkgs/development/compilers/ghc/bootstrap/6.2.2/configure-aarch64-riscv64.patch
 create mode 100644 pkgs/development/compilers/ghc/bootstrap/6.2.2/rts-heap-base-aarch64-riscv64.patch

diff --git a/pkgs/development/compilers/ghc/bootstrap/6.2.2/configure-aarch64-riscv64.patch b/pkgs/development/compilers/ghc/bootstrap/6.2.2/configure-aarch64-riscv64.patch
new file mode 100644
index 000000000000..175e955a7129
--- /dev/null
+++ b/pkgs/development/compilers/ghc/bootstrap/6.2.2/configure-aarch64-riscv64.patch
@@ -0,0 +1,59 @@
+aarch64 and riscv64 Linux entries in configure's platform table, which
+predates both and otherwise stops with "Unrecognised platform".  They are the
+x86_64-*-linux* entry with the architecture changed.  configure is patched
+after configure.ac, so that make does not try to regenerate it.
+
+--- a/configure.ac
++++ b/configure.ac
+@@ -233,6 +233,24 @@
+         HostVendor_CPP='unknown'
+         HostOS_CPP='linux'
+ 	;;
++aarch64-*-linux*)
++        HostPlatform=aarch64-unknown-linux
++        TargetPlatform=aarch64-unknown-linux
++        BuildPlatform=aarch64-unknown-linux
++        HostPlatform_CPP='aarch64_unknown_linux'
++        HostArch_CPP='aarch64'
++        HostVendor_CPP='unknown'
++        HostOS_CPP='linux'
++        ;;
++riscv64-*-linux*)
++        HostPlatform=riscv64-unknown-linux
++        TargetPlatform=riscv64-unknown-linux
++        BuildPlatform=riscv64-unknown-linux
++        HostPlatform_CPP='riscv64_unknown_linux'
++        HostArch_CPP='riscv64'
++        HostVendor_CPP='unknown'
++        HostOS_CPP='linux'
++        ;;
+ m68k-*-linux*)
+         HostPlatform=m68k-unknown-linux # hack again
+         TargetPlatform=m68k-unknown-linux                    
+--- a/configure
++++ b/configure
+@@ -1634,6 +1634,24 @@
+         HostVendor_CPP='unknown'
+         HostOS_CPP='linux'
+ 	;;
++aarch64-*-linux*)
++        HostPlatform=aarch64-unknown-linux
++        TargetPlatform=aarch64-unknown-linux
++        BuildPlatform=aarch64-unknown-linux
++        HostPlatform_CPP='aarch64_unknown_linux'
++        HostArch_CPP='aarch64'
++        HostVendor_CPP='unknown'
++        HostOS_CPP='linux'
++        ;;
++riscv64-*-linux*)
++        HostPlatform=riscv64-unknown-linux
++        TargetPlatform=riscv64-unknown-linux
++        BuildPlatform=riscv64-unknown-linux
++        HostPlatform_CPP='riscv64_unknown_linux'
++        HostArch_CPP='riscv64'
++        HostVendor_CPP='unknown'
++        HostOS_CPP='linux'
++        ;;
+ m68k-*-linux*)
+         HostPlatform=m68k-unknown-linux # hack again
+         TargetPlatform=m68k-unknown-linux
diff --git a/pkgs/development/compilers/ghc/bootstrap/6.2.2/default.nix b/pkgs/development/compilers/ghc/bootstrap/6.2.2/default.nix
index 62e8a8f43a51..7fe55155a9ea 100644
--- a/pkgs/development/compilers/ghc/bootstrap/6.2.2/default.nix
+++ b/pkgs/development/compilers/ghc/bootstrap/6.2.2/default.nix
@@ -1,4 +1,7 @@
-# GHC 6.2.2, the first GHC with an x86-64 port (unregisterised, via C).
+# GHC 6.2.2, the first GHC with an x86-64 port (unregisterised, via C).  On
+# aarch64 and riscv64 Linux, which 6.2.2 predates, its configure gets platform
+# entries and its runtime the heap address it has on x86-64; the unregisterised
+# build is otherwise the same.
 #
 # Stage 1 is the compiler proper compiled by MicroHs.  It runs on the MicroHs
 # runtime, about twenty times slower than a native compiler, so it compiles
diff --git a/pkgs/development/compilers/ghc/bootstrap/6.2.2/inst.nix b/pkgs/development/compilers/ghc/bootstrap/6.2.2/inst.nix
index b9911dddf268..4da372cb18cd 100644
--- a/pkgs/development/compilers/ghc/bootstrap/6.2.2/inst.nix
+++ b/pkgs/development/compilers/ghc/bootstrap/6.2.2/inst.nix
@@ -9,8 +9,8 @@
 # needed.
 #
 # The installed runtime system also gets GHC 6.4's fix for the compacting
-# collector on x86-64 (rts-compact-x86_64.patch), which the chain itself
-# never runs.
+# collector on 64-bit platforms (rts-compact-x86_64.patch), which the chain
+# itself never runs.
 {
   lib,
   stdenv,
@@ -24,6 +24,9 @@
   chainMeta,
 }:
 
+let
+  platform = "${stdenv.hostPlatform.parsed.cpu.name}-unknown-linux";
+in
 stdenv.mkDerivation {
   pname = "ghc";
   version = "6.2.2";
@@ -35,6 +38,12 @@ stdenv.mkDerivation {
     ./execvpe-glibc.patch
     (replaceVars ./rts-package-conf.patch { gmp = lib.getLib gmp; })
     ./fptools-make-errors.patch
+  ]
+  # 6.2.2 predates AArch64 and RISC-V: its configure entries and the runtime's
+  # heap address
+  ++ lib.optionals (stdenv.hostPlatform.isAarch64 || stdenv.hostPlatform.isRiscV64) [
+    ./configure-aarch64-riscv64.patch
+    ./rts-heap-base-aarch64-riscv64.patch
   ];
 
   # The chain's runtime patches come first
@@ -63,9 +72,9 @@ stdenv.mkDerivation {
   configureFlags = [
     "--with-ghc=${lib.getExe boot}"
     "--with-gcc=${lib.getExe stdenv.cc}"
-    "--host=x86_64-unknown-linux"
-    "--build=x86_64-unknown-linux"
-    "--target=x86_64-unknown-linux"
+    "--host=${platform}"
+    "--build=${platform}"
+    "--target=${platform}"
   ];
 
   postConfigure = ''
diff --git a/pkgs/development/compilers/ghc/bootstrap/6.2.2/rts-heap-base-aarch64-riscv64.patch b/pkgs/development/compilers/ghc/bootstrap/6.2.2/rts-heap-base-aarch64-riscv64.patch
new file mode 100644
index 000000000000..9fed6169d6ec
--- /dev/null
+++ b/pkgs/development/compilers/ghc/bootstrap/6.2.2/rts-heap-base-aarch64-riscv64.patch
@@ -0,0 +1,25 @@
+The fixed heap address of ghc-bootstrap's rts/patches/0003-mblock-map-window.patch
+for aarch64 and riscv64 as well.  Without it the heap comes from an unhinted
+mmap, outside the window the mblock map covers, and getMBlocks fails at once.
+
+The window, 0x500000000 to 0x1500000000, lies between the C heap and the mmap
+area on both.  A non-PIE aarch64 Linux process has the x86-64 layout: the
+executable at 0x400000, the C heap after it and the mmap area at the top of
+the address space.  A non-PIE riscv64 process has its executable at 0x10000,
+and with the 39-bit virtual addresses of most current hardware, 256 GB of
+address space.  Its mmap area starts near the top, or, with an unlimited stack
+as in the chain's builds, at a third of it (0x1555556000), still above the
+window.
+
+--- a/ghc/rts/MBlock.h
++++ b/ghc/rts/MBlock.h
+@@ -23,7 +23,8 @@
+ #error I have no idea where to begin the heap on a non-64-bit osf3 machine.
+ #endif
+ 
+-#elif defined(x86_64_TARGET_ARCH) && SIZEOF_VOID_P == 8
++#elif (defined(x86_64_TARGET_ARCH) || defined(aarch64_TARGET_ARCH) \
++       || defined(riscv64_TARGET_ARCH)) && SIZEOF_VOID_P == 8
+ /* Ask for the heap from a fixed address, as 6.4 does on x86-64: above the
+  * executable and the C heap (a non-PIE binary sits at 0x400000 and brk
+  * grows from its end) and below the mmap area (0x7f...).  With HEAP_BASE 0
diff --git a/pkgs/development/compilers/ghc/bootstrap/6.2.2/rts.nix b/pkgs/development/compilers/ghc/bootstrap/6.2.2/rts.nix
index 8a63ff81298a..ca0f00e84dcd 100644
--- a/pkgs/development/compilers/ghc/bootstrap/6.2.2/rts.nix
+++ b/pkgs/development/compilers/ghc/bootstrap/6.2.2/rts.nix
@@ -1,6 +1,6 @@
-# GHC 6.2.2's runtime system, unregisterised x86-64, compiled by cc alone:
-# every C file of ghc/rts except the excluded ones, the hand-written .hc files
-# and the generated AutoApply.hc, with the flags GHC's Makefiles would pass.
+# GHC 6.2.2's runtime system, unregisterised, compiled by cc alone: every C
+# file of ghc/rts except the excluded ones, the hand-written .hc files and the
+# generated AutoApply.hc, with the flags GHC's Makefiles would pass.
 # -std=gnu89 for the 2004 C, and -fno-pie because the chain was verified
 # non-PIE.
 {
@@ -48,8 +48,14 @@ stdenv.mkDerivation {
     runHook postUnpack
   '';
 
+  # The heap address of the chain's runtime patches on aarch64 and riscv64 too
+  patches = lib.optional (
+    stdenv.hostPlatform.isAarch64 || stdenv.hostPlatform.isRiscV64
+  ) ./rts-heap-base-aarch64-riscv64.patch;
+
+  # The chain's runtime patches come first
   prePatch = ''
-    appendToVar patches ${chainFiles}/rts/patches/*.patch
+    prependToVar patches ${chainFiles}/rts/patches/*.patch
   '';
 
   __structuredAttrs = true;
diff --git a/pkgs/development/compilers/ghc/bootstrap/6.2.2/tree.nix b/pkgs/development/compilers/ghc/bootstrap/6.2.2/tree.nix
index a89d7d3ee347..7fa6dc25d2e1 100644
--- a/pkgs/development/compilers/ghc/bootstrap/6.2.2/tree.nix
+++ b/pkgs/development/compilers/ghc/bootstrap/6.2.2/tree.nix
@@ -1,6 +1,7 @@
 # GHC 6.2.2's source tree in the shape MicroHs compiles: the tarball with the
-# patch series applied, configured for an unregisterised x86-64 build, with
-# the parsers and primop tables regenerated and config.h completed.
+# patch series applied, configured for an unregisterised build on the host
+# platform, with the parsers and primop tables regenerated and config.h
+# completed.
 {
   lib,
   stdenv,
@@ -18,6 +19,8 @@
 }:
 
 let
+  platform = "${stdenv.hostPlatform.parsed.cpu.name}-unknown-linux";
+
   src = fetchurl {
     url = "https://downloads.haskell.org/~ghc/6.2.2/ghc-6.2.2-src.tar.bz2";
     hash = "sha256-oP5+uNRH8l+8YWzbziu04DlhqITCw3lp0eI1iLWIqFI=";
@@ -87,6 +90,11 @@ let
     version = "6.2.2";
     inherit src;
 
+    # 6.2.2's configure predates AArch64 and RISC-V
+    patches = lib.optional (
+      stdenv.hostPlatform.isAarch64 || stdenv.hostPlatform.isRiscV64
+    ) ./configure-aarch64-riscv64.patch;
+
     prePatch = ''
       appendToVar patches ${chainFiles}/patches/*.patch
     '';
@@ -100,7 +108,7 @@ let
       runHook preConfigure
 
       sh ./configure --enable-hc-boot --enable-hc-boot-unregisterised \
-        --host=x86_64-unknown-linux --build=x86_64-unknown-linux --target=x86_64-unknown-linux
+        --host=${platform} --build=${platform} --target=${platform}
       make -C ghc/includes config.h
 
       runHook postConfigure
diff --git a/pkgs/development/compilers/ghc/bootstrap/default.nix b/pkgs/development/compilers/ghc/bootstrap/default.nix
index 13e5048a866a..f4ef6d77293b 100644
--- a/pkgs/development/compilers/ghc/bootstrap/default.nix
+++ b/pkgs/development/compilers/ghc/bootstrap/default.nix
@@ -31,7 +31,11 @@ lib.makeScope newScope (self: {
   chainMeta = {
     homepage = "https://github.com/andreabedini/ghc-bootstrap";
     maintainers = with lib.maintainers; [ yiyu ];
-    platforms = [ "x86_64-linux" ];
+    platforms = [
+      "x86_64-linux"
+      "aarch64-linux"
+      "riscv64-linux"
+    ];
     # Hugs does not build with musl
     badPlatforms = lib.systems.inspect.patterns.isMusl;
   };
