From: "9bingyin" <realbingyin@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/16] bun: build WebKit separately
Date: Sat, 22 Aug 2026 12:53:48 +0000
Message-ID: <555390.patch.5f88ab63b45f@nixpkgs.nixlore.dev>
In-Reply-To: <555390@nixpkgs.nixlore.dev>
References: <555390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555390/commits/5f88ab63b45f3ba52b7273e4fb33ca85025152d2
X-GitHub-Login: 9bingyin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260822125348.f7M9tyW6zcL_3K7-V6sFX-sZUNeitmIV80MSipBNw70@z>

Build Bun's pinned WebKit fork in a private derivation and pass it to Bun
through BUN_WEBKIT_DIR. Reject WebKit store references in the Bun output.

Assisted-by: pi (GPT-5.6 Sol)
---
 .../build-webkit-from-source.patch            |  29 ----
 pkgs/by-name/bu/bun-unwrapped/package.nix     |  61 ++------
 pkgs/by-name/bu/bun-unwrapped/sources.json    |   1 +
 .../support-nix-build-environment.patch       |   8 +-
 pkgs/by-name/bu/bun-unwrapped/update.py       |  19 ++-
 .../bu/bun-unwrapped/use-nix-webkit.patch     |  38 +++++
 pkgs/by-name/bu/bun-unwrapped/webkit.nix      |  12 --
 .../bu/bun-unwrapped/webkit/package.nix       | 148 ++++++++++++++++++
 8 files changed, 226 insertions(+), 90 deletions(-)
 delete mode 100644 pkgs/by-name/bu/bun-unwrapped/build-webkit-from-source.patch
 create mode 100644 pkgs/by-name/bu/bun-unwrapped/use-nix-webkit.patch
 delete mode 100644 pkgs/by-name/bu/bun-unwrapped/webkit.nix
 create mode 100644 pkgs/by-name/bu/bun-unwrapped/webkit/package.nix

diff --git a/pkgs/by-name/bu/bun-unwrapped/build-webkit-from-source.patch b/pkgs/by-name/bu/bun-unwrapped/build-webkit-from-source.patch
deleted file mode 100644
index 70a7e0c0c509..000000000000
--- a/pkgs/by-name/bu/bun-unwrapped/build-webkit-from-source.patch
+++ /dev/null
@@ -1,29 +0,0 @@
-diff --git a/scripts/build/deps/webkit.ts b/scripts/build/deps/webkit.ts
-index 7e8ddecc..0aec2a7b 100644
---- a/scripts/build/deps/webkit.ts
-+++ b/scripts/build/deps/webkit.ts
-@@ -286,6 +286,16 @@ export const webkit: Dependency = {
-       cxxOptFlagStr += ` -nostdlibinc -isystem ${join(inc, "c++", "v1")} -isystem ${inc}`;
-     }
-     const args: Record<string, string> = {
-+      ...(cfg.darwin
-+        ? {
-+            CMAKE_OSX_SYSROOT: "",
-+            // JSCOnly has no Swift targets, but WebKit probes swiftc before
-+            // feature selection. The path only needs to exist.
-+            CMAKE_Swift_COMPILER: cfg.cc,
-+            GPERF_EXECUTABLE: process.env.BUN_NIX_GPERF!,
-+            Mig_EXECUTABLE: process.env.BUN_NIX_MIG!,
-+          }
-+        : {}),
-       CMAKE_C_FLAGS: optFlagStr,
-       CMAKE_CXX_FLAGS: cxxOptFlagStr,
-       ...(cfg.abi === "android"
-@@ -328,6 +338,7 @@ export const webkit: Dependency = {
-       ENABLE_STATIC_JSC: "ON",
-       USE_THIN_ARCHIVES: "OFF",
-       ENABLE_FTL_JIT: "ON",
-+      ENABLE_TOOLS: "OFF",
-       CMAKE_EXPORT_COMPILE_COMMANDS: "ON",
-       USE_BUN_JSC_ADDITIONS: "ON",
-       USE_BUN_EVENT_LOOP: "ON",
diff --git a/pkgs/by-name/bu/bun-unwrapped/package.nix b/pkgs/by-name/bu/bun-unwrapped/package.nix
index f62acb225812..9bbcb215d431 100644
--- a/pkgs/by-name/bu/bun-unwrapped/package.nix
+++ b/pkgs/by-name/bu/bun-unwrapped/package.nix
@@ -2,10 +2,10 @@
   lib,
   stdenv,
   stdenvNoCC,
+  callPackage,
   runCommand,
   symlinkJoin,
   fetchFromGitHub,
-  fetchgit,
   fetchurl,
   autoPatchelfHook,
   installShellFiles,
@@ -13,33 +13,23 @@
   cacert,
   cmake,
   ninja,
-  pkg-config,
-  bison,
-  gawk,
-  gperf,
-  python3,
   go,
-  libtool,
-  automake,
-  autoconf,
-  ruby,
   perl,
   git,
   nasm,
-  which,
   rustc,
   cargo,
   rustPlatform,
   llvmPackages,
   openssl,
   icu,
-  libedit,
-  libxml2,
-  readline,
   sqlite,
   cctools,
   darwin,
   rcodesign,
+  bun-webkit ? callPackage ./webkit/package.nix {
+    inherit llvmPackages;
+  },
 }:
 
 let
@@ -55,11 +45,6 @@ let
   isDarwin = stdenv.hostPlatform.isDarwin;
   isMusl = stdenv.hostPlatform.isMusl;
   platformKey = stdenv.hostPlatform.system + lib.optionalString isMusl "-musl";
-  webkitSource = import ./webkit.nix {
-    inherit fetchgit;
-    inherit (sources) webkit;
-  };
-
   # Bun's toolchain override searches one bin directory. Keep Nix's Clang
   # wrapper while supplying the remaining LLVM tools from their separate outputs.
   llvmToolchain = symlinkJoin {
@@ -215,30 +200,21 @@ stdenv.mkDerivation {
     # Keep dependency installation offline and adapt ABI and toolchain settings.
     ./support-nix-build-environment.patch
 
-    # Build only the WebKit libraries linked into Bun from the pinned source.
-    ./build-webkit-from-source.patch
+    # Link the WebKit libraries built by the separate derivation.
+    ./use-nix-webkit.patch
   ];
 
+  disallowedReferences = [ bun-webkit ];
+
   nativeBuildInputs = [
     bootstrap
     installShellFiles
     cmake
     ninja
-    pkg-config
-    bison
-    gawk
-    gperf
-    python3
     go
-    libtool
-    automake
-    autoconf
-    ruby
     perl
     git
-    unzip
     nasm
-    which
     llvmPackages.clang
     llvmPackages.llvm
     llvmPackages.lld
@@ -254,16 +230,12 @@ stdenv.mkDerivation {
   # nixpkgs removes SQLite headers from apple-sdk. Bun uses the header while
   # compiling, then loads macOS libsqlite3.dylib at runtime.
   buildInputs = [
-    libxml2
+    bun-webkit
   ]
   ++ lib.optionals isLinux [ icu ]
   ++ lib.optionals isDarwin [
     darwin.ICU
     (lib.getDev sqlite)
-    # The upstream jsc target assumes Darwin provides Readline headers and
-    # links libedit. The Nix Apple SDK removes both, so provide them here.
-    (lib.getDev readline)
-    (lib.getLib libedit)
   ];
 
   # Executables produced by `bun build --compile` link against ICU. Propagate
@@ -282,11 +254,11 @@ stdenv.mkDerivation {
 
   env = {
     GIT_SHA = revision;
-    # -gz=zlib: Nix LLVM 21 has no zstd debug compression support.
-    # -ffile-prefix-map: keep WebKit source paths out of the executable.
     NIX_CFLAGS_COMPILE = lib.concatStringsSep " " [
+      # Nix LLVM 21 has no zstd debug compression support.
       "-gz=zlib"
-      "-ffile-prefix-map=${webkitSource}/Source=vendor/WebKit/Source"
+      # Keep the build-only WebKit output out of the Bun runtime closure.
+      "-ffile-prefix-map=${bun-webkit}=build/release/deps/webkit"
     ];
     NIX_LDFLAGS = lib.concatStringsSep " " (
       lib.optionals isLinux [
@@ -301,10 +273,8 @@ stdenv.mkDerivation {
       # https://github.com/oven-sh/bun/issues/40107
       ++ lib.optionals isDarwin [ "-rename_segment __DATA_DIRTY __DATA" ]
     );
-    BUN_WEBKIT_PATH = webkitSource;
+    BUN_WEBKIT_DIR = bun-webkit;
     BUN_NIX_ABI = lib.optionalString isLinux (if isMusl then "musl" else "gnu");
-    BUN_NIX_GPERF = lib.optionalString isDarwin (lib.getExe gperf);
-    BUN_NIX_MIG = lib.optionalString isDarwin (lib.getExe' darwin.bootstrap_cmds "mig");
 
     # Upstream uses nightly-only Rust compiler options.
     RUSTC_BOOTSTRAP = 1;
@@ -417,7 +387,10 @@ stdenv.mkDerivation {
     runHook postInstallCheck
   '';
 
-  passthru.updateScript = ./update.py;
+  passthru = {
+    updateScript = ./update.py;
+    webkit = bun-webkit;
+  };
 
   meta = {
     homepage = "https://bun.sh";
diff --git a/pkgs/by-name/bu/bun-unwrapped/sources.json b/pkgs/by-name/bu/bun-unwrapped/sources.json
index 997d5439ec7f..d92b8c3eae85 100644
--- a/pkgs/by-name/bu/bun-unwrapped/sources.json
+++ b/pkgs/by-name/bu/bun-unwrapped/sources.json
@@ -139,6 +139,7 @@
   ],
   "webkit": {
     "rev": "2e2aa2290fac856d6f451ceacb58f7f5b44dd057",
+    "version": "0-unstable-2026-09-04",
     "hash": "sha256-6H33n41YBi0w2sPJbO6zYjxW3VtIyRMR/3zjyGlFDOA=",
     "sparseCheckout": [
       "Configurations",
diff --git a/pkgs/by-name/bu/bun-unwrapped/support-nix-build-environment.patch b/pkgs/by-name/bu/bun-unwrapped/support-nix-build-environment.patch
index 8c2147aa86cb..3b56e1ed464e 100644
--- a/pkgs/by-name/bu/bun-unwrapped/support-nix-build-environment.patch
+++ b/pkgs/by-name/bu/bun-unwrapped/support-nix-build-environment.patch
@@ -1,5 +1,5 @@
 diff --git a/scripts/build/codegen.ts b/scripts/build/codegen.ts
-index 36566f1e..4051819d 100644
+index 36566f1..4051819 100644
 --- a/scripts/build/codegen.ts
 +++ b/scripts/build/codegen.ts
 @@ -160,7 +160,7 @@ export function registerCodegenRules(n: Ninja, cfg: Config): void {
@@ -12,7 +12,7 @@ index 36566f1e..4051819d 100644
      restat: true,
      // bun install can be memory-hungry and grabs a lockfile; serialize.
 diff --git a/scripts/build/config.ts b/scripts/build/config.ts
-index 671839b7..01ba2c76 100644
+index 671839b..01ba2c7 100644
 --- a/scripts/build/config.ts
 +++ b/scripts/build/config.ts
 @@ -523,6 +523,8 @@ export function detectHost(): Host {
@@ -25,7 +25,7 @@ index 671839b7..01ba2c76 100644
  }
 
 diff --git a/scripts/build/flags.ts b/scripts/build/flags.ts
-index 0b377562..e5b93471 100644
+index 0b37756..e5b9347 100644
 --- a/scripts/build/flags.ts
 +++ b/scripts/build/flags.ts
 @@ -1086,14 +1086,6 @@ export const linkerFlags: Flag[] = [
@@ -44,7 +44,7 @@ index 0b377562..e5b93471 100644
      // Cross-link from a non-darwin host: same pattern as Android/FreeBSD —
      // target triple + explicit linker. -isysroot is added by the deployment-
 diff --git a/scripts/build/rust.ts b/scripts/build/rust.ts
-index 5e4fa5c5..ee324357 100644
+index 5e4fa5c..ee32435 100644
 --- a/scripts/build/rust.ts
 +++ b/scripts/build/rust.ts
 @@ -333,14 +333,9 @@ export function cargoBuildInvocation(cfg: Config): CargoInvocation {
diff --git a/pkgs/by-name/bu/bun-unwrapped/update.py b/pkgs/by-name/bu/bun-unwrapped/update.py
index a2853367f2c9..8398adff1ac2 100755
--- a/pkgs/by-name/bu/bun-unwrapped/update.py
+++ b/pkgs/by-name/bu/bun-unwrapped/update.py
@@ -14,6 +14,7 @@ import tempfile
 from collections.abc import Mapping
 from concurrent.futures import ThreadPoolExecutor
 from dataclasses import dataclass
+from datetime import date
 from pathlib import Path
 from typing import TypedDict, cast
 
@@ -55,6 +56,7 @@ class DownloadPin(TypedDict):
 
 class WebKitPin(TypedDict):
     rev: str
+    version: str
     hash: str
     sparseCheckout: list[str]
 
@@ -268,6 +270,20 @@ def pin_downloads(
     ]
 
 
+def unstable_version(commit_date: object) -> str:
+    if not isinstance(commit_date, str):
+        raise TypeError("nix-prefetch-git returned no WebKit commit date")
+
+    match = re.fullmatch(r"(\d{4}-\d{2}-\d{2})T.*", commit_date)
+    if match is None:
+        raise ValueError(f"Invalid WebKit commit date: {commit_date}")
+    try:
+        commit_day = date.fromisoformat(match.group(1))
+    except ValueError as error:
+        raise ValueError(f"Invalid WebKit commit date: {commit_date}") from error
+    return f"0-unstable-{commit_day.isoformat()}"
+
+
 def pin_webkit(source: Path, current: WebKitPin, *, force: bool) -> WebKitPin:
     webkit_path = source / "scripts/build/deps/webkit.ts"
     revision = capture(
@@ -275,7 +291,7 @@ def pin_webkit(source: Path, current: WebKitPin, *, force: bool) -> WebKitPin:
         webkit_path.read_text(),
         webkit_path,
     )
-    if revision == current["rev"] and not force:
+    if revision == current["rev"] and not force and "version" in current:
         return current
 
     payload = json_output(
@@ -300,6 +316,7 @@ def pin_webkit(source: Path, current: WebKitPin, *, force: bool) -> WebKitPin:
 
     return {
         "rev": revision,
+        "version": unstable_version(payload.get("date")),
         "hash": hash_value,
         "sparseCheckout": current["sparseCheckout"],
     }
diff --git a/pkgs/by-name/bu/bun-unwrapped/use-nix-webkit.patch b/pkgs/by-name/bu/bun-unwrapped/use-nix-webkit.patch
new file mode 100644
index 000000000000..a8d63f8233fc
--- /dev/null
+++ b/pkgs/by-name/bu/bun-unwrapped/use-nix-webkit.patch
@@ -0,0 +1,38 @@
+diff --git a/scripts/build/deps/webkit.ts b/scripts/build/deps/webkit.ts
+index 7e8ddec..f641590 100644
+--- a/scripts/build/deps/webkit.ts
++++ b/scripts/build/deps/webkit.ts
+@@ -190,6 +190,14 @@ export const webkit: Dependency = {
+   versionMacro: "WEBKIT",
+
+   source: cfg => {
++    if (process.env.BUN_WEBKIT_DIR) {
++      return {
++        kind: "prebuilt",
++        url: `file://${process.env.BUN_WEBKIT_DIR}`,
++        identity: "nix",
++        destDir: process.env.BUN_WEBKIT_DIR,
++      };
++    }
+     if (cfg.webkit === "prebuilt") {
+       const src: Source = {
+         kind: "prebuilt",
+@@ -222,6 +230,9 @@ export const webkit: Dependency = {
+   },
+
+   build: cfg => {
++    if (process.env.BUN_WEBKIT_DIR) {
++      return { kind: "none" };
++    }
+     if (cfg.webkit === "prebuilt") {
+       return { kind: "none" };
+     }
+@@ -414,7 +425,7 @@ export const webkit: Dependency = {
+     // Local: paths relative to BUILD dir (headers generated during build).
+     // includes uses ABSOLUTE paths via depBuildDir() — source.ts's
+     // resolve-against-srcDir would point at vendor/WebKit/ (wrong).
+-    const buildDir = depBuildDir(cfg, "WebKit");
++    const buildDir = process.env.BUN_WEBKIT_DIR ?? depBuildDir(cfg, "WebKit");
+
+     // Lib paths: emitNestedCmake resolves these relative to the build dir's
+     // libSubdir — we set none, so it's buildDir root. But WebKit's libs are
diff --git a/pkgs/by-name/bu/bun-unwrapped/webkit.nix b/pkgs/by-name/bu/bun-unwrapped/webkit.nix
deleted file mode 100644
index 5d6ccb2243e9..000000000000
--- a/pkgs/by-name/bu/bun-unwrapped/webkit.nix
+++ /dev/null
@@ -1,12 +0,0 @@
-{
-  fetchgit,
-  webkit,
-}:
-
-# GitHub cannot generate archives for this repository. sources.json keeps the
-# sparse checkout paths used by both the package and its update script.
-fetchgit {
-  name = "bun-webkit-source";
-  url = "https://github.com/oven-sh/WebKit.git";
-  inherit (webkit) rev hash sparseCheckout;
-}
diff --git a/pkgs/by-name/bu/bun-unwrapped/webkit/package.nix b/pkgs/by-name/bu/bun-unwrapped/webkit/package.nix
new file mode 100644
index 000000000000..ef453fb3c8e3
--- /dev/null
+++ b/pkgs/by-name/bu/bun-unwrapped/webkit/package.nix
@@ -0,0 +1,148 @@
+{
+  lib,
+  llvmPackages,
+  fetchgit,
+  cmake,
+  ninja,
+  pkg-config,
+  bison,
+  gawk,
+  gperf,
+  python3,
+  ruby,
+  perl,
+  icu,
+  libxml2,
+  zlib,
+  darwin,
+  cctools,
+  sqlite,
+  readline,
+  libedit,
+  bun-unwrapped,
+}:
+
+let
+  sources = lib.importJSON ../sources.json;
+  inherit (llvmPackages.stdenv.hostPlatform)
+    isAarch64
+    isDarwin
+    isLinux
+    isx86_64
+    ;
+in
+llvmPackages.stdenv.mkDerivation (finalAttrs: {
+  pname = "bun-webkit";
+  inherit (sources.webkit) version;
+
+  src = fetchgit {
+    name = "bun-webkit-source";
+    url = "https://github.com/oven-sh/WebKit.git";
+    inherit (sources.webkit) rev hash sparseCheckout;
+  };
+
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  nativeBuildInputs = [
+    cmake
+    ninja
+    pkg-config
+    bison
+    gawk
+    gperf
+    python3
+    ruby
+    perl
+  ]
+  ++ lib.optionals isDarwin [
+    cctools
+    darwin.bootstrap_cmds
+  ];
+
+  buildInputs = [
+    libxml2
+    zlib
+  ]
+  ++ lib.optional isLinux icu
+  ++ lib.optionals isDarwin [
+    darwin.ICU
+    sqlite
+    readline
+    libedit
+  ];
+
+  cmakeBuildType = "RelWithDebInfo";
+  cmakeFlags = [
+    (lib.cmakeFeature "PORT" "JSCOnly")
+    (lib.cmakeBool "ENABLE_STATIC_JSC" true)
+    (lib.cmakeBool "USE_THIN_ARCHIVES" false)
+    (lib.cmakeBool "ENABLE_FTL_JIT" true)
+    (lib.cmakeBool "ENABLE_TOOLS" false)
+    (lib.cmakeBool "ENABLE_API_TESTS" false)
+    (lib.cmakeBool "USE_BUN_JSC_ADDITIONS" true)
+    (lib.cmakeBool "USE_BUN_EVENT_LOOP" true)
+    (lib.cmakeBool "USE_MIMALLOC" true)
+    (lib.cmakeBool "USE_EXTERNAL_MIMALLOC" true)
+    (lib.cmakeBool "ENABLE_BUN_SKIP_FAILING_ASSERTIONS" true)
+    (lib.cmakeBool "ALLOW_LINE_AND_COLUMN_NUMBER_IN_BUILTINS" true)
+    (lib.cmakeBool "ENABLE_REMOTE_INSPECTOR" true)
+    (lib.cmakeBool "ENABLE_MEDIA_SOURCE" false)
+    (lib.cmakeBool "ENABLE_MEDIA_STREAM" false)
+    (lib.cmakeBool "ENABLE_WEB_RTC" false)
+    (lib.cmakeBool "CMAKE_POSITION_INDEPENDENT_CODE" false)
+  ]
+  ++ lib.optionals isDarwin [
+    (lib.cmakeFeature "CMAKE_OSX_SYSROOT" "")
+    (lib.cmakeFeature "CMAKE_Swift_COMPILER" "${llvmPackages.stdenv.cc}/bin/clang")
+    (lib.cmakeFeature "GPERF_EXECUTABLE" (lib.getExe gperf))
+    (lib.cmakeFeature "Mig_EXECUTABLE" (lib.getExe' darwin.bootstrap_cmds "mig"))
+  ];
+
+  env.NIX_CFLAGS_COMPILE = lib.concatStringsSep " " (
+    [
+      "-gz=zlib"
+      "-ffile-prefix-map=${finalAttrs.src}/Source=vendor/WebKit/Source"
+      "-fno-pic"
+      "-fno-pie"
+      "-no-pie"
+    ]
+    ++ lib.optional isx86_64 "-march=nehalem"
+    ++ lib.optional (isAarch64 && isDarwin) "-mcpu=apple-m1"
+    ++ lib.optionals (isAarch64 && isLinux) [
+      "-march=armv8-a+crc"
+      "-mtune=ampere1"
+    ]
+  );
+
+  ninjaFlags = [ "jsc" ];
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p "$out/lib"
+    cp lib/lib*.a "$out/lib/"
+    install -Dm644 cmakeconfig.h "$out/cmakeconfig.h"
+
+    for directory in \
+      JavaScriptCore/Headers \
+      JavaScriptCore/PrivateHeaders \
+      WTF/Headers \
+      bmalloc/Headers; do
+      mkdir -p "$out/$directory"
+      cp -rL "$directory"/. "$out/$directory/"
+    done
+
+    # Make Bun's prebuilt dependency rule accept this already-built tree.
+    printf 'nix\n' > "$out/.identity"
+
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "Build of WebKit with extra patches used by Bun";
+    homepage = "https://github.com/oven-sh/WebKit";
+    license = lib.licenses.lgpl21Only;
+    inherit (bun-unwrapped.meta) maintainers platforms;
+  };
+})
