From: "Thomas Gerbet" <thomas@gerbet.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cc-wrapper: add and enable zeroinitpaddingbits hardening flag
Date: Fri, 18 Dec 2026 15:43:52 +0000
Message-ID: <604262.patch.c471f45408a6@nixpkgs.nixlore.dev>
In-Reply-To: <604262@nixpkgs.nixlore.dev>
References: <604262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604262/commits/c471f45408a6f9ac866dd01921d034478ed4808f
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This hardening flags set `-fzero-init-padding-bits=all` to zero the
union bytes outside the initialised member and structure padding.
Before GCC 15 the union bytes outside the initialised member were
zeroed see [0].

This is an hardening mesure to avoid potentially leaking stack content.

For reference Ubuntu enabled the flag since Ubuntu 25.10 [1].

No build failure is really expected to be introduced by this change
(or it should probably be fixed upstream anyway).

[0] https://gcc.gnu.org/bugzilla/show_bug.cgi?id=118403
[1] https://bugs.launchpad.net/ubuntu/+source/gcc-15/+bug/2108968
---
 doc/redirects.json                            |  3 +
 doc/release-notes/rl-2705.section.md          |  3 +
 doc/stdenv/stdenv.chapter.md                  |  8 ++
 .../bintools-wrapper/default.nix              |  1 +
 .../build-support/cc-wrapper/add-hardening.sh |  6 +-
 pkgs/by-name/in/intel-llvm/unwrapped.nix      |  8 +-
 .../in/intel-oneapi-toolkit/stdenv.nix        |  4 +-
 pkgs/development/compilers/gcc/default.nix    |  1 +
 .../compilers/llvm/common/clang/default.nix   |  7 +-
 .../compilers/llvm/common/flang/default.nix   |  1 +
 pkgs/stdenv/darwin/default.nix                |  1 +
 pkgs/stdenv/generic/make-derivation.nix       |  1 +
 pkgs/stdenv/linux/bootstrap-tools/glibc.nix   |  1 +
 pkgs/stdenv/linux/bootstrap-tools/musl.nix    |  1 +
 pkgs/test/cc-wrapper/hardening.nix            | 92 +++++++++++++++++++
 .../zero-init-padding-bits-example.c          | 53 +++++++++++
 16 files changed, 186 insertions(+), 5 deletions(-)
 create mode 100644 pkgs/test/cc-wrapper/zero-init-padding-bits-example.c

diff --git a/doc/redirects.json b/doc/redirects.json
index 65a3ab07ac93..f92a0fa55d37 100644
--- a/doc/redirects.json
+++ b/doc/redirects.json
@@ -1699,6 +1699,9 @@
   "zerocallusedregs": [
     "index.html#zerocallusedregs"
   ],
+  "zeroinitpaddingbits": [
+    "index.html#zeroinitpaddingbits"
+  ],
   "sec-hardening-flags-disabled-by-default": [
     "index.html#sec-hardening-flags-disabled-by-default"
   ],
diff --git a/doc/release-notes/rl-2705.section.md b/doc/release-notes/rl-2705.section.md
index d2d55e4dff0a..8f0abd39bfd8 100644
--- a/doc/release-notes/rl-2705.section.md
+++ b/doc/release-notes/rl-2705.section.md
@@ -88,6 +88,9 @@
 
 <!-- To avoid merge conflicts, consider adding your item at an arbitrary place in the list instead. -->
 
+- A new hardening flag, [`zeroinitpaddingbits`](#zeroinitpaddingbits), corresponding to the GCC option `-fzero-init-padding-bits=all`, was made available and is enabled by default on compilers that support it (GCC 15 and later).
+  It restores the zero-initialisation of unions initialised with `= { 0 }` that GCC performed up to version 14, and also zeroes structure padding, so stale stack contents cannot leak through such variables.
+
 - `zoom-us`'s `*XdgDesktopPortalSupport` arguments are deprecated in favor of `targetPkgs`.
 
 - GHC no longer uses the deprecated gold linker on certain GNU platforms. It now always uses the platform's default linker.
diff --git a/doc/stdenv/stdenv.chapter.md b/doc/stdenv/stdenv.chapter.md
index c8bb535b30d7..ab957083a2a6 100644
--- a/doc/stdenv/stdenv.chapter.md
+++ b/doc/stdenv/stdenv.chapter.md
@@ -1661,6 +1661,14 @@ intel_drv.so: undefined symbol: vgaHWFreeHWRec
 
 Adds the `-fzero-call-used-regs=used-gpr` compiler option. This causes the general-purpose registers that an architecture's calling convention considers "call-used" to be zeroed on return from the function. This can make it harder for attackers to construct useful ROP gadgets and also reduces the chance of data leakage from a function call.
 
+#### `zeroinitpaddingbits` {#zeroinitpaddingbits}
+
+Adds the `-fzero-init-padding-bits=all` compiler option. This guarantees that an automatic variable with an initializer has all its padding bits zeroed: the bytes of a union outside the initialized member, and the padding between and after the members of a structure.
+
+Since GCC 15, a union initialized with `= { 0 }` or another non-empty initializer only initializes its first member, and the rest of the union keeps whatever was on the stack before. Code that copies such a variable to a file, a socket or another process can then leak stale stack contents. This flag restores the zeroing GCC did up to version 14 and extends it to structure padding.
+
+The option exists in GCC 15 and later. Clang does not have it, but already zeroes this padding.
+
 #### `stackclashprotection` {#stackclashprotection}
 
 This flag adds the `-fstack-clash-protection` compiler option, which causes growth of a program's stack to access each successive page in order. This should force the guard page to be accessed and cause an attempt to "jump over" this guard page to crash.
diff --git a/pkgs/build-support/bintools-wrapper/default.nix b/pkgs/build-support/bintools-wrapper/default.nix
index 2b74e20ec173..b3313a9961b0 100644
--- a/pkgs/build-support/bintools-wrapper/default.nix
+++ b/pkgs/build-support/bintools-wrapper/default.nix
@@ -57,6 +57,7 @@
     "strictflexarrays1"
     "strictoverflow"
     "zerocallusedregs"
+    "zeroinitpaddingbits"
   ],
 }:
 
diff --git a/pkgs/build-support/cc-wrapper/add-hardening.sh b/pkgs/build-support/cc-wrapper/add-hardening.sh
index 98369ff82076..22a667400f69 100644
--- a/pkgs/build-support/cc-wrapper/add-hardening.sh
+++ b/pkgs/build-support/cc-wrapper/add-hardening.sh
@@ -68,7 +68,7 @@ fi
 
 
 if (( "${NIX_DEBUG:-0}" >= 1 )); then
-  declare -a allHardeningFlags=(fortify fortify3 shadowstack stackprotector stackclashprotection nostrictaliasing pacret strictflexarrays1 strictflexarrays3 pic strictoverflow libcxxhardeningfast libcxxhardeningextensive glibcxxassertions format trivialautovarinit zerocallusedregs)
+  declare -a allHardeningFlags=(fortify fortify3 shadowstack stackprotector stackclashprotection nostrictaliasing pacret strictflexarrays1 strictflexarrays3 pic strictoverflow libcxxhardeningfast libcxxhardeningextensive glibcxxassertions format trivialautovarinit zerocallusedregs zeroinitpaddingbits)
   declare -A hardeningDisableMap=()
 
   # Determine which flags were effectively disabled so we can report below.
@@ -181,6 +181,10 @@ for flag in "${!hardeningEnableMap[@]}"; do
       if (( "${NIX_DEBUG:-0}" >= 1 )); then echo HARDENING: enabling zerocallusedregs >&2; fi
       hardeningCFlagsBefore+=('-fzero-call-used-regs=used-gpr')
       ;;
+    zeroinitpaddingbits)
+      if (( "${NIX_DEBUG:-0}" >= 1 )); then echo HARDENING: enabling zeroinitpaddingbits >&2; fi
+      hardeningCFlagsBefore+=('-fzero-init-padding-bits=all')
+      ;;
     *)
       # Ignore unsupported. Checked in Nix that at least *some*
       # tool supports each flag.
diff --git a/pkgs/by-name/in/intel-llvm/unwrapped.nix b/pkgs/by-name/in/intel-llvm/unwrapped.nix
index 9fbc611733c0..03693eff140a 100644
--- a/pkgs/by-name/in/intel-llvm/unwrapped.nix
+++ b/pkgs/by-name/in/intel-llvm/unwrapped.nix
@@ -379,8 +379,12 @@ stdenv.mkDerivation (finalAttrs: {
 
     inherit llvmMajorVersion;
 
-    # This hardening option causes compilation errors when compiling for amdgcn, spirv and others
-    hardeningUnsupportedFlags = [ "zerocallusedregs" ];
+    hardeningUnsupportedFlags = [
+      # This hardening option causes compilation errors when compiling for amdgcn, spirv and others
+      "zerocallusedregs"
+      # clang-based: no -fzero-init-padding-bits=
+      "zeroinitpaddingbits"
+    ];
   };
 
   meta = {
diff --git a/pkgs/by-name/in/intel-oneapi-toolkit/stdenv.nix b/pkgs/by-name/in/intel-oneapi-toolkit/stdenv.nix
index dd14dfa7bd3e..42a46e4f38a3 100644
--- a/pkgs/by-name/in/intel-oneapi-toolkit/stdenv.nix
+++ b/pkgs/by-name/in/intel-oneapi-toolkit/stdenv.nix
@@ -37,11 +37,13 @@ let
       langCC = true;
     };
 
-    # icpx rejects these flags for the SPIR-V device target (spir64-unknown-unknown).
     hardeningUnsupportedFlags = [
+      # icpx rejects these flags for the SPIR-V device target (spir64-unknown-unknown).
       "zerocallusedregs"
       "pacret"
       "shadowstack"
+      # clang-based: no -fzero-init-padding-bits=
+      "zeroinitpaddingbits"
     ];
   };
 
diff --git a/pkgs/development/compilers/gcc/default.nix b/pkgs/development/compilers/gcc/default.nix
index db707c392269..b4bd6023dd07 100644
--- a/pkgs/development/compilers/gcc/default.nix
+++ b/pkgs/development/compilers/gcc/default.nix
@@ -410,6 +410,7 @@ pipe
             !(targetPlatform.isLinux && targetPlatform.isx86_64 && targetPlatform.libc == "glibc")
           ) "shadowstack"
           ++ optional (!(targetPlatform.isLinux && targetPlatform.isAarch64)) "pacret"
+          ++ optional (lib.versionOlder majorVersion "15") "zeroinitpaddingbits"
           ++ optionals langFortran [
             "fortify"
             "format"
diff --git a/pkgs/development/compilers/llvm/common/clang/default.nix b/pkgs/development/compilers/llvm/common/clang/default.nix
index d228a8ebd468..3db69ec79350 100644
--- a/pkgs/development/compilers/llvm/common/clang/default.nix
+++ b/pkgs/development/compilers/llvm/common/clang/default.nix
@@ -216,7 +216,12 @@ stdenv.mkDerivation (
       langCC = true;
       hardeningUnsupportedFlagsByTargetPlatform =
         targetPlatform:
-        [ "fortify3" ]
+        [
+          "fortify3"
+          # clang has no -fzero-init-padding-bits=, but already zero-initialises
+          # union and struct padding
+          "zeroinitpaddingbits"
+        ]
         ++ lib.optional (!targetPlatform.isLinux || !targetPlatform.isx86_64) "shadowstack"
         ++ lib.optional (!targetPlatform.isAarch64 || !targetPlatform.isLinux) "pacret"
         ++ lib.optional (
diff --git a/pkgs/development/compilers/llvm/common/flang/default.nix b/pkgs/development/compilers/llvm/common/flang/default.nix
index ace7dafa26f8..1c2b7880694c 100644
--- a/pkgs/development/compilers/llvm/common/flang/default.nix
+++ b/pkgs/development/compilers/llvm/common/flang/default.nix
@@ -95,6 +95,7 @@ stdenv.mkDerivation (finalAttrs: {
 
     hardeningUnsupportedFlags = [
       "zerocallusedregs"
+      "zeroinitpaddingbits"
       "stackprotector"
       "stackclashprotection"
     ];
diff --git a/pkgs/stdenv/darwin/default.nix b/pkgs/stdenv/darwin/default.nix
index d9e16a1218e2..a3edbc90cfc3 100644
--- a/pkgs/stdenv/darwin/default.nix
+++ b/pkgs/stdenv/darwin/default.nix
@@ -447,6 +447,7 @@ assert bootstrapTools.passthru.isFromBootstrapFiles or false; # sanity check
                   "shadowstack"
                   "stackclashprotection"
                   "zerocallusedregs"
+                  "zeroinitpaddingbits"
                 ];
               };
             };
diff --git a/pkgs/stdenv/generic/make-derivation.nix b/pkgs/stdenv/generic/make-derivation.nix
index 89d413931c1b..2095a4f774c1 100644
--- a/pkgs/stdenv/generic/make-derivation.nix
+++ b/pkgs/stdenv/generic/make-derivation.nix
@@ -76,6 +76,7 @@ let
     "strictoverflow"
     "trivialautovarinit"
     "zerocallusedregs"
+    "zeroinitpaddingbits"
   ];
 
   removedOrReplacedAttrNames = [
diff --git a/pkgs/stdenv/linux/bootstrap-tools/glibc.nix b/pkgs/stdenv/linux/bootstrap-tools/glibc.nix
index a4cc15fb4e0d..deb0bcc0fbde 100644
--- a/pkgs/stdenv/linux/bootstrap-tools/glibc.nix
+++ b/pkgs/stdenv/linux/bootstrap-tools/glibc.nix
@@ -31,6 +31,7 @@ derivation (
       "stackclashprotection"
       "trivialautovarinit"
       "zerocallusedregs"
+      "zeroinitpaddingbits"
     ];
   }
   // extraAttrs
diff --git a/pkgs/stdenv/linux/bootstrap-tools/musl.nix b/pkgs/stdenv/linux/bootstrap-tools/musl.nix
index cc892451b62e..de893f16f360 100644
--- a/pkgs/stdenv/linux/bootstrap-tools/musl.nix
+++ b/pkgs/stdenv/linux/bootstrap-tools/musl.nix
@@ -30,6 +30,7 @@ derivation (
       "pacret"
       "zerocallusedregs"
       "trivialautovarinit"
+      "zeroinitpaddingbits"
     ];
   }
   // extraAttrs
diff --git a/pkgs/test/cc-wrapper/hardening.nix b/pkgs/test/cc-wrapper/hardening.nix
index fe00383b5af6..3b572e3e11ea 100644
--- a/pkgs/test/cc-wrapper/hardening.nix
+++ b/pkgs/test/cc-wrapper/hardening.nix
@@ -41,6 +41,8 @@ let
 
   flexArrF2ExampleWithStdEnv = writeCBinWithStdenv ./flex-arrays-fortify-example.c;
 
+  zeroInitPaddingBitsExampleWithStdEnv = writeCBinWithStdenv ./zero-init-padding-bits-example.c;
+
   # we don't really have a reliable property for testing for
   # libstdc++ we'll just have to check for the absence of libcxx
   checkGlibcxxassertionsWithStdEnv =
@@ -320,6 +322,64 @@ let
       overridePlatforms [ "x86_64-linux" ] (elfNoteTest "shadowstack" "\\bSHSTK\\b" testBin expectFailure)
     );
 
+  recordedSwitchesTest =
+    label: pattern: testBin: expectFailure:
+    overridePlatforms lib.platforms.linux (
+      runCommand "${label}-recorded-switches-test"
+        {
+          nativeBuildInputs = [
+            bintools
+          ];
+          buildInputs = [
+            testBin
+          ];
+        }
+        ''
+          touch $out
+          if $READELF -p .GCC.command.line "$(PATH=$HOST_PATH type -P test-bin)" \
+            | grep -E -- '${pattern}' > /dev/null ; then
+            echo "Found ${label} in recorded switches" >&2
+            ${lib.optionalString expectFailure "exit 1"}
+          else
+            echo "Did not find ${label} in recorded switches" >&2
+            ${lib.optionalString (!expectFailure) "exit 1"}
+          fi
+        ''
+    );
+
+  zeroInitPaddingBitsExampleWithStdEnvRecorded =
+    stdenv': env:
+    zeroInitPaddingBitsExampleWithStdEnv stdenv' (
+      env
+      // {
+        TEST_EXTRA_FLAGS = "-frecord-gcc-switches";
+      }
+    );
+
+  zeroInitPaddingBitsTest =
+    stdenv': env: expectFailure:
+    recordedSwitchesTest "zeroinitpaddingbits" "-fzero-init-padding-bits=all"
+      (zeroInitPaddingBitsExampleWithStdEnvRecorded stdenv' env)
+      expectFailure;
+
+  zeroInitPaddingBitsSupported = stdenv.cc.isGNU && lib.versionAtLeast stdenv.cc.version "15";
+
+  # runs the example program, which exits non-zero if it finds stale bytes in
+  # the padding of an initialized union or struct
+  zeroInitPaddingBitsExecTest =
+    testBin:
+    runCommand "zero-init-padding-bits-exec-test"
+      {
+        buildInputs = [
+          testBin
+        ];
+        meta.broken = !(stdenv.buildPlatform.canExecute stdenv.hostPlatform);
+      }
+      ''
+        PATH=$HOST_PATH test-bin
+        touch $out
+      '';
+
 in
 nameDrvAfterAttrName (
   {
@@ -549,6 +609,26 @@ nameDrvAfterAttrName (
       hardeningEnable = [ "glibcxxassertions" ];
     };
 
+    zeroInitPaddingBitsExplicitEnabled = brokenIf (!zeroInitPaddingBitsSupported) (
+      zeroInitPaddingBitsTest stdenv {
+        hardeningEnable = [ "zeroinitpaddingbits" ];
+      } false
+    );
+
+    zeroInitPaddingBitsDefault = brokenIf (!zeroInitPaddingBitsSupported) (
+      zeroInitPaddingBitsTest stdenv { } false
+    );
+
+    zeroInitPaddingBitsExplicitEnabledExecTest =
+      brokenIf (stdenv.cc.isGNU && !zeroInitPaddingBitsSupported)
+        (
+          zeroInitPaddingBitsExecTest (
+            zeroInitPaddingBitsExampleWithStdEnv stdenv {
+              hardeningEnable = [ "zeroinitpaddingbits" ];
+            }
+          )
+        );
+
     bindNowExplicitDisabled =
       checkTestBin
         (f2exampleWithStdEnv stdenv {
@@ -736,6 +816,10 @@ nameDrvAfterAttrName (
       hardeningDisable = [ "glibcxxassertions" ];
     };
 
+    zeroInitPaddingBitsExplicitDisabled = zeroInitPaddingBitsTest stdenv {
+      hardeningDisable = [ "zeroinitpaddingbits" ];
+    } true;
+
     lchFastExplicitDisabled = checkLibcxxHardeningWithStdEnv "_LIBCPP_HARDENING_MODE_NONE" stdenv {
       hardeningDisable = [ "libcxxhardeningfast" ];
     };
@@ -984,6 +1068,10 @@ nameDrvAfterAttrName (
           hardeningEnable = [ "glibcxxassertions" ];
         };
 
+    zeroInitPaddingBitsStdenvUnsupp = zeroInitPaddingBitsTest (stdenvUnsupport [
+      "zeroinitpaddingbits"
+    ]) { hardeningEnable = [ "zeroinitpaddingbits" ]; } true;
+
     lchFastStdenvUnsupp =
       checkLibcxxHardeningWithStdEnv "_LIBCPP_HARDENING_MODE_NONE"
         (stdenvUnsupport [ "libcxxhardeningfast" ])
@@ -1247,6 +1335,10 @@ nameDrvAfterAttrName (
         hardeningDisable = [ "all" ];
       };
 
+      allExplicitDisabledZeroInitPaddingBits = zeroInitPaddingBitsTest stdenv {
+        hardeningDisable = [ "all" ];
+      } true;
+
       allExplicitDisabledLibcxxHardening =
         checkLibcxxHardeningWithStdEnv "_LIBCPP_HARDENING_MODE_NONE" stdenv
           {
diff --git a/pkgs/test/cc-wrapper/zero-init-padding-bits-example.c b/pkgs/test/cc-wrapper/zero-init-padding-bits-example.c
new file mode 100644
index 000000000000..a6206d716337
--- /dev/null
+++ b/pkgs/test/cc-wrapper/zero-init-padding-bits-example.c
@@ -0,0 +1,53 @@
+/* Checks that padding bits of initialised automatic variables are zeroed:
+ * the bytes of a union outside its initialised member, and the padding
+ * of a structure. Exits 0 when every such byte is zero, 1 otherwise. */
+#include <stddef.h>
+#include <stdio.h>
+
+union u {
+    char c;
+    unsigned char raw[256];
+};
+
+struct s {
+    char a;
+    /* padding */
+    long b;
+    char c;
+    /* tail padding */
+};
+
+__attribute__((noinline)) static void dirty_stack(void) {
+    volatile unsigned char buf[2048];
+    for (size_t i = 0; i < sizeof buf; i++)
+        buf[i] = 0xAA;
+}
+
+static size_t count_nonzero(const volatile unsigned char *p, size_t from, size_t to) {
+    size_t n = 0;
+    for (size_t i = from; i < to; i++)
+        n += p[i] != 0;
+    return n;
+}
+
+__attribute__((noinline)) static size_t union_nonzero(void) {
+    union u x = { 0 };
+    return count_nonzero((const volatile unsigned char *)&x, sizeof x.c, sizeof x);
+}
+
+__attribute__((noinline)) static size_t struct_nonzero(void) {
+    struct s y = { 1, 2, 3 };
+    const volatile unsigned char *p = (const volatile unsigned char *)&y;
+    return count_nonzero(p, offsetof(struct s, a) + 1, offsetof(struct s, b))
+        + count_nonzero(p, offsetof(struct s, c) + 1, sizeof y);
+}
+
+int main(void) {
+    dirty_stack();
+    size_t un = union_nonzero();
+    dirty_stack();
+    size_t sn = struct_nonzero();
+
+    printf("non-zero union bytes: %zu, non-zero struct padding bytes: %zu\n", un, sn);
+    return un || sn;
+}
