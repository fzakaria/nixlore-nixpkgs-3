From: "Alex Epelde" <alex@epelde.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/14] leanPackages.lean4: replace with top-level lean4, leanPackages.*: update to match v4.36.0 toolchain
Date: Thu, 12 Nov 2026 23:14:46 +0000
Message-ID: <587419.patch.ebe533ee8a99@nixpkgs.nixlore.dev>
In-Reply-To: <587419@nixpkgs.nixlore.dev>
References: <587419@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587419/commits/ebe533ee8a991566fd13a5ab4364062b8c3ad25d
X-GitHub-Login: alejo7797
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261112231446.PtEkxYh0qZVKSPoHq_vrmsXpyVmWgXnPSuef2jGinds@z>

- Update documentation to reflect current state of leanPackages.lean4
---
 doc/languages-frameworks/lean4.section.md     |  10 +-
 pkgs/development/lean-modules/Cli/default.nix |   4 +-
 .../lean-modules/LeanSearchClient/default.nix |   6 +-
 pkgs/development/lean-modules/Qq/default.nix  |   6 +-
 .../lean-modules/aesop/default.nix            |   6 +-
 .../lean-modules/batteries/default.nix        |   6 +-
 .../lean-modules/importGraph/default.nix      |   6 +-
 .../lean-modules/lean4/default.nix            | 160 ------------------
 .../lean-modules/mathlib/default.nix          |   4 +-
 .../lean-modules/plausible/default.nix        |   6 +-
 .../lean-modules/proofwidgets/default.nix     |   6 +-
 pkgs/top-level/lean-packages.nix              |   6 +-
 12 files changed, 31 insertions(+), 195 deletions(-)
 delete mode 100644 pkgs/development/lean-modules/lean4/default.nix

diff --git a/doc/languages-frameworks/lean4.section.md b/doc/languages-frameworks/lean4.section.md
index 62f88bd0371f..50a02fe9146a 100644
--- a/doc/languages-frameworks/lean4.section.md
+++ b/doc/languages-frameworks/lean4.section.md
@@ -1,6 +1,6 @@
 # Lean 4 {#sec-language-lean4}
 
-Lean 4 is a strict functional language with dependent types. `leanPackages` provides the toolchain and a curated set of libraries — including the full mathlib dependency tree — with its own Lean toolchain. A standalone compiler is also available as `pkgs.lean4` for use outside the package set.
+Lean 4 is a strict functional language with dependent types. `leanPackages` provides the toolchain and a curated set of libraries — including the full mathlib dependency tree.
 
 ## Building Lean 4 projects with `buildLakePackage` {#lean4-buildLakePackage}
 
@@ -26,11 +26,11 @@ A `lake-manifest.json` is required at the project root. If all dependencies are
 
 ## Development shells {#lean4-dev-shells}
 
-In `nix develop`, the scoped `lean4` and `buildLakePackage` provide the same toolchain used for hermetic builds. Note that Lake's normal dependency resolution is available in the shell — Lake may fetch dependencies not covered by `leanDeps` from the network, as is standard for Nix development shells.
+In `nix develop`, `lean4` and `buildLakePackage` provide the same toolchain used for hermetic builds. Note that Lake's normal dependency resolution is available in the shell — Lake may fetch dependencies not covered by `leanDeps` from the network, as is standard for Nix development shells.
 
 ## The `leanPackages` scope {#lean4-leanPackages}
 
-`leanPackages` is a `lib.makeScope` with its own `lean4`. Overriding it propagates to all packages and to `buildLakePackage`:
+`leanPackages` is a `lib.makeScope` with its own copy of `lean4`. Overriding it propagates to all packages and to `buildLakePackage`:
 
 ```nix
 leanPackages.overrideScope (
@@ -40,10 +40,6 @@ leanPackages.overrideScope (
 )
 ```
 
-The `lean4` supplied by `leanPackages` is binary-patched to ensure that the Lean language server discovers the wrapped `lake` rather than an unwrapped one. This is necessary because Lake's `serve` subcommand has a vexing invocation pattern: it derives `LAKE` from `IO.appPath` and unconditionally sets it in the spawned environment, bypassing any wrapper. The binary patch rewrites store path references so that this discovery mechanism finds the correct binary, enabling LSP integration — including the InfoView, which requires Lean-specific protocol extensions — without improper mutation of the user's project directory.
-
-Note that `leanPackages.lean4` supplants Lake's built-in cache invalidation for dependencies in `/nix/store/`, deferring entirely to Nix's bespoke dependency model. Lake's trace validation — which checks compiler "hash," platform, and package identity — is gracefully subsumed by guarantees Nix already provides. Cache coherence responsibilities are delegated to the orchestrator of streamlined Nix integration.
-
 For Emacs, `emacsPackages.nael` and `emacsPackages.nael-lsp` (eglot-based and lsp-mode-based respectively, available via MELPA) provide Lean 4 support including proof state display via eldoc. For VSCode (unfree) / VSCodium, `vscode-extensions.leanprover.lean4` is available. Editor packages discover the toolchain from `PATH`.
 
 ## Relationship to earlier Lean 4 Nix support {#lean4-history}
diff --git a/pkgs/development/lean-modules/Cli/default.nix b/pkgs/development/lean-modules/Cli/default.nix
index c7e5e556ede6..addf0696a96c 100644
--- a/pkgs/development/lean-modules/Cli/default.nix
+++ b/pkgs/development/lean-modules/Cli/default.nix
@@ -7,13 +7,13 @@
 buildLakePackage (finalAttrs: {
   pname = "lean4-cli";
   # nixpkgs-update: no auto update
-  version = "4.35.0";
+  version = "4.36.0";
 
   src = fetchFromGitHub {
     owner = "leanprover";
     repo = "lean4-cli";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-DAhtgb9B3ZZsOb82QXhD7Z3dMvjsQCfTALCcZDfZQUw=";
+    hash = "sha256-xXLnVWP8/6iGa1E4Zen/VI//yTAvzA5cqWgmPuvqe+Y=";
   };
 
   leanPackageName = "Cli";
diff --git a/pkgs/development/lean-modules/LeanSearchClient/default.nix b/pkgs/development/lean-modules/LeanSearchClient/default.nix
index 91b78b626b3e..fe94663df190 100644
--- a/pkgs/development/lean-modules/LeanSearchClient/default.nix
+++ b/pkgs/development/lean-modules/LeanSearchClient/default.nix
@@ -7,13 +7,13 @@
 buildLakePackage {
   pname = "lean4-LeanSearchClient";
   # nixpkgs-update: no auto update
-  version = "4.35.0-unstable-2026-10-12";
+  version = "4.36.0-unstable-2026-11-16";
 
   src = fetchFromGitHub {
     owner = "leanprover-community";
     repo = "LeanSearchClient";
-    rev = "d6b4c7be5be75ec4917c873ac50c756dc1436372";
-    hash = "sha256-Yp3i1ygUXANiA1sRJc54QdjXeospB4IbGEeioY5x7ec=";
+    rev = "4fb58e749ef3fc0395fe274f6cab70c2ea85f1c9";
+    hash = "sha256-ubo1aO48YAkqnj5unV/ioxtQzUoAQsCkRwCrpnfWxNw=";
   };
 
   leanPackageName = "LeanSearchClient";
diff --git a/pkgs/development/lean-modules/Qq/default.nix b/pkgs/development/lean-modules/Qq/default.nix
index 69529526c7c7..81392468a687 100644
--- a/pkgs/development/lean-modules/Qq/default.nix
+++ b/pkgs/development/lean-modules/Qq/default.nix
@@ -7,13 +7,13 @@
 buildLakePackage {
   pname = "lean4-Qq";
   # nixpkgs-update: no auto update
-  version = "4.35.0-unstable-2026-10-12";
+  version = "4.36.0-unstable-2026-11-16";
 
   src = fetchFromGitHub {
     owner = "leanprover-community";
     repo = "quote4";
-    rev = "dce0ad79c486cb1fb504af04f953c3466b0c6db8";
-    hash = "sha256-mcSBP2pqVRdoPc2fVN45xxw7e13L5tuRf+v0j01Co8I=";
+    rev = "ff055a2fcc835935e0ae607339b455a5f5896b4b";
+    hash = "sha256-MiTFGuLXQ9boUPtOCrFR/xpT77RlgC1uIeYXweFrCc0=";
   };
 
   leanPackageName = "Qq";
diff --git a/pkgs/development/lean-modules/aesop/default.nix b/pkgs/development/lean-modules/aesop/default.nix
index 8fad4006b433..0dba3cb272d9 100644
--- a/pkgs/development/lean-modules/aesop/default.nix
+++ b/pkgs/development/lean-modules/aesop/default.nix
@@ -8,13 +8,13 @@
 buildLakePackage {
   pname = "lean4-aesop";
   # nixpkgs-update: no auto update
-  version = "4.35.0-unstable-2026-10-12";
+  version = "4.36.0-unstable-2026-11-16";
 
   src = fetchFromGitHub {
     owner = "leanprover-community";
     repo = "aesop";
-    rev = "4a174c490d8707121c4a9290800489f105d85e07";
-    hash = "sha256-ZKoq/n59JAt7TJgb4yVFsiMdIvqTlGuuz/TnU95NMdA=";
+    rev = "66ff77cf0c4c898799e4b94d14db55f7a02d0c5a";
+    hash = "sha256-OU4rVvG7AzmhKco8hICBeOiec8I0VNHZnViIORNw/64=";
   };
 
   leanPackageName = "aesop";
diff --git a/pkgs/development/lean-modules/batteries/default.nix b/pkgs/development/lean-modules/batteries/default.nix
index eb961f4e72f9..cd8481001efc 100644
--- a/pkgs/development/lean-modules/batteries/default.nix
+++ b/pkgs/development/lean-modules/batteries/default.nix
@@ -7,13 +7,13 @@
 buildLakePackage {
   pname = "lean4-batteries";
   # nixpkgs-update: no auto update
-  version = "4.35.0-unstable-2026-10-12";
+  version = "4.36.0-unstable-2026-11-16";
 
   src = fetchFromGitHub {
     owner = "leanprover-community";
     repo = "batteries";
-    rev = "66e469188fe07963e5cf666c7d4433f45b8131c5";
-    hash = "sha256-NwqmoIl8Ph79liBor3ZaIgJYtA4tXZI0KWMLsd433UE=";
+    rev = "b4b25a3886a16daacaf6615c2eea7170a6e8f458";
+    hash = "sha256-Czw3jHwhL81zQl4r6Dd3o6no2BzDKSHahzEr7TjMMYo=";
   };
 
   leanPackageName = "batteries";
diff --git a/pkgs/development/lean-modules/importGraph/default.nix b/pkgs/development/lean-modules/importGraph/default.nix
index 11a6d99c7fc3..9148340a5c9e 100644
--- a/pkgs/development/lean-modules/importGraph/default.nix
+++ b/pkgs/development/lean-modules/importGraph/default.nix
@@ -8,13 +8,13 @@
 buildLakePackage {
   pname = "lean4-importGraph";
   # nixpkgs-update: no auto update
-  version = "4.35.0-unstable-2026-10-12";
+  version = "4.36.0-unstable-2026-11-16";
 
   src = fetchFromGitHub {
     owner = "leanprover-community";
     repo = "import-graph";
-    rev = "a41f0e9a4dea23188ea9cc1c41ac9f8bbafe0b93";
-    hash = "sha256-YjbZ++zp7slpt6PpiXFMfWUzTs/j+1CuynH6xa9OGFE=";
+    rev = "8370c640afcd1cc3fb1cb9bf1560cc66eafee5e0";
+    hash = "sha256-4Wb7qnIbs1OJ1yI5km3kNKFXfVfWPwDP+H/UmaOFzto=";
   };
 
   leanPackageName = "importGraph";
diff --git a/pkgs/development/lean-modules/lean4/default.nix b/pkgs/development/lean-modules/lean4/default.nix
deleted file mode 100644
index 5510f0b00cbe..000000000000
--- a/pkgs/development/lean-modules/lean4/default.nix
+++ /dev/null
@@ -1,160 +0,0 @@
-# Lean 4 toolchain for the leanPackages set (independent of pkgs.lean4).
-{
-  lib,
-  stdenv,
-  symlinkJoin,
-  cmake,
-  cctools,
-  fetchFromGitHub,
-  fetchpatch,
-  git,
-  gmp,
-  cadical,
-  cadical' ? cadical.override { version = "2.1.3"; },
-  leangz,
-  openssl,
-  pkg-config,
-  libuv,
-  perl,
-  runCommand,
-  writeText,
-  testers,
-}:
-
-let
-  lean4 = stdenv.mkDerivation (finalAttrs: {
-    pname = "lean4";
-    version = "4.35.0";
-
-    mimalloc-src = fetchFromGitHub {
-      owner = "microsoft";
-      repo = "mimalloc";
-      tag = "v3.4.5";
-      hash = "sha256-vNVZw2YsDkf0GcdFTNb/fXMQLQYvoc8P425LupPShpo=";
-    };
-
-    src = fetchFromGitHub {
-      owner = "leanprover";
-      repo = "lean4";
-      tag = "v${finalAttrs.version}";
-      hash = "sha256-WjyIRo2BvfnNq13r+YSnTc6VaYupKJIsgfQhFBMa0aU=";
-    };
-
-    # Vendor mimalloc. Upstream has since partially adopted FetchContent:
-    # https://github.com/leanprover/lean4/commit/a145b9c11a0fe38fd4c921024a7376c99cc34bd2
-    #
-    # Dynamically adjust the source tree to maintain a healthy boundary
-    # with Nix and avoid overstepping on its jurisdiction over cache coherence.
-    postPatch =
-      let
-        pattern = "\${LEAN_BINARY_DIR}/../mimalloc/src/mimalloc";
-      in
-      ''
-        for file in stage0/src/CMakeLists.txt stage0/src/runtime/CMakeLists.txt src/CMakeLists.txt src/runtime/CMakeLists.txt; do
-          substituteInPlace "$file" \
-            --replace-fail '${pattern}' '${finalAttrs.mimalloc-src}'
-        done
-
-        substituteInPlace src/lake/Lake/Load/Lean/Elab.lean \
-          --replace-fail \
-            'let upToDate := (← olean.pathExists) ∧' \
-            'let upToDate := cfg.pkgDir.toString.startsWith "/nix/store/" ∨ (← olean.pathExists) ∧'
-      '';
-
-    preConfigure = ''
-      patchShebangs stage0/src/bin/ src/bin/
-    '';
-
-    nativeBuildInputs = [
-      cmake
-      leangz
-      pkg-config
-      git
-    ]
-    ++ lib.optionals stdenv.hostPlatform.isDarwin [ cctools.libtool ];
-
-    buildInputs = [
-      gmp
-      libuv
-      cadical'
-      openssl
-    ];
-
-    nativeCheckInputs = [
-      git
-      perl
-    ];
-
-    cmakeFlags = [
-      "-DUSE_GITHASH=OFF"
-      "-DINSTALL_LICENSE=OFF"
-      "-DINSTALL_CADICAL=OFF"
-      "-DINSTALL_LEANTAR=OFF"
-      "-DUSE_MIMALLOC=ON"
-      "-DFETCHCONTENT_SOURCE_DIR_MIMALLOC=${finalAttrs.mimalloc-src}"
-    ];
-
-    passthru.tests = {
-      version = testers.testVersion {
-        package = finalAttrs.finalPackage;
-        version = "v${finalAttrs.version}";
-      };
-    };
-
-    meta = {
-      description = "Automatic and interactive theorem prover";
-      homepage = "https://leanprover.github.io/";
-      changelog = "https://github.com/leanprover/lean4/blob/${finalAttrs.src.tag}/RELEASES.md";
-      license = lib.licenses.asl20;
-      platforms = lib.platforms.all;
-      maintainers = with lib.maintainers; [ nadja-y ];
-      mainProgram = "lean";
-    };
-  });
-
-  oldStorePath = builtins.substring 0 43 (toString lean4);
-
-  # Binary-patched for correct runtime discovery in wrapped environments.
-  wrapped = symlinkJoin {
-    inherit (lean4) name pname;
-    paths = [
-      lean4
-      cadical'
-      leangz
-    ];
-    nativeBuildInputs = [ perl ];
-    postBuild = ''
-      newStorePath=$(echo "$out" | head -c 43)
-
-      for bin in ${lean4}/bin/*; do
-        test -f "$bin" || continue
-        install -m755 "$bin" "$out/bin/"
-        perl -pi -e "s|\Q${oldStorePath}\E|$newStorePath|g" "$out/bin/$(basename "$bin")"
-      done
-    '';
-
-    inherit (lean4) version src meta;
-    passthru = {
-      inherit (lean4) version src;
-      tests =
-        let
-          src = writeText "smoke.lean" ''
-            import Std
-            example : 1 + 1 = 2 := by decide
-            example : ∀ (x y : BitVec 8), x &&& y = y &&& x := by bv_decide
-          '';
-        in
-        {
-          version = testers.testVersion {
-            package = wrapped;
-            version = "v${lean4.version}";
-          };
-          smoke = runCommand "lean4-test-smoke" { } ''
-            ${wrapped}/bin/lean ${src}
-            touch $out
-          '';
-        };
-    };
-  };
-in
-wrapped
diff --git a/pkgs/development/lean-modules/mathlib/default.nix b/pkgs/development/lean-modules/mathlib/default.nix
index d7f3072df8ad..ed72619d4ead 100644
--- a/pkgs/development/lean-modules/mathlib/default.nix
+++ b/pkgs/development/lean-modules/mathlib/default.nix
@@ -21,13 +21,13 @@ let
   mathlib__archive = buildLakePackage (finalAttrs: {
     pname = "lean4-mathlib";
     # nixpkgs-update: no auto update
-    version = "4.35.0";
+    version = "4.36.0";
 
     src = fetchFromGitHub {
       owner = "leanprover-community";
       repo = "mathlib4";
       tag = "v${finalAttrs.version}";
-      hash = "sha256-XEUgaImb2x71pRXOEAWHITT1MieA79uaIezyPAm3LOA=";
+      hash = "sha256-t46meINvDzXsgZehrFNrjvxXuM+G/YC9/gVe5IMPjik=";
     };
 
     leanPackageName = "mathlib";
diff --git a/pkgs/development/lean-modules/plausible/default.nix b/pkgs/development/lean-modules/plausible/default.nix
index 2f476a587235..e3932cdd506c 100644
--- a/pkgs/development/lean-modules/plausible/default.nix
+++ b/pkgs/development/lean-modules/plausible/default.nix
@@ -7,13 +7,13 @@
 buildLakePackage {
   pname = "lean4-plausible";
   # nixpkgs-update: no auto update
-  version = "4.35.0-unstable-2026-10-12";
+  version = "4.36.0-unstable-2026-11-16";
 
   src = fetchFromGitHub {
     owner = "leanprover-community";
     repo = "plausible";
-    rev = "dfa4f38190d07c37e315953e08b90fe2d95b3c24";
-    hash = "sha256-xm+PPwM8a58hV/Wo3mzG6Lcb4P+OXJy9SBteTavorqg=";
+    rev = "054b228ce0ac61d767c6e71ba73a24728f191b72";
+    hash = "sha256-YMDN+GQ8Smv3NuEt73ihj/k/M9jxuZf5A9RoMZMa8yI=";
   };
 
   leanPackageName = "plausible";
diff --git a/pkgs/development/lean-modules/proofwidgets/default.nix b/pkgs/development/lean-modules/proofwidgets/default.nix
index 8bee7cc3b20c..b19d2cc09748 100644
--- a/pkgs/development/lean-modules/proofwidgets/default.nix
+++ b/pkgs/development/lean-modules/proofwidgets/default.nix
@@ -10,13 +10,13 @@
 buildLakePackage (finalAttrs: {
   pname = "lean4-proofwidgets";
   # nixpkgs-update: no auto update
-  version = "0.0.116-unstable-2026-10-12";
+  version = "0.0.120-unstable-2026-11-16";
 
   src = fetchFromGitHub {
     owner = "leanprover-community";
     repo = "ProofWidgets4";
-    rev = "df72b022e558978a1c50264cfc4d7fec86fa8e04";
-    hash = "sha256-gh6xMZ/JmTmg4ARfWRaEY7QbJ//a7YZ1AN0D/AT3dUM=";
+    rev = "2f0f3520daeac2d9310ff25b7a877a0e5cdaa203";
+    hash = "sha256-+BPCDJTZwPz+8p6mKy0c+W2QUErgGQF2RmQxcimxFCs=";
   };
 
   leanPackageName = "proofwidgets";
diff --git a/pkgs/top-level/lean-packages.nix b/pkgs/top-level/lean-packages.nix
index e52697bf149b..4b40393db9d2 100644
--- a/pkgs/top-level/lean-packages.nix
+++ b/pkgs/top-level/lean-packages.nix
@@ -1,15 +1,15 @@
-# Lean 4 package set with its own toolchain (independent of pkgs.lean4).
+# Lean 4 package set
 #
 # Override the toolchain for the entire set:
 #   leanPackages.overrideScope (self: super: { lean4 = lean4-custom; })
 {
   lib,
   newScope,
+  lean4,
 }:
 
 lib.makeScope newScope (self: {
-  lean4 = self.callPackage ../development/lean-modules/lean4 { };
-
+  inherit lean4;
   buildLakePackage = self.callPackage ../build-support/lake { };
 
   batteries = self.callPackage ../development/lean-modules/batteries { };
