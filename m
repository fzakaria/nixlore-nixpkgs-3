From: "Alex Epelde" <alex@epelde.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] lean4: bundle kernels
Date: Sun, 22 Nov 2026 17:56:08 +0000
Message-ID: <591796.patch.c7ed1845dca5@nixpkgs.nixlore.dev>
In-Reply-To: <591796@nixpkgs.nixlore.dev>
References: <591796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591796/commits/c7ed1845dca5e7249a828dc75c65dccd47742b1b
X-GitHub-Login: alejo7797
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That's:
- leanchecker-paranoid
- con-leche
- con-ron

Unfortunately, lean4lean and nanoda are not bundled (they aren't bundled
by upstream right now either).
See https://github.com/leanprover/lean4/pull/16903
---
 pkgs/by-name/le/lean4-unwrapped/package.nix   | 221 +++++++++++++++
 .../patches/lake-check-fix-bwrap.patch        |  11 +
 .../patches/macos-test-flags-gnu.patch        |  42 +++
 .../le/lean4/macos-test-flags-gnu.patch       |  42 ---
 pkgs/by-name/le/lean4/package.nix             | 264 +++---------------
 pkgs/by-name/le/lean4/tests.nix               |  39 +++
 pkgs/by-name/le/lean4/wrapper.nix             |  44 +++
 7 files changed, 396 insertions(+), 267 deletions(-)
 create mode 100644 pkgs/by-name/le/lean4-unwrapped/package.nix
 create mode 100644 pkgs/by-name/le/lean4-unwrapped/patches/lake-check-fix-bwrap.patch
 create mode 100644 pkgs/by-name/le/lean4-unwrapped/patches/macos-test-flags-gnu.patch
 delete mode 100644 pkgs/by-name/le/lean4/macos-test-flags-gnu.patch
 create mode 100644 pkgs/by-name/le/lean4/tests.nix
 create mode 100644 pkgs/by-name/le/lean4/wrapper.nix

diff --git a/pkgs/by-name/le/lean4-unwrapped/package.nix b/pkgs/by-name/le/lean4-unwrapped/package.nix
new file mode 100644
index 000000000000..589240871f16
--- /dev/null
+++ b/pkgs/by-name/le/lean4-unwrapped/package.nix
@@ -0,0 +1,221 @@
+{
+  lib,
+  stdenv,
+  cmake,
+  cctools,
+  fetchFromGitHub,
+  gitMinimal,
+  runtimeShell,
+  which,
+  gmp,
+  cadical,
+  cadical' ? cadical.override { version = "3.0.1"; },
+  leangz,
+  openssl,
+  pkg-config,
+  libuv,
+  enableMimalloc ? true,
+  fetchpatch,
+  ctestCheckHook,
+  coreutils,
+  curl,
+  perl,
+  python3,
+  tzdata,
+  versionCheckHook,
+
+  # Official releases go up to `stage2`.  It should typically be enough to build `stage1`, but
+  # obscure issues can arise if the checked-in `stage0` is not up-to-date.
+  leanStage ? 2,
+}:
+
+assert lib.elem leanStage [
+  1
+  2
+  3
+];
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "lean4-unwrapped";
+  version = "4.37.1";
+
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  src = fetchFromGitHub {
+    owner = "leanprover";
+    repo = "lean4";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-hQrGbXoGd6/j2taKTGeY3XQ+clK5YFHYPHoQhDgBZms=";
+  };
+
+  patches = [
+    # See: https://github.com/leanprover/lean4/issues/17194
+    ./patches/macos-test-flags-gnu.patch
+
+    # `lake check` tries to bind mount *onto* a symlink!
+    ./patches/lake-check-fix-bwrap.patch
+
+    # Don't export `libcadical.a`'s symbols in Lean's shared libraries
+    (fetchpatch {
+      name = "cadical-no-reexport.patch";
+      url = "https://github.com/leanprover/lean4/commit/f6e08dbb2bc5e4f297d1a219f4da17d0abafde4d.patch";
+      hash = "sha256-MpXrHmGBWgEUX7E460fJX9CPfDoT5QEk4a1npCzVqJg=";
+    })
+  ];
+
+  postPatch = ''
+    chmod +x tests/lake/tests/samply/mock-samply.py
+    patchShebangs --build stage0/src/bin/ src/bin/ tests/
+
+    substituteInPlace src/lean.mk.in \
+      --replace-fail 'SHELL = /usr/bin/env bash' \
+                     'SHELL = ${runtimeShell}'
+
+    substituteInPlace src/lake/Lake/CLI/Check.lean \
+      --replace-fail 'cmd := "which"' \
+                     'cmd := "${lib.getExe which}"'
+
+    substituteInPlace tests/lake/tests/fake-bwrap.sh \
+      --replace-fail 'ENV_BIN=/usr/bin/env' \
+                     'ENV_BIN=${coreutils}/bin/env'
+  '';
+
+  nativeBuildInputs = [
+    cadical'
+    cmake
+    pkg-config
+    leangz # Provides leantar
+    gitMinimal
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isDarwin [
+    cctools.libtool
+  ];
+
+  buildInputs = [
+    cadical'
+    gmp
+    libuv
+    openssl
+  ];
+
+  # Using a vendored version rather than nixpkgs' version to match the exact version required by
+  # Lean.  Apparently, even a slight version change can impact greatly the final performance.
+  mimalloc-src = fetchFromGitHub {
+    owner = "microsoft";
+    repo = "mimalloc";
+    tag = "v3.4.5";
+    hash = "sha256-vNVZw2YsDkf0GcdFTNb/fXMQLQYvoc8P425LupPShpo=";
+  };
+
+  preConfigure = ''
+    mkdir -p ''${cmakeBuildDir:-build}/mimalloc/src/
+    ln -s ${finalAttrs.mimalloc-src} ''${cmakeBuildDir:-build}/mimalloc/src/mimalloc
+  '';
+
+  # Intentionally untyped i.e. no `-DFOO:BOOL=FALSE`. The top-level CMakeLists.txt will not forward
+  # the flags to each stage otherwise.
+  cmakeFlags = [
+    "-DCADICAL_INCLUDE_DIR=${lib.getDev cadical'}/include"
+    "-DCADICAL_LIB=${lib.getLib cadical'}/lib/libcadical.a"
+
+    "-DFETCHCONTENT_FULLY_DISCONNECTED=ON"
+    "-DUSE_MIMALLOC=${if enableMimalloc then "ON" else "OFF"}"
+
+    "-DUSE_GITHASH=OFF"
+    "-DINSTALL_LICENSE=OFF"
+
+    # Better log output with a "dumb" terminal
+    "-DLEAN_EXTRA_LAKE_OPTS=--no-ansi"
+
+    # Fix `System.Platform.target` not being set
+    "-DLEAN_PLATFORM_TARGET=${stdenv.hostPlatform.config}"
+  ];
+
+  preBuild = ''
+    if [ -z "$enableParallelBuilding" ]; then
+      export LEAN_NUM_THREADS=1
+    else
+      export LEAN_NUM_THREADS=$NIX_BUILD_CORES
+    fi
+  '';
+
+  buildFlags = [
+    "all"
+    "stage${toString leanStage}"
+  ];
+
+  # Built separately by upstream CI too
+  postBuild = ''
+    make -C stage${toString leanStage} ''${enableParallelBuilding:+-j$NIX_BUILD_CORES} \
+      SHELL="$SHELL" leanchecker-paranoid
+  '';
+
+  nativeCheckInputs = [
+    ctestCheckHook
+    curl # Needed by tests/lake/tests/samply/test.sh
+    perl
+    python3
+    tzdata
+  ];
+
+  ctestFlags = [
+    "--test-dir"
+    "stage${toString leanStage}"
+  ];
+
+  disabledTests = [
+    # Assumes we are in a git repo
+    "lint.py"
+
+    # Fails without network access
+    "async/elab/async_dns.lean"
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isDarwin [
+    # These tests call `uv_os_setpriority`, which fails with `EPERM` in Darwin builds
+    "async/elab/async_systems_info.lean"
+    "async/elab/uv_priority_edge_cases.lean"
+
+    # Fails mysteriously, and only on Darwin. Possibly because of differences between
+    # GNU cat and BSD cat:
+    # `cat: -: input file is output file`
+    "elab/closedStdio.lean"
+  ];
+
+  __darwinAllowLocalNetworking = true;
+
+  doCheck = true;
+
+  installFlags = [
+    "-C"
+    "stage${toString leanStage}"
+  ];
+
+  postFixup = ''
+    # Replace the installed copies of `leantar` and `cadical` with symlinks
+    ln -sf ${leangz}/bin/leantar $out/bin/leantar
+    ln -sf ${cadical'}/bin/cadical $out/bin/cadical
+  '';
+
+  nativeInstallCheckInputs = [
+    versionCheckHook
+  ];
+
+  doInstallCheck = true;
+
+  meta = {
+    description = "Automatic and interactive theorem prover";
+    homepage = "https://leanprover.github.io/";
+    changelog = "https://github.com/leanprover/lean4/blob/${finalAttrs.src.tag}/RELEASES.md";
+    license = lib.licenses.asl20;
+    platforms = lib.platforms.all;
+    maintainers = with lib.maintainers; [
+      danielbritten
+      jthulhu
+      nadja-y
+      niklashh
+      alejo7797
+    ];
+    mainProgram = "lean";
+  };
+})
diff --git a/pkgs/by-name/le/lean4-unwrapped/patches/lake-check-fix-bwrap.patch b/pkgs/by-name/le/lean4-unwrapped/patches/lake-check-fix-bwrap.patch
new file mode 100644
index 000000000000..c165730189a7
--- /dev/null
+++ b/pkgs/by-name/le/lean4-unwrapped/patches/lake-check-fix-bwrap.patch
@@ -0,0 +1,11 @@
+--- a/src/lake/Lake/CLI/Check.lean
++++ b/src/lake/Lake/CLI/Check.lean
+@@ -581,5 +581,7 @@
+     -- Resolved rather than left to `PATH`: an external kernel installed under the home directory
+     -- the sandbox covers has to be bound back, which needs its path.
+-    let kernelExe := (← whichExe kernelCommand[0]!).getD kernelCommand[0]!
++    let kernelExe ← match ← whichExe kernelCommand[0]! with
++      | some path => IO.FS.realPath path
++      | none => pure (kernelCommand[0]! : System.FilePath)
+     let spawnArgs := {
+       cmd := kernelExe.toString,
diff --git a/pkgs/by-name/le/lean4-unwrapped/patches/macos-test-flags-gnu.patch b/pkgs/by-name/le/lean4-unwrapped/patches/macos-test-flags-gnu.patch
new file mode 100644
index 000000000000..e7d6c6254e99
--- /dev/null
+++ b/pkgs/by-name/le/lean4-unwrapped/patches/macos-test-flags-gnu.patch
@@ -0,0 +1,42 @@
+diff --git a/tests/lake/tests/common.sh b/tests/lake/tests/common.sh
+index 6d2c7023a4..2f8d544145 100644
+--- a/tests/lake/tests/common.sh
++++ b/tests/lake/tests/common.sh
+@@ -29,15 +29,9 @@ LIB_PREFIX=lib
+ SHARED_LIB_EXT=so
+ fi
+ 
+-if [ "$UNAME" = Darwin ] || [ "$UNAME" = FreeBSD ]; then
+-  sed_i() { sed -i '' "$@"; }
+-  stat_ch() { stat -f %l -- "$1"; }
+-  TAIL=gtail
+-else
+-  sed_i() { sed -i "$@"; }
+-  stat_ch() { stat -c %h -- "$1"; }
+-  TAIL=tail
+-fi
++sed_i() { sed -i "$@"; }
++stat_ch() { stat -c %h -- "$1"; }
++TAIL=tail
+ 
+ if [ "$OS" = Windows_NT ]; then
+   norm_path() { cygpath -u "$1";  }
+diff --git a/tests/pkg/ver_clash/run_test.sh b/tests/pkg/ver_clash/run_test.sh
+index ee7b1ef6a4..fc81bdb67e 100644
+--- a/tests/pkg/ver_clash/run_test.sh
++++ b/tests/pkg/ver_clash/run_test.sh
+@@ -31,13 +31,7 @@ cd "$WORK_DIR"
+ # Since committing a Git repository to a Git repository is not well-supported,
+ # We reinitialize the repositories on each test.
+ 
+-# Stolen from the lake test suite
+-UNAME="$(uname)"
+-if [ "$UNAME" = Darwin ] || [ "$UNAME" = FreeBSD ]; then
+-  sed_i() { sed -i '' "$@"; }
+-else
+-  sed_i() { sed -i "$@"; }
+-fi
++sed_i() { sed -i "$@"; }
+ 
+ # Stolen from the lake test suite
+ init_git() {
diff --git a/pkgs/by-name/le/lean4/macos-test-flags-gnu.patch b/pkgs/by-name/le/lean4/macos-test-flags-gnu.patch
deleted file mode 100644
index e7d6c6254e99..000000000000
--- a/pkgs/by-name/le/lean4/macos-test-flags-gnu.patch
+++ /dev/null
@@ -1,42 +0,0 @@
-diff --git a/tests/lake/tests/common.sh b/tests/lake/tests/common.sh
-index 6d2c7023a4..2f8d544145 100644
---- a/tests/lake/tests/common.sh
-+++ b/tests/lake/tests/common.sh
-@@ -29,15 +29,9 @@ LIB_PREFIX=lib
- SHARED_LIB_EXT=so
- fi
- 
--if [ "$UNAME" = Darwin ] || [ "$UNAME" = FreeBSD ]; then
--  sed_i() { sed -i '' "$@"; }
--  stat_ch() { stat -f %l -- "$1"; }
--  TAIL=gtail
--else
--  sed_i() { sed -i "$@"; }
--  stat_ch() { stat -c %h -- "$1"; }
--  TAIL=tail
--fi
-+sed_i() { sed -i "$@"; }
-+stat_ch() { stat -c %h -- "$1"; }
-+TAIL=tail
- 
- if [ "$OS" = Windows_NT ]; then
-   norm_path() { cygpath -u "$1";  }
-diff --git a/tests/pkg/ver_clash/run_test.sh b/tests/pkg/ver_clash/run_test.sh
-index ee7b1ef6a4..fc81bdb67e 100644
---- a/tests/pkg/ver_clash/run_test.sh
-+++ b/tests/pkg/ver_clash/run_test.sh
-@@ -31,13 +31,7 @@ cd "$WORK_DIR"
- # Since committing a Git repository to a Git repository is not well-supported,
- # We reinitialize the repositories on each test.
- 
--# Stolen from the lake test suite
--UNAME="$(uname)"
--if [ "$UNAME" = Darwin ] || [ "$UNAME" = FreeBSD ]; then
--  sed_i() { sed -i '' "$@"; }
--else
--  sed_i() { sed -i "$@"; }
--fi
-+sed_i() { sed -i "$@"; }
- 
- # Stolen from the lake test suite
- init_git() {
diff --git a/pkgs/by-name/le/lean4/package.nix b/pkgs/by-name/le/lean4/package.nix
index 628dae4cde45..957cee83c17f 100644
--- a/pkgs/by-name/le/lean4/package.nix
+++ b/pkgs/by-name/le/lean4/package.nix
@@ -1,234 +1,48 @@
 {
-  lib,
+  callPackage,
   stdenv,
-  cmake,
-  cctools,
-  fetchFromGitHub,
-  gitMinimal,
-  runtimeShell,
-  which,
-  gmp,
-  cadical,
-  cadical' ? cadical.override { version = "3.0.1"; },
-  leangz,
-  makeWrapper,
-  openssl,
-  pkg-config,
-  libuv,
-  enableMimalloc ? true,
-  fetchpatch,
-  ctestCheckHook,
-  coreutils,
-  curl,
-  perl,
-  python3,
-  tzdata,
-  versionCheckHook,
-  runCommand,
-
-  # Official releases go up to `stage2`.  It should typically be enough to build `stage1`, but
-  # obscure issues can arise if the checked-in `stage0` is not up-to-date.
-  leanStage ? 2,
+  con-leche,
+  con-ron,
+  lean4-unwrapped,
+  # lean4lean,
+  leanPackages,
+  # nanoda-lib,
 }:
 
-assert lib.elem leanStage [
-  1
-  2
-  3
-];
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "lean4";
-  version = "4.37.1";
-
-  __structuredAttrs = true;
-  strictDeps = true;
-
-  src = fetchFromGitHub {
-    owner = "leanprover";
-    repo = "lean4";
-    tag = "v${finalAttrs.version}";
-    hash = "sha256-hQrGbXoGd6/j2taKTGeY3XQ+clK5YFHYPHoQhDgBZms=";
+let
+  lean4Minimal = callPackage ./wrapper.nix {
+    variant = "-minimal";
+    inherit
+      stdenv
+      lean4-unwrapped
+      ;
   };
 
-  patches = [
-    # Darwin's stdenv uses GNU sed and the GNU coreutils
-    ./macos-test-flags-gnu.patch
-
-    # Don't export `libcadical.a`'s symbols in Lean's shared libraries
-    (fetchpatch {
-      name = "cadical-no-reexport.patch";
-      url = "https://github.com/leanprover/lean4/commit/f6e08dbb2bc5e4f297d1a219f4da17d0abafde4d.patch";
-      hash = "sha256-MpXrHmGBWgEUX7E460fJX9CPfDoT5QEk4a1npCzVqJg=";
-    })
-  ];
-
-  postPatch = ''
-    chmod +x tests/lake/tests/samply/mock-samply.py
-    patchShebangs --build stage0/src/bin/ src/bin/ tests/
-
-    substituteInPlace src/lean.mk.in \
-      --replace-fail 'SHELL = /usr/bin/env bash' \
-                     'SHELL = ${runtimeShell}'
-
-    substituteInPlace src/lake/Lake/CLI/Check.lean \
-      --replace-fail 'cmd := "which"' \
-                     'cmd := "${lib.getExe which}"'
-
-    substituteInPlace tests/lake/tests/fake-bwrap.sh \
-      --replace-fail 'ENV_BIN=/usr/bin/env' \
-                     'ENV_BIN=${coreutils}/bin/env'
-  '';
-
-  nativeBuildInputs = [
-    cadical'
-    cmake
-    pkg-config
-    makeWrapper
-    leangz # Provides leantar
-    gitMinimal
-  ]
-  ++ lib.optionals stdenv.hostPlatform.isDarwin [
-    cctools.libtool
-  ];
-
-  buildInputs = [
-    cadical'
-    gmp
-    libuv
-    openssl
-  ];
-
-  # Using a vendored version rather than nixpkgs' version to match the exact version required by
-  # Lean.  Apparently, even a slight version change can impact greatly the final performance.
-  mimalloc-src = fetchFromGitHub {
-    owner = "microsoft";
-    repo = "mimalloc";
-    tag = "v3.4.5";
-    hash = "sha256-vNVZw2YsDkf0GcdFTNb/fXMQLQYvoc8P425LupPShpo=";
+  lean4MinimalPackages = leanPackages.overrideScope (
+    _: _: {
+      lean4 = lean4Minimal;
+    }
+  );
+
+  kernels = {
+    con-leche = con-leche.override { leanPackages = lean4MinimalPackages; };
+    inherit con-ron;
+    # lean4lean = lean4lean.override { leanPackages = lean4MinimalPackages; };
+    # inherit nanoda-lib;
   };
 
-  preConfigure = ''
-    mkdir -p ''${cmakeBuildDir:-build}/mimalloc/src/
-    ln -s ${finalAttrs.mimalloc-src} ''${cmakeBuildDir:-build}/mimalloc/src/mimalloc
-  '';
-
-  # Intentionally untyped i.e. no `-DFOO:BOOL=FALSE`. The top-level CMakeLists.txt will not forward
-  # the flags to each stage otherwise.
-  cmakeFlags = [
-    "-DCADICAL_INCLUDE_DIR=${lib.getDev cadical'}/include"
-    "-DCADICAL_LIB=${lib.getLib cadical'}/lib/libcadical.a"
-
-    "-DFETCHCONTENT_FULLY_DISCONNECTED=ON"
-    "-DUSE_MIMALLOC=${if enableMimalloc then "ON" else "OFF"}"
-
-    "-DUSE_GITHASH=OFF"
-    "-DINSTALL_LICENSE=OFF"
-
-    # Better log output with a "dumb" terminal
-    "-DLEAN_EXTRA_LAKE_OPTS=--no-ansi"
-
-    # Fix `System.Platform.target` not being set
-    "-DLEAN_PLATFORM_TARGET=${stdenv.hostPlatform.config}"
-  ];
-
-  preBuild = ''
-    if [ -z "$enableParallelBuilding" ]; then
-      export LEAN_NUM_THREADS=1
-    else
-      export LEAN_NUM_THREADS=$NIX_BUILD_CORES
-    fi
-  '';
-
-  buildFlags = [
-    "all"
-    "stage${toString leanStage}"
-  ];
-
-  nativeCheckInputs = [
-    ctestCheckHook
-    curl # Needed by tests/lake/tests/samply/test.sh
-    perl
-    python3
-    tzdata
-  ];
-
-  ctestFlags = [
-    "--test-dir"
-    "stage${toString leanStage}"
-  ];
-
-  disabledTests = [
-    # Assumes we are in a git repo
-    "lint.py"
-
-    # Fails without network access
-    "async/elab/async_dns.lean"
-  ]
-  ++ lib.optionals stdenv.hostPlatform.isDarwin [
-    # These tests call `uv_os_setpriority`, which fails with `EPERM` in Darwin builds
-    "async/elab/async_systems_info.lean"
-    "async/elab/uv_priority_edge_cases.lean"
-
-    # Fails mysteriously, and only on Darwin. Possibly because of differences between
-    # GNU cat and BSD cat:
-    # `cat: -: input file is output file`
-    "elab/closedStdio.lean"
-  ];
-
-  __darwinAllowLocalNetworking = true;
-
-  doCheck = true;
-
-  installFlags = [
-    "-C"
-    "stage${toString leanStage}"
-  ];
-
-  postFixup = ''
-    # Replace the installed copies of `leantar` and `cadical` with symlinks
-    ln -sf ${leangz}/bin/leantar $out/bin/leantar
-    ln -sf ${cadical'}/bin/cadical $out/bin/cadical
-
-    wrapProgram $out/bin/lake \
-      --set-default LEAN_CC ${stdenv.cc}/bin/cc \
-      --set-default LEAN_AR ${stdenv.cc.bintools.bintools}/bin/ar
-  '';
-
-  nativeInstallCheckInputs = [
-    versionCheckHook
-  ];
-
-  doInstallCheck = true;
-
-  passthru.tests.smoke =
-    runCommand "lean4-smoke-test" { nativeBuildInputs = [ finalAttrs.finalPackage ]; }
-      ''
-        lean --stdin <<EOF
-        import Std
-        example : 1 + 1 = 2 := by decide
-        example : ∀ (x y : BitVec 8), x &&& y = y &&& x := by bv_decide
-        EOF
-
-        lake new hello
-        lake -d hello --no-ansi exe hello
-
-        touch $out
-      '';
-
-  meta = {
-    description = "Automatic and interactive theorem prover";
-    homepage = "https://leanprover.github.io/";
-    changelog = "https://github.com/leanprover/lean4/blob/${finalAttrs.src.tag}/RELEASES.md";
-    license = lib.licenses.asl20;
-    platforms = lib.platforms.all;
-    maintainers = with lib.maintainers; [
-      danielbritten
-      jthulhu
-      nadja-y
-      niklashh
-      alejo7797
-    ];
-    mainProgram = "lean";
+  lean4 = callPackage ./wrapper.nix {
+    extraPackages = builtins.attrValues kernels;
+    inherit
+      stdenv
+      lean4-unwrapped
+      ;
+    passthru = {
+      tests = callPackage ./tests.nix { inherit lean4; };
+      inherit kernels;
+      minimal = lean4Minimal;
+    };
   };
-})
+in
+
+lean4
diff --git a/pkgs/by-name/le/lean4/tests.nix b/pkgs/by-name/le/lean4/tests.nix
new file mode 100644
index 000000000000..99355d0ce91c
--- /dev/null
+++ b/pkgs/by-name/le/lean4/tests.nix
@@ -0,0 +1,39 @@
+{
+  runCommand,
+  lean4,
+  leanPackages,
+}:
+
+let
+  thisLeanPackages = leanPackages.overrideScope (
+    _: _: {
+      inherit lean4;
+    }
+  );
+in
+
+{
+  smoke = runCommand "lean4-smoke-test" { nativeBuildInputs = [ lean4 ]; } ''
+    lean --stdin <<EOF
+    import Std
+    example : 1 + 1 = 2 := by decide
+    example : ∀ (x y : BitVec 8), x &&& y = y &&& x := by bv_decide
+    EOF
+
+    lake new hello
+    lake -d hello --no-ansi exe hello
+
+    touch $out
+  '';
+
+  checktest = thisLeanPackages.buildLakePackage {
+    pname = "lean4-check-test";
+    version = "0.1.0";
+    src = "${lean4.unwrapped.src}/tests/lake/tests/check-paranoid";
+    checkPhase = ''
+      lake check --paranoid --inadvisably-no-sandbox
+      lake comparator --config config.json --paranoid --inadvisably-no-sandbox
+    '';
+    doCheck = true;
+  };
+}
diff --git a/pkgs/by-name/le/lean4/wrapper.nix b/pkgs/by-name/le/lean4/wrapper.nix
new file mode 100644
index 000000000000..d93b11a25f8e
--- /dev/null
+++ b/pkgs/by-name/le/lean4/wrapper.nix
@@ -0,0 +1,44 @@
+{
+  symlinkJoin,
+  makeWrapper,
+  stdenv,
+  lean4-unwrapped,
+  variant ? "",
+  extraPackages ? [ ],
+  passthru ? { },
+}:
+
+symlinkJoin {
+  pname = "lean4${variant}";
+  inherit (lean4-unwrapped) version;
+
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  paths = [
+    lean4-unwrapped
+  ]
+  ++ extraPackages;
+
+  nativeBuildInputs = [ makeWrapper ];
+
+  postBuild = ''
+    if [[ -f $out/bin/olean-compare ]]; then
+      # TODO: make this cleaner
+      rm $out/bin/olean-compare
+    fi
+
+    wrapProgram $out/bin/lake \
+      --set LAKE_OVERRIDE_LEAN 1 \
+      --set LEAN_SYSROOT $out \
+      --set-default LEAN_CC ${stdenv.cc}/bin/cc \
+      --set-default LEAN_AR ${stdenv.cc.bintools.bintools}/bin/ar
+  '';
+
+  passthru = {
+    unwrapped = lean4-unwrapped;
+  }
+  // passthru;
+
+  inherit (lean4-unwrapped) meta;
+}
