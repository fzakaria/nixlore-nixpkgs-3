From: "9bingyin" <realbingyin@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/16] bun: fix cross-compilation toolchain handling
Date: Sat, 22 Aug 2026 12:53:56 +0000
Message-ID: <555390.patch.283fcb850434@nixpkgs.nixlore.dev>
In-Reply-To: <555390@nixpkgs.nixlore.dev>
References: <555390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555390/commits/283fcb8504346aceb2eececb0b345be72ebe33a9
X-GitHub-Login: 9bingyin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260822125356.1AnG2tmUJaATLSK8cZN2heLxAmm4UUdJj83KZ3mUAY0@z>

Set CC and CXX for Rust build scripts, read CC_FOR_BUILD and
CXX_FOR_BUILD, and use llvmPackages_23.stdenv with build-machine Rust
tools.

Assisted-by: Antigravity CLI (Gemini 4 Neon)
---
 pkgs/by-name/bu/bun-unwrapped/package.nix     | 30 ++++++---------
 .../support-nix-build-environment.patch       | 37 +++++++++++++------
 2 files changed, 37 insertions(+), 30 deletions(-)

diff --git a/pkgs/by-name/bu/bun-unwrapped/package.nix b/pkgs/by-name/bu/bun-unwrapped/package.nix
index a3ac423f70d3..11f53d5b134a 100644
--- a/pkgs/by-name/bu/bun-unwrapped/package.nix
+++ b/pkgs/by-name/bu/bun-unwrapped/package.nix
@@ -1,6 +1,5 @@
 {
   lib,
-  stdenv,
   buildPackages,
   pkgsBuildBuild,
   callPackage,
@@ -15,7 +14,6 @@
   perl,
   gitMinimal,
   nasm,
-  rustPlatform,
   llvmPackages_23,
   icu,
   sqlite,
@@ -28,11 +26,12 @@
 }:
 
 let
-  inherit (buildPackages.rustPackages_1_100) rustc;
-  inherit (buildPackages.rustPackages_1_100.rustPlatform) rustLibSrc;
-  inherit (pkgsBuildBuild.rustPackages_1_100) cargo;
-  llvmPackages = buildPackages.llvmPackages_23;
-  clangPrefix = llvmPackages.clang.targetPrefix;
+  inherit (llvmPackages_23) stdenv;
+  inherit (stdenv) buildPlatform hostPlatform;
+  inherit (pkgsBuildBuild.rustPackages_1_100) cargo rustc rustPlatform;
+  inherit (rustPlatform) rustLibSrc;
+  buildLlvmPackages = buildPackages.llvmPackages_23;
+  clangPrefix = buildLlvmPackages.clang.targetPrefix;
   sources = lib.importJSON ./sources.json;
   inherit (sources)
     bootstrapAssets
@@ -41,7 +40,6 @@ let
     version
     ;
 
-  inherit (stdenv) buildPlatform hostPlatform;
   inherit (hostPlatform) isDarwin isLinux isMusl;
   isCross = buildPlatform != hostPlatform;
   bootstrapPlatformKey = buildPlatform.system + lib.optionalString buildPlatform.isMusl "-musl";
@@ -63,9 +61,9 @@ let
   llvmToolchain = buildPackages.symlinkJoin {
     name = "bun-llvm-toolchain";
     paths = [
-      llvmPackages.clang
-      llvmPackages.llvm
-      llvmPackages.lld
+      buildLlvmPackages.clang
+      buildLlvmPackages.llvm
+      buildLlvmPackages.lld
     ];
     # Bun looks up unprefixed Clang tools in this directory.
     postBuild = lib.optionalString (clangPrefix != "") ''
@@ -250,7 +248,6 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   depsBuildBuild = lib.optionals (isLinux && isCross) [
-    pkgsBuildBuild.stdenv.cc
     buildClang
   ];
 
@@ -262,9 +259,8 @@ stdenv.mkDerivation (finalAttrs: {
     go
     perl
     gitMinimal
-    llvmPackages.clang
-    llvmPackages.llvm
-    llvmPackages.lld
+    buildLlvmPackages.llvm
+    buildLlvmPackages.lld
     rustcWithLibSrc
     cargo
   ]
@@ -315,7 +311,7 @@ stdenv.mkDerivation (finalAttrs: {
         "--disable-new-dtags"
         "-rpath"
         (lib.makeLibraryPath [
-          stdenv.cc.cc
+          buildPackages.gcc.cc
           icu
         ])
       ]
@@ -328,8 +324,6 @@ stdenv.mkDerivation (finalAttrs: {
       if buildPlatform.isMusl then "musl" else "gnu"
     );
     BUN_NIX_CROSS = lib.optionalString (isLinux && isCross) "1";
-    BUN_NIX_HOST_CC = lib.optionalString isCross "${buildClang}/bin/clang";
-    BUN_NIX_HOST_CXX = lib.optionalString isCross "${buildClang}/bin/clang++";
 
     # Upstream uses nightly-only Rust compiler options.
     RUSTC_BOOTSTRAP = 1;
diff --git a/pkgs/by-name/bu/bun-unwrapped/support-nix-build-environment.patch b/pkgs/by-name/bu/bun-unwrapped/support-nix-build-environment.patch
index 3676f47c4ae1..0c90827229da 100644
--- a/pkgs/by-name/bu/bun-unwrapped/support-nix-build-environment.patch
+++ b/pkgs/by-name/bu/bun-unwrapped/support-nix-build-environment.patch
@@ -1,8 +1,8 @@
 diff --git a/scripts/build/codegen.ts b/scripts/build/codegen.ts
-index 2488108..bb3d0f9 100644
+index 40556b1..ff4a94b 100644
 --- a/scripts/build/codegen.ts
 +++ b/scripts/build/codegen.ts
-@@ -163,7 +163,7 @@ export function registerCodegenRules(n: Ninja, cfg: CodegenFields): void {
+@@ -158,7 +158,7 @@ export function registerCodegenRules(n: Ninja, cfg: CodegenFields): void {
    n.rule("bun_install", {
      command: hostWin
        ? `cmd /c "cd /d $dir && ${bun} install --frozen-lockfile && ${touch} $stamp"`
@@ -12,10 +12,10 @@ index 2488108..bb3d0f9 100644
      restat: true,
      // bun install can be memory-hungry and grabs a lockfile; serialize.
 diff --git a/scripts/build/config.ts b/scripts/build/config.ts
-index a4dfed0..c15853b 100644
+index e32ce31..6d11736 100644
 --- a/scripts/build/config.ts
 +++ b/scripts/build/config.ts
-@@ -545,6 +545,8 @@ export function detectHost(): Host {
+@@ -556,6 +556,8 @@ export function detectHost(): Host {
   * so it must be requested explicitly via --abi=android.
   */
  export function detectLinuxAbi(): Abi {
@@ -24,7 +24,7 @@ index a4dfed0..c15853b 100644
    return existsSync("/etc/alpine-release") ? "musl" : "gnu";
  }
  
-@@ -1143,7 +1145,7 @@ export function resolveConfig(partial: PartialConfig, toolchain: Toolchain): Con
+@@ -1169,7 +1171,7 @@ export function resolveConfig(partial: PartialConfig, toolchain: Toolchain): Con
        sysroot = detectLinuxMuslSysroot(arch);
        if (sysroot !== undefined || isCross) {
          crossTarget = `${llvmArch}-alpine-linux-musl`;
@@ -33,7 +33,7 @@ index a4dfed0..c15853b 100644
            const p = locations.muslSysroot[arch];
            throw new BuildError(`--os=linux --arch=${arch} --abi=musl requires a musl sysroot when cross-compiling`, {
              hint: `Set LINUX_MUSL_SYSROOT or provision ${p} (see the muslSysroot tool of scripts/build/ci-images/spec.ts).`,
-@@ -1159,7 +1161,7 @@ export function resolveConfig(partial: PartialConfig, toolchain: Toolchain): Con
+@@ -1185,7 +1187,7 @@ export function resolveConfig(partial: PartialConfig, toolchain: Toolchain): Con
            : detectLinuxGlibcSysroot(arch);
        if (sysroot !== undefined || isCross) {
          crossTarget = `${llvmArch}-linux-gnu`;
@@ -43,10 +43,10 @@ index a4dfed0..c15853b 100644
            throw new BuildError(`--os=linux --arch=${arch} --abi=gnu cross-compile requires a glibc sysroot`, {
              hint: `Set LINUX_GLIBC_SYSROOT or provision ${p} (see the glibcSysroot tool of scripts/build/ci-images/spec.ts).`,
 diff --git a/scripts/build/flags.ts b/scripts/build/flags.ts
-index 64dcf87..25d06b0 100644
+index 5b322de..8da1505 100644
 --- a/scripts/build/flags.ts
 +++ b/scripts/build/flags.ts
-@@ -1138,14 +1138,6 @@ export const linkerFlags: Flag[] = [
+@@ -1155,14 +1155,6 @@ export const linkerFlags: Flag[] = [
      when: c => c.darwin && linksWithLld(c),
      desc: "macOS cross-link: fold identical address-insignificant functions (release)",
    },
@@ -61,19 +61,32 @@ index 64dcf87..25d06b0 100644
    {
      // Cross-link from a non-darwin host: same pattern as Android/FreeBSD —
      // target triple + explicit linker. -isysroot is added by the deployment-
+diff --git a/scripts/build/rust/units.ts b/scripts/build/rust/units.ts
+index 46efb00..6f7660e 100644
+--- a/scripts/build/rust/units.ts
++++ b/scripts/build/rust/units.ts
+@@ -593,6 +593,8 @@ function buildScriptRunManifest(ctx: ManifestContext, unit: RustUnit): BuildScri
+   const env: Record<string, string> = {
+     ...ctx.baseEnv,
+     ...packageEnv(unit.pkg, ctx.cargo),
++    CC: isHost ? ctx.cfg.hostCc : ctx.cfg.cc,
++    CXX: isHost ? ctx.cfg.hostCxx : ctx.cfg.cxx,
+     OUT_DIR: unit.scriptOutDir!,
+     TARGET: info.triple,
+     HOST: plan.rustc.host,
 diff --git a/scripts/build/tools.ts b/scripts/build/tools.ts
-index be695c0..15aa1a9 100644
+index dfdc117..ac426c6 100644
 --- a/scripts/build/tools.ts
 +++ b/scripts/build/tools.ts
-@@ -579,9 +579,9 @@ export function resolveLlvmToolchain(
+@@ -584,9 +584,9 @@ export function resolveLlvmToolchain(
    // host, cc/cxx are clang-cl (which defaults to a *-windows-msvc triple,
    // emits COFF, and can't drive an ELF link) — host tools must stay on plain
    // clang/clang++.
 -  let hostCc: string | undefined;
 -  let hostCxx: string | undefined;
 -  if (msvcTarget && os !== "windows") {
-+  let hostCc = process.env.BUN_NIX_HOST_CC || undefined;
-+  let hostCxx = process.env.BUN_NIX_HOST_CXX || undefined;
++  let hostCc = process.env.CC_FOR_BUILD || undefined;
++  let hostCxx = process.env.CXX_FOR_BUILD || undefined;
 +  if (hostCc === undefined && hostCxx === undefined && msvcTarget && os !== "windows") {
      hostCc = findLlvmTool("clang", paths, os, { checkVersion: false, required: true })?.path;
      hostCxx = findLlvmTool("clang++", paths, os, { checkVersion: false, required: true })?.path;
