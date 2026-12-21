From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] haskell.compiler.ghc622Bootstrap: init at 6.2.2
Date: Mon, 21 Dec 2026 10:56:52 +0000
Message-ID: <605437.patch.5fcab1db99df@nixpkgs.nixlore.dev>
In-Reply-To: <605437@nixpkgs.nixlore.dev>
References: <605437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605437/commits/5fcab1db99df692825dc52b8d3e0390ef063a20c
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Andrea Bedini <andrea@bedini.au>
Assisted-by: T3 Code (Claude Opus 5.5)
---
 .../compilers/ghc/bootstrap/6.2.2/base.nix    | 201 +++++++++++++
 .../compilers/ghc/bootstrap/6.2.2/boot.nix    |  99 +++++++
 .../compilers/ghc/bootstrap/6.2.2/build.mk    |  16 +
 .../compilers/ghc/bootstrap/6.2.2/default.nix | 107 +++++++
 .../ghc/bootstrap/6.2.2/execvpe-glibc.patch   | 134 +++++++++
 .../ghc/bootstrap/6.2.2/fixpoint.nix          |  27 ++
 .../bootstrap/6.2.2/fptools-make-errors.patch |  55 ++++
 .../compilers/ghc/bootstrap/6.2.2/inst.nix    |  91 ++++++
 .../compilers/ghc/bootstrap/6.2.2/native.nix  |  27 ++
 .../bootstrap/6.2.2/rts-compact-x86_64.patch  |  39 +++
 .../bootstrap/6.2.2/rts-package-conf.patch    |  30 ++
 .../compilers/ghc/bootstrap/6.2.2/rts.nix     |  89 ++++++
 .../compilers/ghc/bootstrap/6.2.2/stage1.nix  |  75 +++++
 .../compilers/ghc/bootstrap/6.2.2/stage2.nix  | 276 ++++++++++++++++++
 .../compilers/ghc/bootstrap/6.2.2/tree.nix    | 223 ++++++++++++++
 .../compilers/ghc/bootstrap/default.nix       |  42 +++
 .../compilers/ghc/bootstrap/gmp.nix           |  49 ++++
 .../compilers/ghc/bootstrap/happy.nix         |  83 ++++++
 pkgs/top-level/haskell-packages.nix           |   7 +
 pkgs/top-level/release-haskell.nix            |   4 +-
 20 files changed, 1673 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/development/compilers/ghc/bootstrap/6.2.2/base.nix
 create mode 100644 pkgs/development/compilers/ghc/bootstrap/6.2.2/boot.nix
 create mode 100644 pkgs/development/compilers/ghc/bootstrap/6.2.2/build.mk
 create mode 100644 pkgs/development/compilers/ghc/bootstrap/6.2.2/default.nix
 create mode 100644 pkgs/development/compilers/ghc/bootstrap/6.2.2/execvpe-glibc.patch
 create mode 100644 pkgs/development/compilers/ghc/bootstrap/6.2.2/fixpoint.nix
 create mode 100644 pkgs/development/compilers/ghc/bootstrap/6.2.2/fptools-make-errors.patch
 create mode 100644 pkgs/development/compilers/ghc/bootstrap/6.2.2/inst.nix
 create mode 100644 pkgs/development/compilers/ghc/bootstrap/6.2.2/native.nix
 create mode 100644 pkgs/development/compilers/ghc/bootstrap/6.2.2/rts-compact-x86_64.patch
 create mode 100644 pkgs/development/compilers/ghc/bootstrap/6.2.2/rts-package-conf.patch
 create mode 100644 pkgs/development/compilers/ghc/bootstrap/6.2.2/rts.nix
 create mode 100644 pkgs/development/compilers/ghc/bootstrap/6.2.2/stage1.nix
 create mode 100644 pkgs/development/compilers/ghc/bootstrap/6.2.2/stage2.nix
 create mode 100644 pkgs/development/compilers/ghc/bootstrap/6.2.2/tree.nix
 create mode 100644 pkgs/development/compilers/ghc/bootstrap/default.nix
 create mode 100644 pkgs/development/compilers/ghc/bootstrap/gmp.nix
 create mode 100644 pkgs/development/compilers/ghc/bootstrap/happy.nix

diff --git a/pkgs/development/compilers/ghc/bootstrap/6.2.2/base.nix b/pkgs/development/compilers/ghc/bootstrap/6.2.2/base.nix
new file mode 100644
index 000000000000..1d5122d0c415
--- /dev/null
+++ b/pkgs/development/compilers/ghc/bootstrap/6.2.2/base.nix
@@ -0,0 +1,201 @@
+# libraries/base compiled by stage 1, one module at a time in dependency order.
+# The five modules the tarball lacks are generated first: GHC/PrimopWrappers.hs
+# by genprimopcode and four .hsc files by an hsc2hs compiled with MicroHs.  This
+# base serves only stages 2 to 5; the installed compiler builds its own.
+{
+  lib,
+  stdenv,
+  python3Minimal,
+  chainFiles,
+  mhs,
+  mhsRuntime,
+  cpphs,
+  tree,
+  rts,
+  stage1,
+  chainMeta,
+}:
+
+let
+  includes = "${tree}/ghc/includes";
+
+  # ghc/utils/unlit, which the driver runs on .lhs sources
+  unlit = stdenv.mkDerivation {
+    pname = "ghc-6.2.2-unlit";
+    version = "6.2.2";
+
+    dontUnpack = true;
+
+    __structuredAttrs = true;
+    strictDeps = true;
+
+    buildPhase = ''
+      runHook preBuild
+
+      cc -std=gnu89 -Wno-implicit-int -Wno-implicit-function-declaration \
+        -include string.h ${tree}/ghc/utils/unlit/unlit.c -o unlit
+
+      runHook postBuild
+    '';
+
+    installPhase = ''
+      runHook preInstall
+
+      install -D unlit "$out/bin/unlit"
+
+      runHook postInstall
+    '';
+
+    meta = chainMeta // {
+      description = "GHC 6.2.2's unlit, which the compiler runs on literate Haskell sources";
+      license = lib.licenses.bsd3;
+      mainProgram = "unlit";
+    };
+  };
+
+  # GHC 6.2.2's hsc2hs compiled by MicroHs.  Main.hs includes
+  # ../../includes/config.h, hence the tarball layout.  The C goes through a
+  # file of a fixed name, as for genprimopcode in tree.nix.
+  hsc2hs = stdenv.mkDerivation {
+    pname = "ghc-6.2.2-hsc2hs";
+    version = "6.2.2";
+
+    dontUnpack = true;
+
+    __structuredAttrs = true;
+    strictDeps = true;
+
+    nativeBuildInputs = [
+      mhs
+      cpphs
+    ];
+
+    buildPhase = ''
+      runHook preBuild
+
+      mkdir -p ghc/utils
+      sh ${chainFiles}/tools/hsc2hs-src.sh ${tree} ${chainFiles}/hsc2hs/Main.hs.patch ghc/utils/hsc2hs
+      ln -s ${includes} ghc/includes
+      cd ghc/utils/hsc2hs
+      mhs -XCPP -D__GLASGOW_HASKELL__=622 -i. -i${chainFiles}/hsc2hs/shims \
+        -i${chainFiles}/shims-h98 Main -ohsc2hs.c
+      cc -w -O1 -I${mhsRuntime} -I${mhsRuntime}/unix \
+        ${mhsRuntime}/main.c ${mhsRuntime}/eval.c hsc2hs.c -lm -o hsc2hs
+
+      runHook postBuild
+    '';
+
+    installPhase = ''
+      runHook preInstall
+
+      install -D hsc2hs "$out/bin/hsc2hs"
+      install -Dm644 template-hsc.h "$out/share/template-hsc.h"
+
+      runHook postInstall
+    '';
+
+    meta = chainMeta // {
+      description = "GHC 6.2.2's hsc2hs compiled by MicroHs";
+      license = lib.licenses.bsd3;
+      mainProgram = "hsc2hs";
+    };
+  };
+in
+stdenv.mkDerivation {
+  pname = "ghc-6.2.2-base";
+  version = "6.2.2";
+
+  src = "${tree}/libraries/base";
+  sourceRoot = "base";
+
+  # An installed layout for stage 1's -B flag, with this base as its library
+  postUnpack = ''
+    mkdir -p topdir/libraries
+    cp ${chainFiles}/base/topdir/package.conf topdir/package.conf
+    cp ${chainFiles}/base/topdir/ghc-usage.txt topdir/ghc-usage.txt
+    cp ${lib.getExe unlit} topdir/unlit
+    ln -s ${includes} topdir/includes
+    ln -s ${rts}/lib topdir/rts
+    ln -s "$PWD/$sourceRoot" topdir/libraries/base
+  '';
+
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  nativeBuildInputs = [
+    python3Minimal
+    hsc2hs
+  ];
+
+  buildPhase = ''
+    runHook preBuild
+
+    ulimit -s unlimited
+    ${lib.getExe tree.genprimopcode} --make-haskell-wrappers \
+      < ${tree}/ghc/compiler/prelude/primops.txt > GHC/PrimopWrappers.hs
+    # HsBase.h has K&R definitions
+    for hscModule in System/CPUTime System/Time System/Posix/Signals Text/Regex/Posix; do
+      hsc2hs --template=${hsc2hs}/share/template-hsc.h --cc=cc --ld=cc \
+        --cflag=-std=gnu89 --cflag=-D__GLASGOW_HASKELL__=622 -I${includes} \
+        -Iinclude -I${includes} -I. "$hscModule.hsc"
+    done
+
+    sh ${chainFiles}/tools/base-rebuild-order.sh . ${includes} ${chainFiles}/base/after-hsc2hs.txt > "$NIX_BUILD_TOP/base-order.txt"
+    # The order comes from the modules' imports, so check that it has every
+    # module in the directories libraries/base/Makefile builds
+    dirs=$(sed -n '/^ALL_DIRS = /,/[^\\]$/p' Makefile | tr -d '\\' | sed 's/^ALL_DIRS = //')
+    for dir in . $dirs; do ls "$dir" | sed -n "s|^\(.*\)\.l\{0,1\}hs$|$dir/\1|p"; done |
+      sed 's|^\./||; s|/|.|g' | sort > "$NIX_BUILD_TOP/base-modules.txt"
+    sort "$NIX_BUILD_TOP/base-order.txt" | diff - "$NIX_BUILD_TOP/base-modules.txt"
+    # MicroHs does no strictness analysis, so on some modules GHC's demand
+    # analyser builds up thunks until the MicroHs stack or heap runs out.
+    # -fno-strictness skips the analysis.
+    mkdir ../obj
+    for module in $(cat "$NIX_BUILD_TOP/base-order.txt"); do
+      modulePath=$(echo "$module" | tr . /)
+      if [ -f "$modulePath.lhs" ]; then sourceFile="$modulePath.lhs"; else sourceFile="$modulePath.hs"; fi
+      ${lib.getExe stage1} +RTS -K5M -RTS "-B$NIX_BUILD_TOP/topdir" -v1 -C \
+        -fglasgow-exts -cpp -Iinclude '-#include' HsBase.h -funbox-strict-fields \
+        -package-name base -O -fno-strictness "$sourceFile"
+
+      # -fwrapv is mandatory
+      cc -c -x c -std=gnu89 -O -fwrapv -w -fno-pie -DNO_REGS -DUSE_MINIINTERPRETER \
+        -D__GLASGOW_HASKELL__=622 -I${includes} -Iinclude -I. -include ${includes}/Stg.h \
+        "$modulePath.hc" -o "../obj/$(echo "$module" | tr . _).o"
+    done
+
+    # cbits/*.c without ilxstubs and consUtils, and the Control.Concurrent stub
+    cflags="-std=gnu89 -O -w -fno-pie -DNO_REGS -DUSE_MINIINTERPRETER -DCOMPILING_STDLIB
+            -D__GLASGOW_HASKELL__=622 -I${includes} -I${tree}/ghc/rts"
+    mkdir ../cbits
+    for cFile in cbits/*.c; do
+      name=$(basename "$cFile" .c)
+      case "$name" in ilxstubs|consUtils) continue ;; esac
+      cc -c $cflags -Iinclude "$cFile" -o "../cbits/$name.o"
+    done
+    cc -c $cflags -Iinclude -I. Control/Concurrent_stub.c -o ../Control_Concurrent_stub.o
+
+    ar rcs ../libHSbase.a ../obj/*.o ../Control_Concurrent_stub.o
+    ar rcs ../libHSbase_cbits.a ../cbits/*.o
+
+    runHook postBuild
+  '';
+
+  installPhase = ''
+    runHook preInstall
+
+    install -Dm644 -t "$out/lib" ../libHSbase.a ../libHSbase_cbits.a
+    mkdir "$out/libraries"
+    cp -r . "$out/libraries/base"
+
+    runHook postInstall
+  '';
+
+  # Stage 2's topdir uses the same unlit
+  passthru = { inherit unlit; };
+
+  meta = chainMeta // {
+    description = "GHC 6.2.2's base library compiled by stage 1 of the bootstrap";
+    license = lib.licenses.bsd3;
+  };
+}
diff --git a/pkgs/development/compilers/ghc/bootstrap/6.2.2/boot.nix b/pkgs/development/compilers/ghc/bootstrap/6.2.2/boot.nix
new file mode 100644
index 000000000000..6ceb154ee08e
--- /dev/null
+++ b/pkgs/development/compilers/ghc/bootstrap/6.2.2/boot.nix
@@ -0,0 +1,99 @@
+# Stage 3 presented as an installed compiler, for GHC 6.2.2's own build system.
+# bin/ghc wraps stage 3 with its topdir and a side package.conf, and
+# bin/ghc-pkg is GHC 6.2.2's ghc-pkg compiled by stage 3.  The side
+# package.conf holds parsec, which genprimopcode needs, and the empty packages
+# unix, lang, util, text and data, which 6.2.2's own utilities name.
+{
+  lib,
+  stdenv,
+  makeBinaryWrapper,
+  versionCheckHook,
+  chainFiles,
+  gmp,
+  tree,
+  stage3,
+  chainMeta,
+}:
+
+let
+  # ghc-pkg's Main.hs includes ghc/includes/config.h from the configured tree
+  ghcPkgSrc = "${tree}/ghc/utils/ghc-pkg";
+
+  # The chain was built and verified non-PIE, and the patched runtime's fixed
+  # heap address (rts/patches/0003-mblock-map-window.patch) was picked to sit
+  # between a non-PIE executable with its C heap and the mmap area.  Nixpkgs'
+  # compilers default to PIE, and the wrapped ghc calls gcc itself for .hc
+  # files and links, so the flags go through the cc wrapper's variables.
+  nonPie = {
+    NIX_CFLAGS_COMPILE = "-fno-pie";
+    NIX_CFLAGS_LINK = "-no-pie";
+  };
+in
+stdenv.mkDerivation {
+  pname = "ghc-6.2.2-boot";
+  version = "6.2.2";
+
+  inherit (tree) src;
+
+  unpackPhase = ''
+    runHook preUnpack
+
+    tar xjf "$src" --strip-components=2 ghc-6.2.2/libraries/parsec
+
+    runHook postUnpack
+  '';
+
+  sourceRoot = "parsec";
+
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  nativeBuildInputs = [ makeBinaryWrapper ];
+  buildInputs = [ gmp ];
+  nativeInstallCheckInputs = [ versionCheckHook ];
+
+  env = nonPie;
+
+  buildPhase = ''
+    runHook preBuild
+
+    ulimit -s unlimited
+    ghc() { ${lib.getExe stage3} -B${stage3}/topdir -v1 "$@"; }
+    mkdir ghc-pkg-obj parsec-obj parsec-hi
+    ghc --make -cpp -DPKG_TOOL -DWANT_PRETTY -O -I${ghcPkgSrc} -i${ghcPkgSrc} \
+      -odir ghc-pkg-obj -hidir ghc-pkg-obj -o ghc-pkg ${ghcPkgSrc}/Main.hs
+    ghc --make -O -fglasgow-exts -package-name parsec -odir parsec-obj -hidir parsec-hi \
+      Text/ParserCombinators/Parsec.hs Text/ParserCombinators/Parsec/*.hs
+    find parsec-obj -name '*.o' | sort | xargs ar rcs libHSparsec.a
+
+    runHook postBuild
+  '';
+
+  installPhase = ''
+    runHook preInstall
+
+    install -D ghc-pkg "$out/libexec/ghc-pkg"
+    mkdir -p "$out/libraries"
+    cp -r parsec-hi "$out/libraries/parsec"
+    install -Dm644 -t "$out/libraries/parsec" libHSparsec.a
+    sh ${chainFiles}/tools/side-package-conf.sh "$out" > "$out/package.conf"
+    makeWrapper ${lib.getExe stage3} "$out/bin/ghc" \
+      --add-flags "-B${stage3}/topdir -package-conf $out/package.conf"
+    makeWrapper "$out/libexec/ghc-pkg" "$out/bin/ghc-pkg" \
+      --add-flags "-f ${stage3}/topdir/package.conf -f $out/package.conf"
+
+    runHook postInstall
+  '';
+
+  doInstallCheck = true;
+
+  versionCheckProgramArg = "--numeric-version";
+
+  passthru = { inherit nonPie; };
+
+  meta = chainMeta // {
+    description = "GHC 6.2.2's stage 3 compiler set up as an installed compiler, for 6.2.2's own build";
+    license = lib.licenses.bsd3;
+    mainProgram = "ghc";
+  };
+}
diff --git a/pkgs/development/compilers/ghc/bootstrap/6.2.2/build.mk b/pkgs/development/compilers/ghc/bootstrap/6.2.2/build.mk
new file mode 100644
index 000000000000..85204e0eb4f0
--- /dev/null
+++ b/pkgs/development/compilers/ghc/bootstrap/6.2.2/build.mk
@@ -0,0 +1,16 @@
+# An unregisterised compiler via C, without GHCi, the native code generator,
+# profiling or documentation
+GhcUnregisterised = YES
+GhcWithNativeCodeGen = NO
+GhcWithInterpreter = NO
+GhcLibWays =
+GhcRTSWays =
+SplitObjs = NO
+GhcLibsWithReadline = NO
+SGMLDocWays =
+XMLDocWays =
+
+# C flags for 2004 C, and -D_GNU_SOURCE for struct ucred
+SRC_CC_OPTS += -std=gnu89 -fpermissive -w -fwrapv -D_GNU_SOURCE
+SRC_HC_OPTS += -optc-std=gnu89 -optc-fpermissive -optc-w -optc-fwrapv
+SRC_HSC2HS_OPTS += --cflag=-std=gnu89 --cflag=-fpermissive --cflag=-w --cflag=-D_GNU_SOURCE
diff --git a/pkgs/development/compilers/ghc/bootstrap/6.2.2/default.nix b/pkgs/development/compilers/ghc/bootstrap/6.2.2/default.nix
new file mode 100644
index 000000000000..62e8a8f43a51
--- /dev/null
+++ b/pkgs/development/compilers/ghc/bootstrap/6.2.2/default.nix
@@ -0,0 +1,107 @@
+# GHC 6.2.2, the first GHC with an x86-64 port (unregisterised, via C).
+#
+# Stage 1 is the compiler proper compiled by MicroHs.  It runs on the MicroHs
+# runtime, about twenty times slower than a native compiler, so it compiles
+# base and haskell98 and then the compiler again module by module (stage 2,
+# native).  The runtime system is compiled with gcc alone.  Stages 3 to 5
+# recompile the compiler with the stage before, and stage 5's C output must be
+# identical to stage 4's (passthru.tests.fixpoint).  Finally GHC 6.2.2's own
+# configure and make build the installed compiler, with stage 3 as the
+# bootstrapping compiler.
+{
+  lib,
+  newScope,
+  runCommandCC,
+  ghc-bootstrap-src,
+  happy,
+  gmp,
+}:
+
+let
+  stages = lib.makeScope newScope (self: {
+    # The patches, shims and helper scripts of the chain's 6.2.2 steps
+    chainFiles = "${ghc-bootstrap-src}/ghc622";
+
+    tree = self.callPackage ./tree.nix { };
+    rts = self.callPackage ./rts.nix { };
+    stage1 = self.callPackage ./stage1.nix { };
+    base = self.callPackage ./base.nix { };
+    stage2 = self.callPackage ./stage2.nix { };
+    stage3 = self.callPackage ./native.nix {
+      stage = 3;
+      compiler = self.stage2;
+    };
+    stage4 = self.callPackage ./native.nix {
+      stage = 4;
+      compiler = self.stage3;
+    };
+    stage5 = self.callPackage ./native.nix {
+      stage = 5;
+      compiler = self.stage4;
+      link = false;
+    };
+    fixpoint = self.callPackage ./fixpoint.nix { };
+    boot = self.callPackage ./boot.nix { };
+    inst = self.callPackage ./inst.nix { };
+  });
+
+  # Compiles and runs a test program with the installed compiler and the default
+  # cc-wrapper settings
+  testProgram =
+    name: script:
+    runCommandCC "ghc-6.2.2-test-${name}" {
+      __structuredAttrs = true;
+      strictDeps = true;
+      nativeBuildInputs = [ ghc ];
+    } script;
+
+  ghc = stages.inst.overrideAttrs (old: {
+    passthru = old.passthru or { } // {
+      inherit (stages)
+        tree
+        rts
+        stage1
+        base
+        stage2
+        stage3
+        stage4
+        stage5
+        fixpoint
+        boot
+        ;
+      inherit happy gmp;
+      tests = {
+        inherit (stages) fixpoint;
+        hello = testProgram "hello" ''
+          cp ${ghc-bootstrap-src}/ghc622/test/Hello.hs ${ghc-bootstrap-src}/common/test/GmpZero.hs .
+          ghc -v0 --make Hello.hs -o hello
+          ./hello
+          # Zero Integers kept live across garbage collections, which GMP 6.2
+          # and later break
+          ghc -v0 -O --make GmpZero.hs -o gmp-zero
+          [ "$(./gmp-zero)" = "(2400000,0)" ]
+          touch "$out"
+        '';
+        # System.Posix.Process links against libraries/unix's C code
+        fork = testProgram "fork" ''
+          cat > Fork.hs <<'EOF'
+          import System.Posix.Process
+          main = forkProcess (return ()) >>= getProcessStatus True False >>= print
+          EOF
+          ghc -v0 -package unix --make Fork.hs -o fork
+          [ "$(./fork)" = "Just (Exited ExitSuccess)" ]
+          touch "$out"
+        '';
+        # The compacting collector on every major collection
+        # (rts-compact-x86_64.patch)
+        compact = testProgram "compact" ''
+          echo 'main = let xs = [1 .. 300000 :: Int] in print (length xs, sum xs)' > Compact.hs
+          ghc -v0 --make Compact.hs -o compact
+          [ "$(./compact +RTS -c -K64m -RTS)" = "(300000,45000150000)" ]
+          touch "$out"
+        '';
+      };
+    };
+  });
+in
+ghc
diff --git a/pkgs/development/compilers/ghc/bootstrap/6.2.2/execvpe-glibc.patch b/pkgs/development/compilers/ghc/bootstrap/6.2.2/execvpe-glibc.patch
new file mode 100644
index 000000000000..0115e52ccae0
--- /dev/null
+++ b/pkgs/development/compilers/ghc/bootstrap/6.2.2/execvpe-glibc.patch
@@ -0,0 +1,134 @@
+glibc has had execvpe since 2.11, with a declaration that clashes with the
+ones in libraries/unix and hslibs/posix.  The libraries' own execvpe goes;
+pPrPr_disableITimers, in the same file, stays for System.Posix.Process, which
+calls it before exec.
+
+--- a/libraries/unix/include/HsUnix.h
++++ b/libraries/unix/include/HsUnix.h
+@@ -67,7 +67,6 @@
+ #include <dlfcn.h>
+ #endif
+ 
+-extern int execvpe(char *name, char **argv, char **envp);
+ extern void pPrPr_disableITimers (void);
+ extern char **environ;
+ 
+--- a/libraries/unix/cbits/execvpe.c
++++ b/libraries/unix/cbits/execvpe.c
+@@ -52,106 +52,6 @@
+  * SUCH DAMAGE.
+  */
+ 
+-int
+-execvpe(char *name, char **argv, char **envp)
+-{
+-    register int lp, ln;
+-    register char *p;
+-    int eacces=0, etxtbsy=0;
+-    char *bp, *cur, *path, *buf = 0;
+-
+-    /* If it's an absolute or relative path name, it's easy. */
+-    if (strchr(name, '/')) {
+-	bp = (char *) name;
+-	cur = path = buf = NULL;
+-	goto retry;
+-    }
+-
+-    /* Get the path we're searching. */
+-    if (!(path = getenv("PATH"))) {
+-#ifdef HAVE_CONFSTR
+-        ln = confstr(_CS_PATH, NULL, 0);
+-        if ((cur = path = malloc(ln + 1)) != NULL) {
+-	    path[0] = ':';
+-	    (void) confstr (_CS_PATH, path + 1, ln);
+-	}
+-#else
+-        if ((cur = path = malloc(1 + 1)) != NULL) {
+-	    path[0] = ':';
+-	    path[1] = '\0';
+-	}
+-#endif
+-    } else
+-	cur = path = strdup(path);
+-
+-    if (path == NULL || (bp = buf = malloc(strlen(path)+strlen(name)+2)) == NULL)
+-	goto done;
+-
+-    while (cur != NULL) {
+-	p = cur;
+-        if ((cur = strchr(cur, ':')) != NULL)
+-	    *cur++ = '\0';
+-
+-	/*
+-	 * It's a SHELL path -- double, leading and trailing colons mean the current
+-	 * directory.
+-	 */
+-	if (!*p) {
+-	    p = ".";
+-	    lp = 1;
+-	} else
+-	    lp = strlen(p);
+-	ln = strlen(name);
+-
+-	memcpy(buf, p, lp);
+-	buf[lp] = '/';
+-	memcpy(buf + lp + 1, name, ln);
+-	buf[lp + ln + 1] = '\0';
+-
+-      retry:
+-        (void) execve(bp, argv, envp);
+-	switch (errno) {
+-	case EACCES:
+-	    eacces = 1;
+-	    break;
+-	case ENOENT:
+-	    break;
+-	case ENOEXEC:
+-	    {
+-		register size_t cnt;
+-		register char **ap;
+-
+-		for (cnt = 0, ap = (char **) argv; *ap; ++ap, ++cnt)
+-		    ;
+-		if ((ap = malloc((cnt + 2) * sizeof(char *))) != NULL) {
+-		    memcpy(ap + 2, argv + 1, cnt * sizeof(char *));
+-
+-		    ap[0] = "sh";
+-		    ap[1] = bp;
+-		    (void) execve("/bin/sh", ap, envp);
+-		    free(ap);
+-		}
+-		goto done;
+-	    }
+-	case ETXTBSY:
+-	    if (etxtbsy < 3)
+-		(void) sleep(++etxtbsy);
+-	    goto retry;
+-	default:
+-	    goto done;
+-	}
+-    }
+-    if (eacces)
+-	errno = EACCES;
+-    else if (!errno)
+-	errno = ENOENT;
+-  done:
+-    if (path)
+-	free(path);
+-    if (buf)
+-	free(buf);
+-    return (-1);
+-}
+ 
+ 
+ /* Copied verbatim from ghc/lib/std/cbits/system.c. */
+--- a/hslibs/posix/cbits/HsPosix.h
++++ b/hslibs/posix/cbits/HsPosix.h
+@@ -85,7 +85,6 @@
+ extern int  copyenv(void);
+ extern int  _setenv(char *);
+ extern int  delenv(char *);
+-extern int  execvpe(char *, char **, char **);
+ extern void stg_sigaddset(StgByteArray newset, StgByteArray oldset, int signum);
+ extern void stg_sigdelset(StgByteArray newset, StgByteArray oldset, int signum);
+ extern void pPrPr_disableITimers(void);
diff --git a/pkgs/development/compilers/ghc/bootstrap/6.2.2/fixpoint.nix b/pkgs/development/compilers/ghc/bootstrap/6.2.2/fixpoint.nix
new file mode 100644
index 000000000000..8d64d4ab9c50
--- /dev/null
+++ b/pkgs/development/compilers/ghc/bootstrap/6.2.2/fixpoint.nix
@@ -0,0 +1,27 @@
+# The fixed-point check: the C that stage 5 writes for every module of the
+# compiler proper must be identical to stage 4's.  The stages before do not
+# agree yet.  Stage 3 differs from stage 2 because stage 1's shims give other
+# FastString uniques, and stage 4 differs from stage 3 in at most two modules
+# (an SRT pair in CoreUtils and an uninitialised word in Pretty).
+{
+  lib,
+  runCommand,
+  stage4,
+  stage5,
+  chainMeta,
+}:
+
+runCommand "ghc-6.2.2-fixpoint"
+  {
+    __structuredAttrs = true;
+    strictDeps = true;
+
+    meta = chainMeta // {
+      description = "Fixed-point check of the GHC 6.2.2 bootstrap: stage 5's C output against stage 4's";
+      license = lib.licenses.bsd3;
+    };
+  }
+  ''
+    diff -rq --exclude='*.hi' ${stage4.hc}/stage4 ${stage5}/stage5
+    touch "$out"
+  ''
diff --git a/pkgs/development/compilers/ghc/bootstrap/6.2.2/fptools-make-errors.patch b/pkgs/development/compilers/ghc/bootstrap/6.2.2/fptools-make-errors.patch
new file mode 100644
index 000000000000..a07a527a57fa
--- /dev/null
+++ b/pkgs/development/compilers/ghc/bootstrap/6.2.2/fptools-make-errors.patch
@@ -0,0 +1,55 @@
+fptools' make loops look for -i or -k in $(MFLAGS) to decide whether to stop
+at a failing subdirectory.  mk/boilerplate.mk adds --no-builtin-rules, so under
+GNU make 4 a sub-make's MFLAGS is "-r --no-print-directory", which the pattern
+*-r*[ik]* matches, and the loops carry on past every failure.  The
+single-letter flags are the first word of MAKEFLAGS.
+
+--- a/Makefile
++++ b/Makefile
+@@ -61,7 +61,7 @@
+ 
+ # Build all projects that we know about
+ build ::
+-	@case '${MFLAGS}' in *-[ik]*) x_on_err=0;; *-r*[ik]*) x_on_err=0;; *) x_on_err=1;; esac; \
++	@case '$(firstword -$(MAKEFLAGS))' in *[ik]*) x_on_err=0;; *) x_on_err=1;; esac; \
+ 	for i in $(SUBDIRS); do \
+ 	   if [ -d $$i ]; then \
+ 	      $(MAKE) -C $$i boot; \
+@@ -110,7 +110,7 @@
+ 	@echo "by \`make all' in an individual project subdirectory (ghc, hslibs etc.)."
+ 
+ install ::
+-	@case '${MFLAGS}' in *-[ik]*) x_on_err=0;; *-r*[ik]*) x_on_err=0;; *) x_on_err=1;; esac; \
++	@case '$(firstword -$(MAKEFLAGS))' in *[ik]*) x_on_err=0;; *) x_on_err=1;; esac; \
+ 	for i in $(filter-out $(ProjectsDontInstall), $(SUBDIRS)); do \
+ 	   if [ -d $$i ]; then \
+ 	      $(MAKE) -C $$i $(INSTALL_STAGE) install; \
+@@ -119,7 +119,7 @@
+ 	done
+ 
+ install-docs ::
+-	@case '${MFLAGS}' in *-[ik]*) x_on_err=0;; *-r*[ik]*) x_on_err=0;; *) x_on_err=1;; esac; \
++	@case '$(firstword -$(MAKEFLAGS))' in *[ik]*) x_on_err=0;; *) x_on_err=1;; esac; \
+ 	for i in $(filter-out $(ProjectsDontInstall), $(SUBDIRS)); do \
+ 	   if [ -d $$i ]; then \
+ 	      $(MAKE) -C $$i $(INSTALL_STAGE) install-docs; \
+--- a/mk/target.mk
++++ b/mk/target.mk
+@@ -1056,7 +1056,7 @@
+ 	@echo "PWD = $(shell pwd)"
+ 	@echo "------------------------------------------------------------------------"
+ # Don't rely on -e working, instead we check exit return codes from sub-makes.
+-	@case '${MFLAGS}' in *-[ik]*) x_on_err=0;; *-r*[ik]*) x_on_err=0;; *) x_on_err=1;; esac; \
++	@case '$(firstword -$(MAKEFLAGS))' in *[ik]*) x_on_err=0;; *) x_on_err=1;; esac; \
+ 	for i in $(WAYS) ; do \
+ 	  echo "------------------------------------------------------------------------"; \
+ 	  echo "==fptools== $(MAKE) way=$$i $@;"; \
+@@ -1150,7 +1150,7 @@
+ 	@echo "PWD = $(shell pwd)"
+ 	@echo "------------------------------------------------------------------------"
+ # Don't rely on -e working, instead we check exit return codes from sub-makes.
+-	@case '${MFLAGS}' in *-[ik]*) x_on_err=0;; *-r*[ik]*) x_on_err=0;; *) x_on_err=1;; esac; \
++	@case '$(firstword -$(MAKEFLAGS))' in *[ik]*) x_on_err=0;; *) x_on_err=1;; esac; \
+ 	for i in $(SUBDIRS); do \
+ 	  echo "------------------------------------------------------------------------"; \
+ 	  echo "==fptools== $(MAKE) $@ $(MFLAGS);"; \
diff --git a/pkgs/development/compilers/ghc/bootstrap/6.2.2/inst.nix b/pkgs/development/compilers/ghc/bootstrap/6.2.2/inst.nix
new file mode 100644
index 000000000000..b9911dddf268
--- /dev/null
+++ b/pkgs/development/compilers/ghc/bootstrap/6.2.2/inst.nix
@@ -0,0 +1,91 @@
+# GHC 6.2.2 built by its own configure and make, with stage 3 as the
+# bootstrapping compiler: unregisterised via C, without GHCi, the native code
+# generator or profiling (build.mk).
+#
+# A current toolchain still needs the runtime patches, the HTYPE_* block that
+# configure no longer produces, C flags for 2004 C, -D_GNU_SOURCE for struct
+# ucred, glibc's execvpe in place of the libraries' own, and GMP 6.1.2.  The
+# tarball's generated parsers are newer than their grammars, so happy is not
+# needed.
+#
+# The installed runtime system also gets GHC 6.4's fix for the compacting
+# collector on x86-64 (rts-compact-x86_64.patch), which the chain itself
+# never runs.
+{
+  lib,
+  stdenv,
+  perl,
+  replaceVars,
+  versionCheckHook,
+  chainFiles,
+  gmp,
+  tree,
+  boot,
+  chainMeta,
+}:
+
+stdenv.mkDerivation {
+  pname = "ghc";
+  version = "6.2.2";
+
+  inherit (tree) src;
+
+  patches = [
+    ./rts-compact-x86_64.patch
+    ./execvpe-glibc.patch
+    (replaceVars ./rts-package-conf.patch { gmp = lib.getLib gmp; })
+    ./fptools-make-errors.patch
+  ];
+
+  # The chain's runtime patches come first
+  prePatch = ''
+    prependToVar patches ${chainFiles}/rts/patches/*.patch
+  '';
+
+  postPatch = ''
+    patchShebangs .
+    cp ${./build.mk} mk/build.mk
+  '';
+
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  nativeBuildInputs = [
+    perl
+    boot
+  ];
+  buildInputs = [ gmp ];
+  nativeInstallCheckInputs = [ versionCheckHook ];
+
+  env = boot.nonPie;
+
+  # The installed compiler runs gcc by the path given here
+  configureFlags = [
+    "--with-ghc=${lib.getExe boot}"
+    "--with-gcc=${lib.getExe stdenv.cc}"
+    "--host=x86_64-unknown-linux"
+    "--build=x86_64-unknown-linux"
+    "--target=x86_64-unknown-linux"
+  ];
+
+  postConfigure = ''
+    cc -O -w -o gen-htypes ${chainFiles}/tools/gen-htypes.c
+    ./gen-htypes >> mk/config.h
+  '';
+
+  preBuild = ''
+    ulimit -s unlimited
+  '';
+
+  doInstallCheck = true;
+
+  versionCheckProgramArg = "--numeric-version";
+
+  passthru = { inherit (boot) nonPie; };
+
+  meta = chainMeta // {
+    description = "Glasgow Haskell Compiler 6.2.2, bootstrapped from source through Hugs and MicroHs";
+    license = lib.licenses.bsd3;
+    mainProgram = "ghc";
+  };
+}
diff --git a/pkgs/development/compilers/ghc/bootstrap/6.2.2/native.nix b/pkgs/development/compilers/ghc/bootstrap/6.2.2/native.nix
new file mode 100644
index 000000000000..252d9f4128f6
--- /dev/null
+++ b/pkgs/development/compilers/ghc/bootstrap/6.2.2/native.nix
@@ -0,0 +1,27 @@
+# Stages 3 to 5: the compiler proper compiled from the pristine source by the
+# native compiler of the stage before, as stage 2 is compiled by stage 1.
+# Stage 5 stops at .hi and .hc files, which the fixed-point check compares
+# with stage 4's.
+{
+  lib,
+  stage2,
+  compiler,
+  stage,
+  link ? true,
+}:
+
+let
+  name = "stage${toString stage}";
+  hc = stage2.mkHc {
+    stage = name;
+    ghc = lib.getExe compiler;
+    optFlags = "-O";
+  };
+in
+if link then
+  stage2.linked {
+    stage = name;
+    inherit hc;
+  }
+else
+  hc
diff --git a/pkgs/development/compilers/ghc/bootstrap/6.2.2/rts-compact-x86_64.patch b/pkgs/development/compilers/ghc/bootstrap/6.2.2/rts-compact-x86_64.patch
new file mode 100644
index 000000000000..9fe69bdc1ab9
--- /dev/null
+++ b/pkgs/development/compilers/ghc/bootstrap/6.2.2/rts-compact-x86_64.patch
@@ -0,0 +1,39 @@
+Word-sized mark bits for the compacting collector, as in GHC commit
+0e6d231b8eef0aae3419f1104c98db1f5c25aa99 ("Fix some incorrect use of
+int/nat that breaks x86_64", 2005, for 6.4).  With a 32-bit mask, objects
+at word offsets 32 to 63 of a bitmap word get the wrong mark bit, and a
+program whose heap is compacted (+RTS -c, or near a -M limit) fails with
+"update_fwd: unknown/strange object".
+
+--- a/ghc/rts/GCCompact.h
++++ b/ghc/rts/GCCompact.h
+@@ -13,7 +13,7 @@
+     nat offset_within_block = p - bd->start; // in words
+     StgPtr bitmap_word = (StgPtr)bd->u.bitmap + 
+ 	(offset_within_block / (sizeof(W_)*BITS_PER_BYTE));
+-    nat bit_mask = 1 << (offset_within_block & (sizeof(W_)*BITS_PER_BYTE - 1));
++    StgWord bit_mask = (StgWord)1 << (offset_within_block & (sizeof(W_)*BITS_PER_BYTE - 1));
+     *bitmap_word |= bit_mask;
+ }
+ 
+@@ -23,17 +23,17 @@
+     nat offset_within_block = p - bd->start; // in words
+     StgPtr bitmap_word = (StgPtr)bd->u.bitmap + 
+ 	(offset_within_block / (sizeof(W_)*BITS_PER_BYTE));
+-    nat bit_mask = 1 << (offset_within_block & (sizeof(W_)*BITS_PER_BYTE - 1));
++    StgWord bit_mask = (StgWord)1 << (offset_within_block & (sizeof(W_)*BITS_PER_BYTE - 1));
+     *bitmap_word &= ~bit_mask;
+ }
+ 
+-static inline int
++static inline StgWord
+ is_marked(StgPtr p, bdescr *bd)
+ {
+     nat offset_within_block = p - bd->start; // in words
+     StgPtr bitmap_word = (StgPtr)bd->u.bitmap + 
+ 	(offset_within_block / (sizeof(W_)*BITS_PER_BYTE));
+-    nat bit_mask = 1 << (offset_within_block & (sizeof(W_)*BITS_PER_BYTE - 1));
++    StgWord bit_mask = (StgWord)1 << (offset_within_block & (sizeof(W_)*BITS_PER_BYTE - 1));
+     return (*bitmap_word & bit_mask);
+ }
+ 
diff --git a/pkgs/development/compilers/ghc/bootstrap/6.2.2/rts-package-conf.patch b/pkgs/development/compilers/ghc/bootstrap/6.2.2/rts-package-conf.patch
new file mode 100644
index 000000000000..ce719cfda767
--- /dev/null
+++ b/pkgs/development/compilers/ghc/bootstrap/6.2.2/rts-package-conf.patch
@@ -0,0 +1,30 @@
+The rts package's options reach every C compile and link of the installed
+compiler: C flags for the .hc files that include base's K&R HsBase.h, non-PIE
+as the chain was verified, and the library directory of the chain's GMP for
+the programs it links.
+
+--- a/ghc/rts/package.conf.in
++++ b/ghc/rts/package.conf.in
+@@ -8,7 +8,7 @@
+         source_dirs    = [],
+ 
+ #ifdef INSTALLING
+-        library_dirs   =  [ "$libdir"
++        library_dirs   =  [ "$libdir", "@gmp@/lib"
+ # ifdef mingw32_TARGET_OS
+ 			  /* force the dist-provided gcc-lib/ into scope. */
+ 			  , "$libdir/gcc-lib"
+@@ -59,11 +59,11 @@
+         c_includes     = [ "Stg.h" ],
+         package_deps   = [],
+         extra_ghc_opts = [],
+-        extra_cc_opts  = [],
++        extra_cc_opts  = [ "-std=gnu89", "-fpermissive", "-w", "-fwrapv", "-fno-pie" ],
+                /* the RTS forward-references to a bunch of stuff in the prelude,
+                   so we force it to be included with special options to ld. */
+         extra_ld_opts  =
+-         [
++         [ "-no-pie",
+ #ifdef LEADING_UNDERSCORE
+            "-u", "_GHCziBase_Izh_static_info"
+          , "-u", "_GHCziBase_Czh_static_info"
diff --git a/pkgs/development/compilers/ghc/bootstrap/6.2.2/rts.nix b/pkgs/development/compilers/ghc/bootstrap/6.2.2/rts.nix
new file mode 100644
index 000000000000..8a63ff81298a
--- /dev/null
+++ b/pkgs/development/compilers/ghc/bootstrap/6.2.2/rts.nix
@@ -0,0 +1,89 @@
+# GHC 6.2.2's runtime system, unregisterised x86-64, compiled by cc alone:
+# every C file of ghc/rts except the excluded ones, the hand-written .hc files
+# and the generated AutoApply.hc, with the flags GHC's Makefiles would pass.
+# -std=gnu89 for the 2004 C, and -fno-pie because the chain was verified
+# non-PIE.
+{
+  lib,
+  stdenv,
+  runCommandCC,
+  chainFiles,
+  mhs,
+  cpphs,
+  tree,
+  chainMeta,
+}:
+
+let
+  # genapply compiled by MicroHs; the tarball does not ship its output
+  autoApply =
+    runCommandCC "ghc-6.2.2-AutoApply.hc"
+      {
+        __structuredAttrs = true;
+        strictDeps = true;
+        nativeBuildInputs = [
+          mhs
+          cpphs
+        ];
+      }
+      ''
+        cp ${tree}/ghc/utils/genapply/GenApply.hs .
+        mhs -XCPP -D__GLASGOW_HASKELL__=622 -DNO_REGS -I${tree}/ghc/utils/genapply \
+          -i. -i${chainFiles}/rts/genapply-shim GenApply.hs -ogenapply
+        ./genapply > "$out"
+      '';
+in
+stdenv.mkDerivation {
+  pname = "ghc-6.2.2-rts";
+  version = "6.2.2";
+
+  unpackPhase = ''
+    runHook preUnpack
+
+    mkdir ghc
+    cp -r ${tree}/ghc/rts ${tree}/ghc/includes ghc/
+    chmod -R u+w ghc
+    cp ${autoApply} AutoApply.hc
+
+    runHook postUnpack
+  '';
+
+  prePatch = ''
+    appendToVar patches ${chainFiles}/rts/patches/*.patch
+  '';
+
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  buildPhase = ''
+    runHook preBuild
+
+    cflags="-std=gnu89 -O -w -fno-pie -DNO_REGS -DUSE_MINIINTERPRETER -DCOMPILING_RTS
+            -D__GLASGOW_HASKELL__=622 -Ighc/includes -Ighc/rts -Ighc/rts/parallel"
+    mkdir obj
+    for cFile in ghc/rts/*.c ghc/rts/hooks/*.c ghc/rts/parallel/*.c; do
+      name=$(basename "$cFile" .c)
+      case "$name" in RtsDllMain|SysMan|Vis*) continue ;; esac
+      cc -c $cflags "$cFile" -o "obj/$name.o"
+    done
+    for hcFile in ghc/rts/*.hc ghc/rts/parallel/*.hc AutoApply.hc; do
+      cc -c -x c $cflags -include ghc/includes/Stg.h "$hcFile" -o "obj/$(basename "$hcFile" .hc).o"
+    done
+    ar rcs libHSrts.a obj/*.o
+
+    runHook postBuild
+  '';
+
+  installPhase = ''
+    runHook preInstall
+
+    install -Dm644 libHSrts.a "$out/lib/libHSrts.a"
+
+    runHook postInstall
+  '';
+
+  meta = chainMeta // {
+    description = "GHC 6.2.2's runtime system for the bootstrap chain";
+    license = lib.licenses.bsd3;
+  };
+}
diff --git a/pkgs/development/compilers/ghc/bootstrap/6.2.2/stage1.nix b/pkgs/development/compilers/ghc/bootstrap/6.2.2/stage1.nix
new file mode 100644
index 000000000000..3c16fed58371
--- /dev/null
+++ b/pkgs/development/compilers/ghc/bootstrap/6.2.2/stage1.nix
@@ -0,0 +1,75 @@
+# Stage 1: GHC 6.2.2's compiler proper compiled by MicroHs, with the
+# ghc-on-mhs shims first on the search path.  MicroHs writes a combinator file,
+# comb2c.py turns it into the C array `mhs -o ghc.c` would write, and cc links
+# that with the MicroHs runtime.
+{
+  lib,
+  stdenv,
+  python3Minimal,
+  ghc-bootstrap-src,
+  chainFiles,
+  mhs,
+  mhsRuntime,
+  cpphs,
+  tree,
+  chainMeta,
+}:
+
+stdenv.mkDerivation {
+  pname = "ghc-6.2.2-stage1";
+  version = "6.2.2";
+
+  dontUnpack = true;
+
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  nativeBuildInputs = [
+    python3Minimal
+    mhs
+    cpphs
+  ];
+
+  buildPhase = ''
+    runHook preBuild
+
+    compilerDir=${tree}/ghc/compiler
+    # The defines GHC's driver passes to cpp.  Claiming GHC 4.08 makes
+    # HsVersions.h pick the pre-hierarchical module names the shims provide.
+    cppDefines="-D__HASKELL__=98 -D__HASKELL1__=5 -D__GLASGOW_HASKELL__=408 -D__HASKELL98__ -D__CONCURRENT_HASKELL__"
+    searchPath="-i${chainFiles}/hsboot -i${chainFiles}/shims -i${ghc-bootstrap-src}/common/shims
+                -i${chainFiles}/shims-ghc -i${chainFiles}/shims-h98 -i${tree.config}"
+    for dir in "$compilerDir"/*/; do searchPath="$searchPath -i''${dir%/}"; done
+    searchPath="$searchPath -i$compilerDir -I$compilerDir -I${tree}/ghc/includes"
+
+    ulimit -s unlimited
+    mhs +RTS -K32M -RTS -XCPP $cppDefines -DOMIT_NATIVE_CODEGEN $searchPath Main -oghc.comb
+    python3 ${chainFiles}/stage1/comb2c.py ghc.comb ghc-data.c
+
+    # GHC's Haskell is written against wrap-around Int
+    mkdir rtconf
+    substitute ${mhsRuntime}/unix/config.h rtconf/config.h \
+      --replace-fail '#define WANT_OVERFLOW 1' '#define WANT_OVERFLOW 0'
+    cc -w -O3 -fno-pie -no-pie -Irtconf -I${mhsRuntime} -I${mhsRuntime}/unix \
+      -I${chainFiles}/stage1 -D__MHS__ -include ${chainFiles}/stage1/stubs.h \
+      ${mhsRuntime}/main.c ${mhsRuntime}/eval.c ${chainFiles}/stage1/stubs.c \
+      ghc-data.c ${chainFiles}/stage1/ffi.c -lm -o ghc
+
+    runHook postBuild
+  '';
+
+  installPhase = ''
+    runHook preInstall
+
+    install -D ghc "$out/bin/ghc"
+    install -Dm644 ghc.comb "$out/share/ghc.comb"
+
+    runHook postInstall
+  '';
+
+  meta = chainMeta // {
+    description = "GHC 6.2.2's compiler proper compiled by MicroHs, stage 1 of the bootstrap";
+    license = lib.licenses.bsd3;
+    mainProgram = "ghc";
+  };
+}
diff --git a/pkgs/development/compilers/ghc/bootstrap/6.2.2/stage2.nix b/pkgs/development/compilers/ghc/bootstrap/6.2.2/stage2.nix
new file mode 100644
index 000000000000..da392dbc3b6b
--- /dev/null
+++ b/pkgs/development/compilers/ghc/bootstrap/6.2.2/stage2.nix
@@ -0,0 +1,276 @@
+# Stage 2: GHC 6.2.2's compiler proper compiled by stage 1 into a native
+# compiler.
+#
+# The source is the pristine tarball, not the patched tree, plus the parsers,
+# primop tables, main/Config.hs and ghc/includes the tree regenerated.
+# Lexer.hs stays the shipped alex output, whose Addr# tables a native GHC reads.
+#
+# Stage 1 compiles the modules one by one in dependency order, all with
+# -fno-strictness: MicroHs does no strictness analysis, so on some modules
+# GHC's demand analyser builds up thunks until the MicroHs stack or heap runs
+# out.  Stages 3 to 5 compile at plain -O.
+{
+  lib,
+  stdenv,
+  runCommand,
+  python3Minimal,
+  chainFiles,
+  gmp,
+  tree,
+  rts,
+  stage1,
+  base,
+  chainMeta,
+}:
+
+let
+  stage1Ghc = lib.getExe stage1;
+
+  # parser/Ctype.lhs gets its Latin-1 comments spelled in ASCII, since stage 1
+  # reads source as UTF-8
+  src =
+    runCommand "ghc-6.2.2-stage2-src"
+      {
+        __structuredAttrs = true;
+        strictDeps = true;
+      }
+      ''
+        mkdir "$out"
+        tar xjf ${tree.src} -C "$out" --strip-components=1 \
+          ghc-6.2.2/ghc ghc-6.2.2/mk ghc-6.2.2/libraries/base ghc-6.2.2/libraries/haskell98
+        chmod -R u+w "$out"
+        compilerDir="$out/ghc/compiler"
+        cp -r --no-preserve=mode ${tree.parsers}/. "$compilerDir/"
+        cp ${tree.primops}/primops.txt "$compilerDir/prelude/"
+        cp ${tree.primops}/primop-*.hs-incl "$compilerDir/"
+        substitute ${tree.config}/Config.hs "$compilerDir/main/Config.hs" \
+          --replace-fail 'cBooterVersion        = "4.08.2"' 'cBooterVersion        = "6.2.2"'
+        patch -d "$compilerDir" -p1 < ${chainFiles}/stage2/fixups/parser/Ctype.lhs.patch
+        rm -r "$out/ghc/includes"
+        cp -r --no-preserve=mode ${tree}/ghc/includes "$out/ghc/includes"
+      '';
+
+  # The modules of the compiler proper in dependency order, from their imports
+  order =
+    runCommand "ghc-6.2.2-stage2-order"
+      {
+        __structuredAttrs = true;
+        strictDeps = true;
+        nativeBuildInputs = [ python3Minimal ];
+      }
+      ''
+        python3 ${chainFiles}/tools/make-order.py ${src}/ghc/compiler > "$out"
+      '';
+
+  # An installed layout for the compiler's -B flag.  The argument is the
+  # directory holding haskell98's .hi files and libHShaskell98.a.
+  mkTopdir = haskell98Dir: ''
+    mkdir -p topdir/libraries
+    cp ${chainFiles}/stage2/topdir/package.conf topdir/package.conf
+    cp ${chainFiles}/stage2/topdir/ghc-usage.txt topdir/ghc-usage.txt
+    cp ${lib.getExe base.unlit} topdir/unlit
+    ln -s ${src}/ghc/includes topdir/includes
+    ln -s ${rts}/lib topdir/rts
+    ln -s ${base}/libraries/base topdir/libraries/base
+    ln -s ${base}/lib topdir/libraries/base-lib
+    ln -s ${haskell98Dir} topdir/libraries/haskell98
+  '';
+
+  haskell98 = stdenv.mkDerivation {
+    pname = "ghc-6.2.2-haskell98";
+    version = "6.2.2";
+
+    inherit src;
+    sourceRoot = "${src.name}/libraries/haskell98";
+
+    postUnpack = mkTopdir "\"$PWD/$sourceRoot\"";
+
+    __structuredAttrs = true;
+    strictDeps = true;
+
+    buildPhase = ''
+      runHook preBuild
+
+      ulimit -s unlimited
+      # Dependency order, from the modules' imports of each other
+      for file in *.hs; do
+        module=''${file%.hs}
+        echo "$module $module"
+        for dependency in $(sed -n 's/^import *\([A-Z][A-Za-z.]*\).*/\1/p' "$file"); do
+          if [ -f "$dependency.hs" ]; then echo "$dependency $module"; fi
+        done
+      done | tsort > order
+      for module in $(cat order); do
+        ${stage1Ghc} +RTS -K20M -RTS "-B$NIX_BUILD_TOP/topdir" -v1 -C -O \
+          -package-name haskell98 -package base "$module.hs"
+        cc -c -x c -std=gnu89 -O -fwrapv -w -fno-pie -DNO_REGS -DUSE_MINIINTERPRETER \
+          -D__GLASGOW_HASKELL__=602 -I${src}/ghc/includes -I${src}/libraries/base/include \
+          -include ${src}/ghc/includes/Stg.h "$module.hc" -o "$module.o"
+      done
+      ar rcs libHShaskell98.a *.o
+
+      runHook postBuild
+    '';
+
+    installPhase = ''
+      runHook preInstall
+
+      install -Dm644 -t "$out" *.hi *.hc libHShaskell98.a
+
+      runHook postInstall
+    '';
+
+    meta = chainMeta // {
+      description = "GHC 6.2.2's haskell98 library compiled by stage 1 of the bootstrap";
+      license = lib.licenses.bsd3;
+    };
+  };
+
+  # Compiles every module of `order` to .hi and .hc.  The defaults are stage
+  # 2's; stages 3 to 5 pass a native compiler and plain -O.
+  mkHc =
+    {
+      stage ? "stage2",
+      ghc ? stage1Ghc,
+      optFlags ? "-O -fno-strictness",
+    }:
+    stdenv.mkDerivation {
+      pname = "ghc-6.2.2-${stage}-hc";
+      version = "6.2.2";
+
+      inherit src;
+      sourceRoot = "${src.name}/ghc/compiler";
+
+      postUnpack = mkTopdir haskell98;
+
+      __structuredAttrs = true;
+      strictDeps = true;
+
+      buildPhase = ''
+        runHook preBuild
+
+        ulimit -s unlimited
+        # The output directories, with the .hi-boot files beside the .hi files
+        importDirs=
+        for dir in $(cut -f2 ${order} | sed 's|/[^/]*$||' | sort -u); do
+          mkdir -p "${stage}/$dir"; importDirs="$importDirs -i${stage}/$dir"
+          for bootFile in "$dir"/*.hi-boot*; do [ -f "$bootFile" ] && ln -s "$PWD/$bootFile" "${stage}/$dir/"; done
+        done
+        # The per-module options of ghc/compiler/Makefile
+        moduleFlags() {
+          case "$1" in
+            # Binary and BinIface are slow to compile and to run without -O
+            utils/Binary.hs) echo "-funbox-strict-fields -O" ;;
+            main/BinIface.hs|utils/FastMutInt.lhs) echo "-O" ;;
+            # Generated parsers
+            main/ParsePkgConf.hs|parser/Parser.hs) echo "-fno-warn-incomplete-patterns" ;;
+            parser/Lexer.hs) echo "-funbox-strict-fields" ;;
+            # CSE can common up top-level IORefs
+            compMan/CompManager.lhs|main/CmdLineOpts.lhs|main/DriverFlags.hs|main/DriverMkDepend.hs|main/DriverPipeline.hs|main/DriverState.hs|main/DriverUtil.hs|main/Finder.lhs|main/SysTools.lhs) echo "-fno-cse" ;;
+            # Includes the primop tables, which the recompilation check does not see
+            prelude/PrimOp.lhs) echo "-no-recomp" ;;
+          esac
+        }
+        while read -r module path; do
+          case "$path" in parser/Parser.hs) moduleOptFlags=-Onot ;; *) moduleOptFlags="${optFlags}" ;; esac
+          dir=$(dirname "$path")
+          ${ghc} +RTS -K50M -RTS "-B$NIX_BUILD_TOP/topdir" -v1 -C \
+            -cpp -fglasgow-exts -I. -IcodeGen -InativeGen -Iparser -DOMIT_NATIVE_CODEGEN \
+            '-#include' '"hschooks.h"' -recomp $importDirs $moduleOptFlags $(moduleFlags "$path") \
+            -o "${stage}/$dir/$module.hc" -ohi "${stage}/$dir/$module.hi" "$path"
+        done < ${order}
+
+        runHook postBuild
+      '';
+
+      # The .hi-boot links point into the build directory
+      installPhase = ''
+        runHook preInstall
+
+        find ${stage} -type l -delete
+        mkdir "$out"
+        cp -r ${stage} "$out/"
+
+        runHook postInstall
+      '';
+
+      meta = chainMeta // {
+        description = "GHC 6.2.2's compiler proper compiled to C for ${stage}";
+        license = lib.licenses.bsd3;
+      };
+    };
+
+  # Compiles the .hc files of `hc` with cc and links the compiler
+  linked =
+    {
+      stage,
+      hc,
+      passthru ? { },
+    }:
+    stdenv.mkDerivation {
+      pname = "ghc-6.2.2-${stage}";
+      version = "6.2.2";
+
+      inherit src;
+
+      __structuredAttrs = true;
+      strictDeps = true;
+
+      buildInputs = [ gmp ];
+
+      buildPhase = ''
+        runHook preBuild
+
+        ulimit -s unlimited
+        cflags="-std=gnu89 -O -w -fno-pie -DNO_REGS -DUSE_MINIINTERPRETER -D__GLASGOW_HASKELL__=602
+                -Ighc/includes -Ighc/compiler/parser -Ighc/compiler -Ilibraries/base/include"
+        mkdir obj bin
+        for hcFile in $(cd ${hc}/${stage} && find . -name '*.hc' | sort); do
+          cc -c -x c $cflags -fwrapv -include ghc/includes/Stg.h \
+            "${hc}/${stage}/$hcFile" -o "obj/$(echo "''${hcFile#./}" | tr / _ | sed 's/\.hc$//').o"
+        done
+        cc -c $cflags ghc/compiler/parser/hschooks.c -o obj/c_hschooks.o
+        cc -c $cflags ghc/compiler/cbits/rawSystem.c -o obj/c_rawSystem.o
+
+        # The -u symbols of the rts package's extra_ld_opts
+        undefinedSymbols=$(grep -o '"-u", "[A-Za-z_0-9]*"' ${chainFiles}/stage2/topdir/package.conf | sed 's/"-u", "\(.*\)"/-u \1/')
+        cc -no-pie -o bin/ghc obj/*.o -L${haskell98} -L${base}/lib -L${rts}/lib \
+          -lHShaskell98 -lHSbase -lHSbase_cbits -lHSrts -lm -lgmp -ldl $undefinedSymbols
+
+        ${mkTopdir haskell98}
+
+        runHook postBuild
+      '';
+
+      installPhase = ''
+        runHook preInstall
+
+        install -D bin/ghc "$out/bin/ghc"
+        cp -r topdir "$out/topdir"
+
+        runHook postInstall
+      '';
+
+      passthru = passthru // {
+        inherit hc;
+      };
+
+      meta = chainMeta // {
+        description = "GHC 6.2.2's compiler proper linked from its ${stage} C";
+        license = lib.licenses.bsd3;
+        mainProgram = "ghc";
+      };
+    };
+in
+linked {
+  stage = "stage2";
+  hc = mkHc { };
+  passthru = {
+    inherit
+      src
+      haskell98
+      mkHc
+      linked
+      ;
+  };
+}
diff --git a/pkgs/development/compilers/ghc/bootstrap/6.2.2/tree.nix b/pkgs/development/compilers/ghc/bootstrap/6.2.2/tree.nix
new file mode 100644
index 000000000000..a89d7d3ee347
--- /dev/null
+++ b/pkgs/development/compilers/ghc/bootstrap/6.2.2/tree.nix
@@ -0,0 +1,223 @@
+# GHC 6.2.2's source tree in the shape MicroHs compiles: the tarball with the
+# patch series applied, configured for an unregisterised x86-64 build, with
+# the parsers and primop tables regenerated and config.h completed.
+{
+  lib,
+  stdenv,
+  runCommand,
+  runCommandCC,
+  fetchurl,
+  perl,
+  python3Minimal,
+  chainFiles,
+  mhs,
+  mhsRuntime,
+  cpphs,
+  happy,
+  chainMeta,
+}:
+
+let
+  src = fetchurl {
+    url = "https://downloads.haskell.org/~ghc/6.2.2/ghc-6.2.2-src.tar.bz2";
+    hash = "sha256-oP5+uNRH8l+8YWzbziu04DlhqITCw3lp0eI1iLWIqFI=";
+  };
+
+  # parser/Lexer.hs as shipped (alex 2.0 output), its Addr# tables decoded into
+  # boxed arrays.  No alex exists before GHC 6.2.2 is built.
+  lexer =
+    runCommand "ghc-6.2.2-Lexer.hs"
+      {
+        __structuredAttrs = true;
+        strictDeps = true;
+        nativeBuildInputs = [ python3Minimal ];
+      }
+      ''
+        tar xjf ${src} --strip-components=4 ghc-6.2.2/ghc/compiler/parser/Lexer.hs
+        python3 ${chainFiles}/tools/convert-lexer.py Lexer.hs "$out"
+      '';
+
+  # The three happy grammars, with the portable template, then the fix-ups that
+  # make happy 1.19.5's output acceptable to GHC 6.2.2
+  parsers =
+    runCommand "ghc-6.2.2-parsers"
+      {
+        __structuredAttrs = true;
+        strictDeps = true;
+        nativeBuildInputs = [ happy ];
+      }
+      ''
+        grammars="main/ParsePkgConf parser/ParserCore parser/Parser"
+        tar xjf ${src} --strip-components=3 $(for grammar in $grammars; do echo "ghc-6.2.2/ghc/compiler/$grammar.y"; done)
+        for grammar in $grammars; do
+          mkdir -p "$out/$(dirname "$grammar")"
+          happy "$grammar.y" -o "$out/$grammar.hs"
+          sh ${chainFiles}/tools/fix-generated-parsers.sh "$out/$grammar.hs"
+        done
+      '';
+
+  # genprimopcode compiled by MicroHs, with its Parsec import served by a shim.
+  # The C goes through a file of a fixed name, since `mhs -o` with a binary
+  # compiles a temporary file whose random name stays in the symbol table.
+  genprimopcode =
+    runCommandCC "ghc-6.2.2-genprimopcode"
+      {
+        __structuredAttrs = true;
+        strictDeps = true;
+        nativeBuildInputs = [
+          mhs
+          cpphs
+        ];
+        meta.mainProgram = "genprimopcode";
+      }
+      ''
+        tar xjf ${src} --strip-components=4 ghc-6.2.2/ghc/utils/genprimopcode/Main.hs
+        patch -s Main.hs ${chainFiles}/tools/genprimopcode-Main.hs.patch
+        cp ${chainFiles}/shims/Parsec.hs Parsec.hs
+        mhs -XCPP -i. -i${chainFiles}/shims-h98 Main -ogenprimopcode.c
+        cc -w -O1 -I${mhsRuntime} -I${mhsRuntime}/unix \
+          ${mhsRuntime}/main.c ${mhsRuntime}/eval.c genprimopcode.c -lm -o genprimopcode
+        install -D genprimopcode "$out/bin/genprimopcode"
+      '';
+
+  # The tarball with the patch series applied, configured, with the headers
+  # ghc/includes/Makefile generates
+  configured = stdenv.mkDerivation {
+    pname = "ghc-6.2.2-configured";
+    version = "6.2.2";
+    inherit src;
+
+    prePatch = ''
+      appendToVar patches ${chainFiles}/patches/*.patch
+    '';
+
+    __structuredAttrs = true;
+    strictDeps = true;
+
+    nativeBuildInputs = [ perl ];
+
+    configurePhase = ''
+      runHook preConfigure
+
+      sh ./configure --enable-hc-boot --enable-hc-boot-unregisterised \
+        --host=x86_64-unknown-linux --build=x86_64-unknown-linux --target=x86_64-unknown-linux
+      make -C ghc/includes config.h
+
+      runHook postConfigure
+    '';
+
+    # -no-pie: a PIE linked with unresolved symbols ignored has text relocations
+    # that the loader refuses
+    buildPhase = ''
+      runHook preBuild
+
+      for header in DerivedConstants:mkDerivedConstants NativeDefs:mkNativeHdr; do
+        generator=''${header#*:}
+        cc -O2 -w -no-pie -include stdio.h -DNO_REGS -DUSE_MINIINTERPRETER -Ighc/includes \
+          -Wl,--unresolved-symbols=ignore-all "ghc/includes/$generator.c" -o "$generator"
+        "./$generator" > "ghc/includes/''${header%:*}.h"
+        rm "$generator"
+      done
+
+      runHook postBuild
+    '';
+
+    # config.log records the random names of the C compiler's temporary files
+    installPhase = ''
+      runHook preInstall
+
+      rm config.log
+      cp -a . "$out"
+
+      runHook postInstall
+    '';
+
+    meta = chainMeta // {
+      description = "GHC 6.2.2's source tree with the bootstrap patches applied, configured";
+      license = lib.licenses.bsd3;
+    };
+  };
+
+  # prelude/primops.txt and the ten tables ghc/compiler/Makefile makes from it.
+  # Only cpphs --noline --strip reproduces the shipped primops.txt.
+  primops =
+    runCommand "ghc-6.2.2-primops"
+      {
+        __structuredAttrs = true;
+        strictDeps = true;
+        nativeBuildInputs = [
+          cpphs
+          genprimopcode
+        ];
+      }
+      ''
+        ghcDir=${configured}/ghc
+        mkdir "$out"
+        cpphs --noline --strip "-I$ghcDir/includes" "$ghcDir/compiler/prelude/primops.txt.pp" > "$out/primops.txt"
+        for pair in data-decl:data-decl primop-tag:tag primop-list:list \
+                    has-side-effects:has-side-effects out-of-line:out-of-line \
+                    commutable:commutable needs-wrapper:needs-wrapper can-fail:can-fail \
+                    strictness:strictness primop-primop-info:primop-info; do
+          genprimopcode --"''${pair%%:*}" < "$out/primops.txt" > "$out/primop-''${pair##*:}.hs-incl"
+        done
+      '';
+
+  # main/Config.hs, as the compiler Makefile's rule writes it
+  config =
+    runCommandCC "ghc-6.2.2-config-hs"
+      {
+        __structuredAttrs = true;
+        strictDeps = true;
+      }
+      ''
+        sh ${chainFiles}/tools/config-hs.sh ${configured} ${chainFiles}/gen/config-hs.mk "$out"
+      '';
+
+  # The HTYPE_* defines that configure's K&R probes no longer produce under
+  # gcc 14 and later
+  htypes =
+    runCommandCC "ghc-6.2.2-htypes.h"
+      {
+        __structuredAttrs = true;
+        strictDeps = true;
+      }
+      ''
+        cc -O -w -o gen-htypes ${chainFiles}/tools/gen-htypes.c
+        ./gen-htypes > "$out"
+      '';
+in
+runCommand "ghc-6.2.2-tree"
+  {
+    __structuredAttrs = true;
+    strictDeps = true;
+
+    passthru = {
+      inherit
+        src
+        genprimopcode
+        parsers
+        primops
+        config
+        ;
+    };
+
+    meta = chainMeta // {
+      description = "GHC 6.2.2's configured source tree with the generated sources MicroHs needs";
+      license = lib.licenses.bsd3;
+    };
+  }
+  ''
+    cp -a ${configured} "$out"
+    chmod -R u+w "$out"
+    compilerDir="$out/ghc/compiler"
+    cp ${primops}/* "$compilerDir/prelude/"
+    cp -r --no-preserve=mode ${parsers}/. "$compilerDir/"
+    cp ${lexer} "$compilerDir/parser/Lexer.hs"
+
+    # The HTYPE_* defines go before the include guard's #endif
+    configHeader="$out/ghc/includes/config.h"
+    { sed '$d' "$configHeader"; cat ${htypes}; printf '\n#endif /* __FPTOOLS_CONFIG_H__ */\n'; } > config.h
+    mv config.h "$configHeader"
+
+    ln -s ../../utils/ghc-pkg "$compilerDir/utils/ghc-pkg"
+  ''
diff --git a/pkgs/development/compilers/ghc/bootstrap/default.nix b/pkgs/development/compilers/ghc/bootstrap/default.nix
new file mode 100644
index 000000000000..13e5048a866a
--- /dev/null
+++ b/pkgs/development/compilers/ghc/bootstrap/default.nix
@@ -0,0 +1,42 @@
+# GHC built from source, with no Haskell binary to start from.  Hugs (C) runs
+# MicroHs, MicroHs compiles GHC 6.2.2's compiler proper, and that compiler
+# then builds GHC 6.2.2's runtime and libraries and compiles itself until its
+# output reaches a fixed point.
+#
+# The chain, its patches and the reasons for each step come from
+# https://github.com/andreabedini/ghc-bootstrap.  The derivations here follow
+# that repository's, with Nixpkgs' hugs and microhs in place of its own, and
+# read the patches, shims and helper scripts from a pinned copy of it.
+{
+  lib,
+  newScope,
+  fetchFromGitHub,
+  microhs,
+}:
+
+lib.makeScope newScope (self: {
+  ghc-bootstrap-src = fetchFromGitHub {
+    owner = "andreabedini";
+    repo = "ghc-bootstrap";
+    rev = "436cc10129a2119a9de1389bcdbdae02fb7ed7fb";
+    hash = "sha256-F0y262lyEPmBN8Nt+6evb1SYO2ZQ+eIEndGrB2WwrRM=";
+  };
+
+  mhs = microhs;
+  # MicroHs's runtime sources, which programs compiled to C are linked with
+  mhsRuntime = "${microhs}/lib/mcabal/${microhs.haskellCompilerName}/packages/${microhs.haskellCompilerName}/data/src/runtime";
+  inherit (microhs) cpphs;
+
+  # The meta attributes every derivation of the chain shares
+  chainMeta = {
+    homepage = "https://github.com/andreabedini/ghc-bootstrap";
+    maintainers = with lib.maintainers; [ yiyu ];
+    platforms = [ "x86_64-linux" ];
+    # Hugs does not build with musl
+    badPlatforms = lib.systems.inspect.patterns.isMusl;
+  };
+
+  happy = self.callPackage ./happy.nix { };
+  gmp = self.callPackage ./gmp.nix { };
+  ghc622 = self.callPackage ./6.2.2 { };
+})
diff --git a/pkgs/development/compilers/ghc/bootstrap/gmp.nix b/pkgs/development/compilers/ghc/bootstrap/gmp.nix
new file mode 100644
index 000000000000..32a3a1d74baa
--- /dev/null
+++ b/pkgs/development/compilers/ghc/bootstrap/gmp.nix
@@ -0,0 +1,49 @@
+# GMP 6.1.2, the last release before 6.2 made mpz_init lazy.  Newer GMP leaves
+# a zero result pointing at a static limb, which GHC before 8.0 treats as a heap
+# object that its garbage collector then follows.
+{
+  lib,
+  stdenv,
+  fetchurl,
+  m4,
+  chainMeta,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "gmp";
+  version = "6.1.2";
+
+  src = fetchurl {
+    url = "mirror://gnu/gmp/gmp-${finalAttrs.version}.tar.xz";
+    hash = "sha256-h7Vl6JqaaE/k6+7duDmdziWZ+ckEmFTKjA373qDiGRI=";
+  };
+
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  nativeBuildInputs = [ m4 ];
+
+  # The K&R test programs of a 2016 configure fail under C23
+  env.CFLAGS = "-O2 -std=gnu11";
+
+  configureFlags = [
+    # Generic C, so the result does not depend on the build machine's CPU
+    "--disable-assembly"
+    "--with-pic"
+  ];
+
+  enableParallelBuilding = true;
+
+  doCheck = true;
+
+  meta = chainMeta // {
+    description = "GNU multiple precision arithmetic library, version 6.1.2 for GHC 6.2.2";
+    homepage = "https://gmplib.org/";
+    license =
+      with lib.licenses;
+      OR [
+        lgpl3Plus
+        gpl2Plus
+      ];
+  };
+})
diff --git a/pkgs/development/compilers/ghc/bootstrap/happy.nix b/pkgs/development/compilers/ghc/bootstrap/happy.nix
new file mode 100644
index 000000000000..0931da1dae3e
--- /dev/null
+++ b/pkgs/development/compilers/ghc/bootstrap/happy.nix
@@ -0,0 +1,83 @@
+# happy 1.19.5 compiled by MicroHs.  happy's own parsers are happy output, so
+# they come from the chain's seed, and the check phase requires the happy built
+# from them to regenerate them byte for byte.
+{
+  lib,
+  stdenv,
+  fetchurl,
+  makeBinaryWrapper,
+  ghc-bootstrap-src,
+  mhs,
+  mhsRuntime,
+  cpphs,
+  chainMeta,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "happy-mhs";
+  version = "1.19.5";
+
+  src = fetchurl {
+    url = "mirror://hackage/happy-${finalAttrs.version}/happy-${finalAttrs.version}.tar.gz";
+    hash = "sha256-YvA6wR17S5kT8hL1qi7uEIfztG3AfXmdQeGFT/AoQ9o=";
+  };
+
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  nativeBuildInputs = [
+    mhs
+    cpphs
+    makeBinaryWrapper
+  ];
+
+  buildPhase = ''
+    runHook preBuild
+
+    mkdir datadir
+    cpphs --noline templates/GenericTemplate.hs > datadir/HappyTemplate
+    export HAPPY_DATADIR="$PWD/datadir"
+    cp ${ghc-bootstrap-src}/happy/happy-seed/*.hs src/
+    mhs -XCPP -i${ghc-bootstrap-src}/happy/noglr -i${ghc-bootstrap-src}/common/shims \
+      -i${ghc-bootstrap-src}/happy/shim -isrc Main -ohappy.c
+    cc -w -O1 -I${mhsRuntime} -I${mhsRuntime}/unix \
+      ${mhsRuntime}/main.c ${mhsRuntime}/eval.c happy.c -lm -o happy
+
+    mkdir regen
+    for p in Parser AttrGrammarParser; do
+      (cd src && ../happy "$p.ly" -o "../regen/$p.hs")
+    done
+
+    runHook postBuild
+  '';
+
+  doCheck = true;
+
+  checkPhase = ''
+    runHook preCheck
+
+    for p in Parser AttrGrammarParser; do
+      cmp "regen/$p.hs" "src/$p.hs"
+    done
+
+    runHook postCheck
+  '';
+
+  installPhase = ''
+    runHook preInstall
+
+    install -D happy "$out/libexec/happy"
+    install -Dm644 datadir/HappyTemplate "$out/share/happy/HappyTemplate"
+    makeWrapper "$out/libexec/happy" "$out/bin/happy" \
+      --set-default HAPPY_DATADIR "$out/share/happy"
+
+    runHook postInstall
+  '';
+
+  meta = chainMeta // {
+    description = "Parser generator for Haskell, version 1.19.5 compiled by MicroHs";
+    homepage = "https://www.haskell.org/happy/";
+    license = lib.licenses.bsd2;
+    mainProgram = "happy";
+  };
+})
diff --git a/pkgs/top-level/haskell-packages.nix b/pkgs/top-level/haskell-packages.nix
index 984f88c5df2e..6ca5ffff898e 100644
--- a/pkgs/top-level/haskell-packages.nix
+++ b/pkgs/top-level/haskell-packages.nix
@@ -16,6 +16,7 @@ let
     "ghc902Binary"
     "ghc966DebianBinary"
     "ghc984Binary"
+    "ghc622Bootstrap" # GHCs bootstrapped from source
   ];
 
   haskellLibUncomposable = import ../development/haskell-modules/lib {
@@ -103,6 +104,12 @@ in
 
       ghc984Binary = callPackage ../development/compilers/ghc/9.8.4-binary.nix { };
 
+      # Built from source through Hugs and MicroHs, without a GHC binary
+      ghc622Bootstrap =
+        (callPackage ../development/compilers/ghc/bootstrap {
+          inherit (bb.compiler) microhs;
+        }).ghc622;
+
       ghc948 = callPackage ../development/compilers/ghc/9.4.8.nix {
         bootPkgs =
           # Building with 9.2 is broken due to
diff --git a/pkgs/top-level/release-haskell.nix b/pkgs/top-level/release-haskell.nix
index 83096bc16cd0..77800bd0749f 100644
--- a/pkgs/top-level/release-haskell.nix
+++ b/pkgs/top-level/release-haskell.nix
@@ -369,7 +369,9 @@ let
           {
             haskell.compiler = packagePlatforms (
               # hugs doesn't build on musl yet
-              lib.filterAttrs (name: _: !(lib.hasPrefix "microhs" name)) pkgs.pkgsMusl.haskell.compiler
+              lib.filterAttrs (
+                name: _: !(lib.hasPrefix "microhs" name || name == "ghc622Bootstrap")
+              ) pkgs.pkgsMusl.haskell.compiler
             );
 
             # Get some cache going for MUSL-enabled GHC.
