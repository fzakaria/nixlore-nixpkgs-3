From: "9bingyin" <realbingyin@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/16] bun: support Linux cross-compilation
Date: Sat, 22 Aug 2026 12:53:49 +0000
Message-ID: <555390.patch.9845942860c0@nixpkgs.nixlore.dev>
In-Reply-To: <555390@nixpkgs.nixlore.dev>
References: <555390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555390/commits/9845942860c04cf6572bc9a78ec3eca789c9f3b8
X-GitHub-Login: 9bingyin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260822125349.KxBm2qU8pH5WvkA4nFS_EHhGMZcmGkPO2eCJ9XGaaWQ@z>

Select the bootstrap, node modules, and host compilers for buildPlatform.
Pass Bun the target Linux OS, CPU, and ABI while Nix's compiler wrappers
provide the sysroot.

Update the script to select musl bootstrap assets and note the settings
that follow Bun's build files.

Assisted-by: pi (GPT-5.6 Sol)
---
 pkgs/by-name/bu/bun-unwrapped/package.nix     | 110 +++++++++++-------
 .../support-nix-build-environment.patch       |  45 ++++++-
 pkgs/by-name/bu/bun-unwrapped/update.py       |  48 ++++----
 .../bu/bun-unwrapped/webkit/package.nix       |   6 +
 4 files changed, 143 insertions(+), 66 deletions(-)

diff --git a/pkgs/by-name/bu/bun-unwrapped/package.nix b/pkgs/by-name/bu/bun-unwrapped/package.nix
index 9bbcb215d431..534c06b965af 100644
--- a/pkgs/by-name/bu/bun-unwrapped/package.nix
+++ b/pkgs/by-name/bu/bun-unwrapped/package.nix
@@ -1,27 +1,24 @@
 {
   lib,
   stdenv,
-  stdenvNoCC,
+  buildPackages,
+  pkgsBuildBuild,
   callPackage,
   runCommand,
   symlinkJoin,
   fetchFromGitHub,
   fetchurl,
-  autoPatchelfHook,
   installShellFiles,
-  unzip,
-  cacert,
   cmake,
   ninja,
   go,
   perl,
-  git,
+  gitMinimal,
   nasm,
   rustc,
   cargo,
   rustPlatform,
   llvmPackages,
-  openssl,
   icu,
   sqlite,
   cctools,
@@ -41,12 +38,14 @@ let
     version
     ;
 
-  isLinux = stdenv.hostPlatform.isLinux;
-  isDarwin = stdenv.hostPlatform.isDarwin;
-  isMusl = stdenv.hostPlatform.isMusl;
-  platformKey = stdenv.hostPlatform.system + lib.optionalString isMusl "-musl";
-  # Bun's toolchain override searches one bin directory. Keep Nix's Clang
-  # wrapper while supplying the remaining LLVM tools from their separate outputs.
+  inherit (stdenv) buildPlatform hostPlatform;
+  inherit (hostPlatform) isDarwin isLinux isMusl;
+  isCross = buildPlatform != hostPlatform;
+  bootstrapPlatformKey = buildPlatform.system + lib.optionalString buildPlatform.isMusl "-musl";
+  hostClang = pkgsBuildBuild.llvmPackages.clang;
+
+  # Bun checks the LLVM major in scripts/build/tools.ts. Review llvmPackages when
+  # it changes. The override accepts one bin directory, so join the LLVM outputs.
   llvmToolchain = symlinkJoin {
     name = "bun-llvm-toolchain";
     paths = [
@@ -57,15 +56,16 @@ let
   };
 
   bootstrapAsset =
-    bootstrapAssets.${platformKey} or (throw "Unsupported Bun bootstrap platform: ${platformKey}");
+    bootstrapAssets.${bootstrapPlatformKey}
+      or (throw "Unsupported Bun bootstrap platform: ${bootstrapPlatformKey}");
 
-  # bun install selects native packages such as esbuild for the host platform.
-  # Linux installs keep both glibc and musl variants, so the hash only differs
-  # by system and CPU architecture.
+  # Node modules contain build-time tools such as esbuild, so select them for
+  # the platform that runs the build. Linux installs include both libc variants.
   nodeModulesHash =
-    nodeModulesHashes.${stdenv.hostPlatform.system}
-      or (throw "Unsupported Bun node_modules platform: ${stdenv.hostPlatform.system}");
+    nodeModulesHashes.${buildPlatform.system}
+      or (throw "Unsupported Bun node_modules platform: ${buildPlatform.system}");
 
+  # macOS libicucore lacks _ubrk_clone. Use Nix ICU until Bun stops needing it.
   fixDarwinBinary =
     binary:
     lib.optionalString isDarwin ''
@@ -93,7 +93,7 @@ let
   # Bun stores prefetched archives under the first 32 characters of SHA-256(url).
   cacheKey = download: builtins.substring 0 32 (builtins.hashString "sha256" download.url);
 
-  bootstrap = stdenvNoCC.mkDerivation {
+  bootstrap = buildPackages.stdenvNoCC.mkDerivation {
     pname = "bun-bootstrap";
     inherit version;
 
@@ -105,19 +105,14 @@ let
 
     strictDeps = true;
     nativeBuildInputs = [
-      unzip
+      buildPackages.unzip
     ]
-    ++ lib.optionals isLinux [ autoPatchelfHook ]
-    ++ lib.optionals isDarwin [
-      cctools
-      rcodesign
+    ++ lib.optional buildPlatform.isLinux buildPackages.patchelf
+    ++ lib.optionals buildPlatform.isDarwin [
+      buildPackages.cctools
+      buildPackages.rcodesign
     ];
-    buildInputs =
-      lib.optionals isLinux [
-        openssl
-        stdenv.cc.cc.lib
-      ]
-      ++ lib.optionals isDarwin [ darwin.ICU ];
+    buildInputs = lib.optional buildPlatform.isDarwin buildPackages.darwin.ICU;
 
     dontConfigure = true;
     dontBuild = true;
@@ -130,17 +125,36 @@ let
       runHook postInstall
     '';
 
-    postFixup = fixDarwinBinary "$out/bin/bun";
+    # The bootstrap runs on buildPlatform, so use buildPackages for its fixups.
+    postFixup =
+      lib.optionalString buildPlatform.isLinux ''
+        if patchelf --print-interpreter "$out/bin/bun" >/dev/null 2>&1; then
+          patchelf \
+            --set-interpreter '${buildPackages.stdenv.cc.bintools.dynamicLinker}' \
+            "$out/bin/bun"
+        fi
+      ''
+      + lib.optionalString buildPlatform.isDarwin ''
+        '${lib.getExe' buildPackages.cctools "${buildPackages.cctools.targetPrefix}install_name_tool"}' \
+          "$out/bin/bun" \
+          -change /usr/lib/libicucore.A.dylib \
+          '${lib.getLib buildPackages.darwin.ICU}/lib/libicucore.A.dylib'
+        '${lib.getExe buildPackages.rcodesign}' sign \
+          --code-signature-flags linker-signed \
+          "$out/bin/bun"
+      '';
   };
 
-  nodeModules = stdenvNoCC.mkDerivation {
+  # Keep these directories in sync with NODE_MODULE_DIRS in update.py and
+  # emitPackageInstall() calls in upstream codegen.ts.
+  nodeModules = buildPackages.stdenvNoCC.mkDerivation {
     pname = "bun-node-modules";
     inherit version src;
 
     strictDeps = true;
     nativeBuildInputs = [
       bootstrap
-      cacert
+      buildPackages.cacert
     ];
     dontConfigure = true;
     dontFixup = true;
@@ -184,6 +198,8 @@ let
     '') downloads}
   '';
 
+  # Bun overwrites .cargo/config.toml. Put the vendor config in CARGO_HOME
+  # instead of using cargoSetupHook.
   cargoDeps = rustPlatform.fetchCargoVendor {
     pname = "bun-cargo-deps";
     inherit version src;
@@ -197,14 +213,23 @@ stdenv.mkDerivation {
   __structuredAttrs = true;
 
   patches = [
-    # Keep dependency installation offline and adapt ABI and toolchain settings.
+    # Review after upstream changes dependency installs, Linux targets, Rust
+    # release flags, or host tool discovery.
     ./support-nix-build-environment.patch
 
-    # Link the WebKit libraries built by the separate derivation.
+    # Keep this bridge in sync with build() and provides() in webkit.ts.
     ./use-nix-webkit.patch
   ];
 
-  disallowedReferences = [ bun-webkit ];
+  disallowedReferences = [
+    bootstrap
+    bun-webkit
+  ];
+
+  depsBuildBuild = lib.optionals (isLinux && isCross) [
+    pkgsBuildBuild.stdenv.cc
+    hostClang
+  ];
 
   nativeBuildInputs = [
     bootstrap
@@ -213,7 +238,7 @@ stdenv.mkDerivation {
     ninja
     go
     perl
-    git
+    gitMinimal
     nasm
     llvmPackages.clang
     llvmPackages.llvm
@@ -274,7 +299,12 @@ stdenv.mkDerivation {
       ++ lib.optionals isDarwin [ "-rename_segment __DATA_DIRTY __DATA" ]
     );
     BUN_WEBKIT_DIR = bun-webkit;
-    BUN_NIX_ABI = lib.optionalString isLinux (if isMusl then "musl" else "gnu");
+    BUN_NIX_BUILD_ABI = lib.optionalString buildPlatform.isLinux (
+      if buildPlatform.isMusl then "musl" else "gnu"
+    );
+    BUN_NIX_CROSS = lib.optionalString (isLinux && isCross) "1";
+    BUN_NIX_HOST_CC = lib.optionalString isCross "${hostClang}/bin/clang";
+    BUN_NIX_HOST_CXX = lib.optionalString isCross "${hostClang}/bin/clang++";
 
     # Upstream uses nightly-only Rust compiler options.
     RUSTC_BOOTSTRAP = 1;
@@ -310,6 +340,8 @@ stdenv.mkDerivation {
     runHook preBuild
 
     buildArgs=(
+      --os=${hostPlatform.parsed.kernel.name}
+      --arch=${if hostPlatform.isAarch64 then "aarch64" else "x64"}
       --profile=release
       --canary=off
       --webkit=local
@@ -340,7 +372,7 @@ stdenv.mkDerivation {
 
   postFixup = fixDarwinBinary "$out/bin/bun";
 
-  doInstallCheck = true;
+  doInstallCheck = buildPlatform.canExecute hostPlatform;
   __darwinAllowLocalNetworking = true;
   installCheckPhase = ''
     runHook preInstallCheck
diff --git a/pkgs/by-name/bu/bun-unwrapped/support-nix-build-environment.patch b/pkgs/by-name/bu/bun-unwrapped/support-nix-build-environment.patch
index 3b56e1ed464e..7346b7dc8b5e 100644
--- a/pkgs/by-name/bu/bun-unwrapped/support-nix-build-environment.patch
+++ b/pkgs/by-name/bu/bun-unwrapped/support-nix-build-environment.patch
@@ -1,5 +1,5 @@
 diff --git a/scripts/build/codegen.ts b/scripts/build/codegen.ts
-index 36566f1..4051819 100644
+index 36566f1e..4051819d 100644
 --- a/scripts/build/codegen.ts
 +++ b/scripts/build/codegen.ts
 @@ -160,7 +160,7 @@ export function registerCodegenRules(n: Ninja, cfg: Config): void {
@@ -12,20 +12,38 @@ index 36566f1..4051819 100644
      restat: true,
      // bun install can be memory-hungry and grabs a lockfile; serialize.
 diff --git a/scripts/build/config.ts b/scripts/build/config.ts
-index 671839b..01ba2c7 100644
+index 671839b7..aa669b3d 100644
 --- a/scripts/build/config.ts
 +++ b/scripts/build/config.ts
 @@ -523,6 +523,8 @@ export function detectHost(): Host {
   * so it must be requested explicitly via --abi=android.
   */
  export function detectLinuxAbi(): Abi {
-+  const nixAbi = process.env.BUN_NIX_ABI;
++  const nixAbi = process.env.BUN_NIX_BUILD_ABI;
 +  if (nixAbi === "musl" || nixAbi === "gnu") return nixAbi;
    return existsSync("/etc/alpine-release") ? "musl" : "gnu";
  }
 
+@@ -1020,7 +1022,7 @@ export function resolveConfig(partial: PartialConfig, toolchain: Toolchain): Con
+       sysroot = detectLinuxMuslSysroot(arch);
+       if (sysroot !== undefined || isCross) {
+         crossTarget = `${llvmArch}-alpine-linux-musl`;
+-        if (sysroot === undefined) {
++        if (sysroot === undefined && process.env.BUN_NIX_CROSS !== "1") {
+           const p = arch === "aarch64" ? "/opt/linux-sysroot-musl-arm64" : "/opt/linux-sysroot-musl";
+           throw new BuildError(`--os=linux --arch=${arch} --abi=musl requires a musl sysroot when cross-compiling`, {
+             hint: `Set LINUX_MUSL_SYSROOT or provision ${p} (see install_linux_musl_sysroot() in scripts/bootstrap.sh).`,
+@@ -1036,7 +1038,7 @@ export function resolveConfig(partial: PartialConfig, toolchain: Toolchain): Con
+           : detectLinuxGlibcSysroot(arch);
+       if (sysroot !== undefined || isCross) {
+         crossTarget = `${llvmArch}-linux-gnu`;
+-        if (sysroot === undefined) {
++        if (sysroot === undefined && process.env.BUN_NIX_CROSS !== "1") {
+           const p = arch === "aarch64" ? "/opt/linux-sysroot-glibc-arm64" : "/opt/linux-sysroot-glibc";
+           throw new BuildError(`--os=linux --arch=${arch} --abi=gnu cross-compile requires a glibc sysroot`, {
+             hint: `Set LINUX_GLIBC_SYSROOT or provision ${p} (see install_linux_glibc_sysroot() in scripts/bootstrap.sh).`,
 diff --git a/scripts/build/flags.ts b/scripts/build/flags.ts
-index 0b37756..e5b9347 100644
+index 0b377562..e5b93471 100644
 --- a/scripts/build/flags.ts
 +++ b/scripts/build/flags.ts
 @@ -1086,14 +1086,6 @@ export const linkerFlags: Flag[] = [
@@ -44,7 +62,7 @@ index 0b37756..e5b9347 100644
      // Cross-link from a non-darwin host: same pattern as Android/FreeBSD —
      // target triple + explicit linker. -isysroot is added by the deployment-
 diff --git a/scripts/build/rust.ts b/scripts/build/rust.ts
-index 5e4fa5c..ee32435 100644
+index 5e4fa5c5..ee324357 100644
 --- a/scripts/build/rust.ts
 +++ b/scripts/build/rust.ts
 @@ -333,14 +333,9 @@ export function cargoBuildInvocation(cfg: Config): CargoInvocation {
@@ -72,3 +90,20 @@ index 5e4fa5c..ee32435 100644
    // Match the C/C++ side's `-fno-pic` / `-Wl,-no-pie` (flags.ts:929,1001) on
    // the targets where bun links as a position-dependent ET_EXEC. With the
    // default `pic`, every Rust `&'static [T]` / `&'static str` / vtable is a
+diff --git a/scripts/build/tools.ts b/scripts/build/tools.ts
+index 4aa4474b..a3a061cf 100644
+--- a/scripts/build/tools.ts
++++ b/scripts/build/tools.ts
+@@ -484,9 +484,9 @@ export function resolveLlvmToolchain(
+   // host, cc/cxx are clang-cl (which defaults to a *-windows-msvc triple,
+   // emits COFF, and can't drive an ELF link) — host tools must stay on plain
+   // clang/clang++.
+-  let hostCc: string | undefined;
+-  let hostCxx: string | undefined;
+-  if (msvcTarget && os !== "windows") {
++  let hostCc = process.env.BUN_NIX_HOST_CC || undefined;
++  let hostCxx = process.env.BUN_NIX_HOST_CXX || undefined;
++  if (hostCc === undefined && hostCxx === undefined && msvcTarget && os !== "windows") {
+     hostCc = findLlvmTool("clang", paths, os, { checkVersion: false, required: true })?.path;
+     hostCxx = findLlvmTool("clang++", paths, os, { checkVersion: false, required: true })?.path;
+   }
diff --git a/pkgs/by-name/bu/bun-unwrapped/update.py b/pkgs/by-name/bu/bun-unwrapped/update.py
index 8398adff1ac2..c6cf3db94019 100755
--- a/pkgs/by-name/bu/bun-unwrapped/update.py
+++ b/pkgs/by-name/bu/bun-unwrapped/update.py
@@ -26,6 +26,7 @@ BUN_REPOSITORY = "https://github.com/oven-sh/bun.git"
 WEBKIT_REPOSITORY = "https://github.com/oven-sh/WebKit.git"
 FAKE_HASH = "sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA="
 
+# Asset names come from Bun's GitHub release.
 BOOTSTRAP_ASSETS: dict[str, str] = {
     "aarch64-darwin": "bun-darwin-aarch64",
     "aarch64-linux": "bun-linux-aarch64",
@@ -34,12 +35,14 @@ BOOTSTRAP_ASSETS: dict[str, str] = {
     "x86_64-linux-musl": "bun-linux-x64-musl-baseline",
 }
 
-# Linux installs keep both glibc and musl optional packages.
+# package.nix gets meta.platforms from these hashes. Linux installs include
+# both libc variants, so one hash covers glibc and musl.
 NODE_MODULE_TARGETS: dict[str, tuple[str, str]] = {
     "aarch64-darwin": ("darwin", "arm64"),
     "aarch64-linux": ("linux", "arm64"),
     "x86_64-linux": ("linux", "x64"),
 }
+# Mirrors package.nix and emitPackageInstall() calls in upstream codegen.ts.
 NODE_MODULE_DIRS = (".", "packages/bun-error", "src/node-fallbacks")
 
 
@@ -196,20 +199,9 @@ def resolve_constant(text: str, expression: str, source: Path) -> str:
     )
 
 
-def validate_llvm_version(source: Path) -> None:
-    tools_path = source / "scripts/build/tools.ts"
-    version = capture(
-        r'export const LLVM_VERSION = "([^"]+)";',
-        tools_path.read_text(),
-        tools_path,
-    )
-    if not version.startswith("21.1."):
-        raise RuntimeError(
-            f"Bun requires LLVM {version}; update the llvmPackages assertion before updating"
-        )
-
-
 def source_archives(source: Path) -> list[Archive]:
+    # This parses Bun's current Dependency and allDeps syntax. Revisit it when
+    # upstream changes archive declarations or dependency ordering.
     directory = source / "scripts/build/deps"
     archives_by_symbol: dict[str, Archive] = {}
 
@@ -285,6 +277,7 @@ def unstable_version(commit_date: object) -> str:
 
 
 def pin_webkit(source: Path, current: WebKitPin, *, force: bool) -> WebKitPin:
+    # Keep sparseCheckout in sources.json. Deriving it needs the full WebKit tree.
     webkit_path = source / "scripts/build/deps/webkit.ts"
     revision = capture(
         r'export const WEBKIT_VERSION = "([^"]+)";',
@@ -365,11 +358,11 @@ pkgs.stdenvNoCC.mkDerivation {{
   }};
   sourceRoot = {json.dumps(asset["name"])};
   nativeBuildInputs = [ pkgs.unzip ]
-    ++ pkgs.lib.optionals pkgs.stdenv.isLinux [ pkgs.autoPatchelfHook ];
-  buildInputs = pkgs.lib.optionals pkgs.stdenv.isLinux [
+    ++ pkgs.lib.optionals pkgs.stdenv.buildPlatform.isLinux [ pkgs.autoPatchelfHook ];
+  buildInputs = pkgs.lib.optionals pkgs.stdenv.buildPlatform.isLinux [
     pkgs.openssl pkgs.stdenv.cc.cc.lib
   ];
-  postFixup = pkgs.lib.optionalString pkgs.stdenv.isDarwin ''
+  postFixup = pkgs.lib.optionalString pkgs.stdenv.buildPlatform.isDarwin ''
     ${{pkgs.lib.getExe' pkgs.cctools "install_name_tool"}} "$out/bin/bun" \
       -change /usr/lib/libicucore.A.dylib '${{pkgs.lib.getLib pkgs.darwin.ICU}}/lib/libicucore.A.dylib'
     ${{pkgs.lib.getExe pkgs.rcodesign}} sign --code-signature-flags linker-signed "$out/bin/bun"
@@ -495,8 +488,6 @@ def main() -> None:
         f"https://github.com/oven-sh/bun/archive/{revision}.tar.gz",
         unpack=True,
     )
-    validate_llvm_version(source)
-
     downloads = source_archives(source)
     bootstrap_downloads = {
         platform: Archive(
@@ -516,10 +507,23 @@ def main() -> None:
 
     webkit = pin_webkit(source, current["webkit"], force=arguments.force)
     cargo = cargo_hash(version, source)
-    system = output(
-        ["nix", "eval", "--impure", "--raw", "--expr", "builtins.currentSystem"]
+    bootstrap_platform = output(
+        [
+            "nix",
+            "eval",
+            "--impure",
+            "--raw",
+            "--expr",
+            f"""
+let
+  pkgs = import (builtins.toPath {json.dumps(str(NIXPKGS_ROOT))}) {{}};
+in
+pkgs.stdenv.buildPlatform.system
++ pkgs.lib.optionalString pkgs.stdenv.buildPlatform.isMusl "-musl"
+""",
+        ]
     )
-    bootstrap = bootstrap_path(version, bootstrap_assets[system])
+    bootstrap = bootstrap_path(version, bootstrap_assets[bootstrap_platform])
 
     updated: Sources = {
         "version": version,
diff --git a/pkgs/by-name/bu/bun-unwrapped/webkit/package.nix b/pkgs/by-name/bu/bun-unwrapped/webkit/package.nix
index ef453fb3c8e3..eb581cb61019 100644
--- a/pkgs/by-name/bu/bun-unwrapped/webkit/package.nix
+++ b/pkgs/by-name/bu/bun-unwrapped/webkit/package.nix
@@ -35,6 +35,8 @@ llvmPackages.stdenv.mkDerivation (finalAttrs: {
   pname = "bun-webkit";
   inherit (sources.webkit) version;
 
+  # update.py updates the revision and hash, not sparseCheckout. Add paths when
+  # a new WebKit revision needs them.
   src = fetchgit {
     name = "bun-webkit-source";
     url = "https://github.com/oven-sh/WebKit.git";
@@ -72,6 +74,7 @@ llvmPackages.stdenv.mkDerivation (finalAttrs: {
     libedit
   ];
 
+  # Review these settings against Bun's local WebKit build in webkit.ts.
   cmakeBuildType = "RelWithDebInfo";
   cmakeFlags = [
     (lib.cmakeFeature "PORT" "JSCOnly")
@@ -99,6 +102,8 @@ llvmPackages.stdenv.mkDerivation (finalAttrs: {
     (lib.cmakeFeature "Mig_EXECUTABLE" (lib.getExe' darwin.bootstrap_cmds "mig"))
   ];
 
+  # Match computeCpuTargetFlags() in webkit.ts. Bun and JavaScriptCore need the
+  # same CPU baseline.
   env.NIX_CFLAGS_COMPILE = lib.concatStringsSep " " (
     [
       "-gz=zlib"
@@ -117,6 +122,7 @@ llvmPackages.stdenv.mkDerivation (finalAttrs: {
 
   ninjaFlags = [ "jsc" ];
 
+  # webkit.ts provides() reads these libraries and generated headers directly.
   installPhase = ''
     runHook preInstall
 
