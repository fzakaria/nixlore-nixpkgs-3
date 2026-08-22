From: "9bingyin" <realbingyin@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/16] bun: 1.4.4 -> 1.4.5
Date: Sat, 22 Aug 2026 12:53:54 +0000
Message-ID: <555390.patch.c313ff6077a7@nixpkgs.nixlore.dev>
In-Reply-To: <555390@nixpkgs.nixlore.dev>
References: <555390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555390/commits/c313ff6077a7c07d3ec5a34c91e1f8773a936a45
X-GitHub-Login: 9bingyin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260822125354.4I0dgk9Iq6FfaYv2WFJ4gbDJzxbS5Skff7hE3HKejXM@z>

https://bun.com/blog/bun-v1.4.5

Assisted-by: pi (GPT-6.2 Sol)
---
 pkgs/by-name/bu/bun-unwrapped/package.nix     |  35 +-
 .../bu/bun-unwrapped/rust-1.99-compat.patch   | 114 ----
 pkgs/by-name/bu/bun-unwrapped/sources.json    |  28 +-
 pkgs/by-name/bu/bun-unwrapped/tests.nix       |   1 +
 pkgs/by-name/bu/bun-unwrapped/update.mts      | 470 +++++++++++++++
 pkgs/by-name/bu/bun-unwrapped/update.py       | 552 ------------------
 6 files changed, 508 insertions(+), 692 deletions(-)
 delete mode 100644 pkgs/by-name/bu/bun-unwrapped/rust-1.99-compat.patch
 create mode 100755 pkgs/by-name/bu/bun-unwrapped/update.mts
 delete mode 100755 pkgs/by-name/bu/bun-unwrapped/update.py

diff --git a/pkgs/by-name/bu/bun-unwrapped/package.nix b/pkgs/by-name/bu/bun-unwrapped/package.nix
index a18809b0f812..f0b4ac87ebc3 100644
--- a/pkgs/by-name/bu/bun-unwrapped/package.nix
+++ b/pkgs/by-name/bu/bun-unwrapped/package.nix
@@ -6,7 +6,6 @@
   callPackage,
   callPackages,
   runCommand,
-  symlinkJoin,
   fetchFromGitHub,
   fetchurl,
   installShellFiles,
@@ -17,20 +16,23 @@
   gitMinimal,
   nasm,
   rustPlatform,
-  llvmPackages,
+  llvmPackages_23,
   icu,
   sqlite,
   cctools,
   darwin,
   rcodesign,
   bun-webkit ? callPackage ./webkit.nix {
-    inherit llvmPackages;
+    llvmPackages = llvmPackages_23;
   },
 }:
 
 let
-  inherit (buildPackages) rustc cargo;
-  rustLibSrc = buildPackages.rustPlatform.rustLibSrc;
+  inherit (buildPackages.rustPackages_1_100) rustc;
+  inherit (buildPackages.rustPackages_1_100.rustPlatform) rustLibSrc;
+  inherit (pkgsBuildBuild.rustPackages_1_100) cargo;
+  llvmPackages = buildPackages.llvmPackages_23;
+  clangPrefix = llvmPackages.clang.targetPrefix;
   sources = lib.importJSON ./sources.json;
   inherit (sources)
     bootstrapAssets
@@ -43,7 +45,7 @@ let
   inherit (hostPlatform) isDarwin isLinux isMusl;
   isCross = buildPlatform != hostPlatform;
   bootstrapPlatformKey = buildPlatform.system + lib.optionalString buildPlatform.isMusl "-musl";
-  buildClang = pkgsBuildBuild.llvmPackages.clang;
+  buildClang = pkgsBuildBuild.llvmPackages_23.clang;
 
   # Bun rebuilds std as part of its Rust dependency graph.
   rustSysroot = buildPackages.symlinkJoin {
@@ -58,13 +60,18 @@ let
 
   # BUN_TOOLCHAIN_LLVM accepts one bin directory and bypasses the version pin.
   # Rust bitcode still requires clang and rustc to use the same LLVM major.
-  llvmToolchain = symlinkJoin {
+  llvmToolchain = buildPackages.symlinkJoin {
     name = "bun-llvm-toolchain";
     paths = [
       llvmPackages.clang
       llvmPackages.llvm
       llvmPackages.lld
     ];
+    # Bun looks up unprefixed Clang tools in this directory.
+    postBuild = lib.optionalString (clangPrefix != "") ''
+      ln -s "${clangPrefix}clang" "$out/bin/clang"
+      ln -s "${clangPrefix}clang++" "$out/bin/clang++"
+    '';
   };
 
   bootstrapAsset =
@@ -233,9 +240,6 @@ stdenv.mkDerivation (finalAttrs: {
     # host tool discovery.
     ./support-nix-build-environment.patch
 
-    # Rust 1.99 lacks type_info::of and Once's Default implementation.
-    ./rust-1.99-compat.patch
-
     # Keep this bridge in sync with build() and provides() in webkit.ts.
     ./use-nix-webkit.patch
   ];
@@ -299,7 +303,7 @@ stdenv.mkDerivation (finalAttrs: {
   env = {
     GIT_SHA = revision;
     NIX_CFLAGS_COMPILE = lib.concatStringsSep " " [
-      # Nix LLVM 21 has no zstd debug compression support.
+      # Use zlib for compressed debug sections.
       "-gz=zlib"
       # WebKit is native code; its lambda types are invisible to ThinLTO.
       "-fno-whole-program-vtables"
@@ -329,6 +333,13 @@ stdenv.mkDerivation (finalAttrs: {
 
     # Upstream uses nightly-only Rust compiler options.
     RUSTC_BOOTSTRAP = 1;
+    # Bun still declares allocator_api, while Rust 1.100's std already declares allocator_ext.
+    NIX_RUSTFLAGS = lib.concatStringsSep " " [
+      "-Zcrate-attr=feature(allocator_ext)"
+      "-A stable-features"
+      "-A unused-features"
+      "-A duplicate-features"
+    ];
     BUN_BUILD_PREFETCH_DIR = buildPrefetch;
     BUN_TOOLCHAIN_LLVM = llvmToolchain;
     BUN_TOOLCHAIN_RUST = rustcWithLibSrc;
@@ -448,7 +459,7 @@ stdenv.mkDerivation (finalAttrs: {
   '';
 
   passthru = {
-    updateScript = ./update.py;
+    updateScript = ./update.mts;
     webkit = bun-webkit;
     tests = lib.optionalAttrs (!isCross) (
       callPackages ./tests.nix {
diff --git a/pkgs/by-name/bu/bun-unwrapped/rust-1.99-compat.patch b/pkgs/by-name/bu/bun-unwrapped/rust-1.99-compat.patch
deleted file mode 100644
index 990da258bf4a..000000000000
--- a/pkgs/by-name/bu/bun-unwrapped/rust-1.99-compat.patch
+++ /dev/null
@@ -1,114 +0,0 @@
-diff --git a/src/collections/lib.rs b/src/collections/lib.rs
-index 22edbb9..aa28c75 100644
---- a/src/collections/lib.rs
-+++ b/src/collections/lib.rs
-@@ -1,6 +1,7 @@
- //! bun_collections — crate root. Thin re-export hub.
- 
- #![feature(
-+    core_intrinsics,
-     type_info,
-     adt_const_params,
-     unsized_const_params,
-@@ -8,7 +9,7 @@
-     const_trait_impl,
-     allocator_api
- )]
--#![allow(incomplete_features)]
-+#![allow(incomplete_features, internal_features)]
- #![warn(unused_must_use)]
- 
- pub mod hive_array;
-diff --git a/src/collections/multi_array_list.rs b/src/collections/multi_array_list.rs
-index 1f53d67..bdf7fa3 100644
---- a/src/collections/multi_array_list.rs
-+++ b/src/collections/multi_array_list.rs
-@@ -47,7 +47,7 @@
- 
- use core::alloc::Layout;
- use core::marker::PhantomData;
--use core::mem::type_info;
-+use core::intrinsics::type_id;
- use core::mem::{ManuallyDrop, MaybeUninit};
- use core::ptr::{self, NonNull};
- use std::alloc::{Allocator, Global};
-@@ -253,7 +253,7 @@ use crate::const_str_eq;
- 
- // The reflection methods on `TypeId` are compile-time-only functions: they can
- // be called from a `const` item or an inline `const { }` block, not from a
--// `const fn` body. `type_info::of::<F>()` is `TypeId::of` without the `'static`
-+// `const fn` body. `type_id::<F>()` is `TypeId::of` without the `'static`
- // bound — reflected field ids are not `'static`-restricted, and column callers
- // routinely use lifetime-carrying field types (`&'a [u8]`, `Ref<'a>`).
- 
-@@ -318,7 +318,7 @@ impl<T> Reflected<T> {
-     /// fields cannot sum past `size_of::<T>()`). A single-variant enum with an
-     /// explicit `#[repr(int)]` still passes; its tag would never be written.
-     const COUNT: usize = {
--        let id = type_info::of::<T>();
-+        let id = type_id::<T>();
-         assert!(
-             id.variants() == 1,
-             "MultiArrayList<T>: T must be a struct with named fields",
-@@ -352,7 +352,7 @@ impl<T> Reflected<T> {
- 
-     /// `[FieldMeta; COUNT]` in declaration order.
-     const META: [FieldMeta; MAX_FIELDS] = {
--        let id = type_info::of::<T>();
-+        let id = type_id::<T>();
-         let n = Self::COUNT;
-         assert!(
-             n <= MAX_FIELDS,
-@@ -443,7 +443,7 @@ impl<T> Reflected<T> {
-     #[cfg(test)]
-     const fn index_of<const NAME: &'static str>() -> usize {
-         const {
--            let id = type_info::of::<T>();
-+            let id = type_id::<T>();
-             let mut i = 0;
-             while i < Self::COUNT {
-                 if const_str_eq(id.field(0, i).name(), NAME) {
-@@ -466,12 +466,12 @@ impl<T> Reflected<T> {
-     /// rejected.
-     const fn check<const NAME: &'static str, F>() -> usize {
-         const {
--            let id = type_info::of::<T>();
-+            let id = type_id::<T>();
-             let mut i = 0;
-             while i < Self::COUNT {
-                 let f = id.field(0, i);
-                 if const_str_eq(f.name(), NAME) {
--                    if !(f.type_id() == type_info::of::<F>()) {
-+                    if !(f.type_id() == type_id::<F>()) {
-                         assert!(
-                             Self::META[i].size == core::mem::size_of::<F>(),
-                             "MultiArrayList: column type does not match field type",
-diff --git a/src/runtime/cli/lint_js.rs b/src/runtime/cli/lint_js.rs
-index e4a2a09..b6802ce 100644
---- a/src/runtime/cli/lint_js.rs
-+++ b/src/runtime/cli/lint_js.rs
-@@ -407,7 +407,6 @@ fn end_vm(frees: bool) {
- }
- 
- /// Startup state that all VMs share.
--#[derive(Default)]
- struct Start {
-     initialize: std::sync::Once,
-     /// Set if the run won't have more than a few VMs. Stays unset if a VM starts before the files are known.
-@@ -415,6 +414,16 @@ struct Start {
-     memory: std::sync::OnceLock<usize>,
- }
- 
-+impl Default for Start {
-+    fn default() -> Self {
-+        Self {
-+            initialize: std::sync::Once::new(),
-+            is_for_few: AtomicBool::new(false),
-+            memory: std::sync::OnceLock::new(),
-+        }
-+    }
-+}
-+
- impl Start {
-     /// [`memory_for_engines`]
-     fn memory(&self) -> usize {
diff --git a/pkgs/by-name/bu/bun-unwrapped/sources.json b/pkgs/by-name/bu/bun-unwrapped/sources.json
index a6f2e292eff4..b9dffb3855c6 100644
--- a/pkgs/by-name/bu/bun-unwrapped/sources.json
+++ b/pkgs/by-name/bu/bun-unwrapped/sources.json
@@ -1,28 +1,28 @@
 {
-  "version": "1.4.4",
-  "revision": "38afee6c84fcf48c0edb2466aa4b27d287a59c30",
-  "sourceHash": "sha256-8O2D3HL+3Mp74yNzx68LT6Mc2ar4PFTwUWI8iA/idr8=",
+  "version": "1.4.5",
+  "revision": "a7733435cf40429e3b35c36072769df2052b80f1",
+  "sourceHash": "sha256-tDQ+U/bA2MWRZZHlLu0VcFoXb/lCODUk95D8jeNqwws=",
   "cargoHash": "sha256-+ZSnARdGQBVSmKwkmm5xgt08zOKcl9E2bHMeEAciIYQ=",
   "bootstrapAssets": {
     "aarch64-darwin": {
       "name": "bun-darwin-aarch64",
-      "hash": "sha256-wkDX8My5DCY6hJ/NsJt+5iYw2SE0jtaq/ahrnVd7xRA="
+      "hash": "sha256-tda8LhPK8U5XyJZh6J79Bz/xYWW0G/5DiCYWQQYJzRA="
     },
     "aarch64-linux": {
       "name": "bun-linux-aarch64",
-      "hash": "sha256-uqa7NvUdblhWHgK76oJQOKnfRU9nPW13bou/hvjHhQ4="
+      "hash": "sha256-GGVqO/DqVkH1eWrkITt1JVV5pwoP3tLzN5M3hVaM34Q="
     },
     "aarch64-linux-musl": {
       "name": "bun-linux-aarch64-musl",
-      "hash": "sha256-V/AbAqxxE8Yck18o84wuq4SePJcNqyH4tkCoex72UAk="
+      "hash": "sha256-1lV2XToMD99wfifHqhpPLITxu8H3Wdt+bj08W+QUOWw="
     },
     "x86_64-linux": {
       "name": "bun-linux-x64-baseline",
-      "hash": "sha256-4ERutVmVdy65iUvrrppr42jZhai5Jx7hJEhvmUbu3XY="
+      "hash": "sha256-3LI6GKHC//EtV7zvaW27tC62f94p9DgW7LWVRZokxGM="
     },
     "x86_64-linux-musl": {
       "name": "bun-linux-x64-musl-baseline",
-      "hash": "sha256-bpw3CYspOSCu0ov7UaskDibSO/3Zu/7LOtQorBZlSbw="
+      "hash": "sha256-lvuUEI7thy/2I+05AH1rVpmoOl0Ahvz7qEkhwYFF4+Y="
     }
   },
   "nodeModulesHashes": {
@@ -78,8 +78,8 @@
     },
     {
       "name": "cares",
-      "url": "https://github.com/c-ares/c-ares/archive/c7a3138dcfe3bb0eaaf10c0c24c36dc66dc790ab.tar.gz",
-      "hash": "sha256-yeobMCmyOwQ3bCKb1RlInO4YCHTsSM2GOl3LpijA/gM="
+      "url": "https://github.com/c-ares/c-ares/archive/0b88066f79ac9745d6819899f1794df91b73c873.tar.gz",
+      "hash": "sha256-NwfBPFahZMqE0Y14AMfvtfwjq3O3SmejQGNmfr+66W4="
     },
     {
       "name": "hdrhistogram",
@@ -123,13 +123,13 @@
     },
     {
       "name": "boringssl",
-      "url": "https://github.com/oven-sh/boringssl/archive/41bf9b59c2ebf277a7aa427e1ecad5cc80dd4d4f.tar.gz",
-      "hash": "sha256-pQKNVHXx6vCteFwYZmszACepIxIdYBEp9KYee/yJod0="
+      "url": "https://github.com/oven-sh/boringssl/archive/fe703e9faa3bfd22b04eb192066856557b7e015c.tar.gz",
+      "hash": "sha256-pShCjso2F2SmCj+C9jcjm/Rtw2t9WwNQCthwZ1480C8="
     },
     {
       "name": "lsquic",
-      "url": "https://github.com/litespeedtech/lsquic/archive/f812ceb9529e26717df78c6064a2ff648b949f3e.tar.gz",
-      "hash": "sha256-xagdC4EOhdNe2UYOF1dscfAoHr+roF2FnAvf2Mlt9z0="
+      "url": "https://github.com/litespeedtech/lsquic/archive/f52c00172e04f9b889ab9e28d21e5d1805133cfb.tar.gz",
+      "hash": "sha256-xWmzxItZ89+guOjv3hgcWZMXt7lp6YGK17fDeTHjtRQ="
     },
     {
       "name": "nodejs-headers",
diff --git a/pkgs/by-name/bu/bun-unwrapped/tests.nix b/pkgs/by-name/bu/bun-unwrapped/tests.nix
index 067236072598..a1f0e94f311d 100644
--- a/pkgs/by-name/bu/bun-unwrapped/tests.nix
+++ b/pkgs/by-name/bu/bun-unwrapped/tests.nix
@@ -60,6 +60,7 @@ in
       inherit (bun-unwrapped.env)
         GIT_SHA
         RUSTC_BOOTSTRAP
+        NIX_RUSTFLAGS
         BUN_BUILD_PREFETCH_DIR
         BUN_NIX_BUILD_ABI
         BUN_TOOLCHAIN_LLVM
diff --git a/pkgs/by-name/bu/bun-unwrapped/update.mts b/pkgs/by-name/bu/bun-unwrapped/update.mts
new file mode 100755
index 000000000000..5c6f00261104
--- /dev/null
+++ b/pkgs/by-name/bu/bun-unwrapped/update.mts
@@ -0,0 +1,470 @@
+#!/usr/bin/env nix-shell
+/*
+#!nix-shell -i node -p cacert coreutils git nix nix-prefetch-git nodejs
+*/
+import { execFileSync, spawnSync } from "node:child_process";
+import {
+  chmodSync,
+  mkdirSync,
+  mkdtempSync,
+  readdirSync,
+  readFileSync,
+  renameSync,
+  rmSync,
+  statSync,
+  writeFileSync,
+} from "node:fs";
+import { tmpdir } from "node:os";
+import { join, resolve } from "node:path";
+import process from "node:process";
+import { parseArgs } from "node:util";
+
+const packageDir = import.meta.dirname;
+const root = resolve(packageDir, "../../../..");
+const sourcesFile = join(packageDir, "sources.json");
+const bunRepo = "https://github.com/oven-sh/bun";
+const fakeHash = "sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA=";
+
+const bootstrapNames = {
+  "aarch64-darwin": "bun-darwin-aarch64",
+  "aarch64-linux": "bun-linux-aarch64",
+  "aarch64-linux-musl": "bun-linux-aarch64-musl",
+  "x86_64-linux": "bun-linux-x64-baseline",
+  "x86_64-linux-musl": "bun-linux-x64-musl-baseline",
+} as const;
+
+// Linux installs include both libc variants, so one hash covers glibc and musl.
+const nodeModulesTargets = {
+  "aarch64-darwin": ["darwin", "arm64"],
+  "aarch64-linux": ["linux", "arm64"],
+  "x86_64-linux": ["linux", "x64"],
+} as const;
+// Mirrors package.nix and upstream's emitPackageInstall() calls.
+const nodeModulesDirs = [
+  ".",
+  "packages/bun-error",
+  "src/node-fallbacks",
+] as const;
+
+interface Archive {
+  name: string;
+  url: string;
+}
+
+interface BootstrapPin {
+  name: string;
+  hash: string;
+}
+
+interface WebKitPin {
+  rev: string;
+  version: string;
+  hash: string;
+  sparseCheckout: string[];
+}
+
+interface Sources {
+  version: string;
+  revision: string;
+  sourceHash: string;
+  cargoHash: string;
+  bootstrapAssets: Record<string, BootstrapPin>;
+  nodeModulesHashes: Record<string, string>;
+  downloads: (Archive & { hash: string })[];
+  webkit: WebKitPin;
+}
+
+function output(
+  command: string,
+  args: string[],
+  cwd = root,
+  env = process.env,
+): string {
+  return execFileSync(command, args, {
+    cwd,
+    env,
+    encoding: "utf8",
+    stdio: ["ignore", "pipe", "inherit"],
+    maxBuffer: 16 * 1024 * 1024,
+  }).trim();
+}
+
+function nixString(value: string): string {
+  return JSON.stringify(value).replaceAll("${", "\\${");
+}
+
+function capture(pattern: RegExp, text: string, source: string): string {
+  const value = pattern.exec(text)?.[1];
+  if (value === undefined)
+    throw new Error(`Cannot parse ${source}: ${pattern}`);
+  return value;
+}
+
+function isRecord(value: unknown): value is Record<string, unknown> {
+  return typeof value === "object" && value !== null && !Array.isArray(value);
+}
+
+function prefetch(
+  url: string,
+  unpack = false,
+): { hash: string; storePath: string } {
+  const args = ["store", "prefetch-file", "--json"];
+  if (unpack) args.push("--unpack");
+  const result: unknown = JSON.parse(output("nix", [...args, url]));
+  if (
+    !isRecord(result) ||
+    typeof result.hash !== "string" ||
+    typeof result.storePath !== "string"
+  ) {
+    throw new Error(`Invalid prefetch result for ${url}`);
+  }
+  return { hash: result.hash, storePath: result.storePath };
+}
+
+function stableReleases(): Map<string, string> {
+  const tags = output("git", [
+    "ls-remote",
+    "--tags",
+    "--refs",
+    bunRepo,
+    "refs/tags/bun-v*",
+  ]);
+  const releases = new Map<string, string>();
+  for (const [, revision, version] of tags.matchAll(
+    /^([a-f0-9]+)\trefs\/tags\/bun-v(\d+\.\d+\.\d+)$/gm,
+  )) {
+    if (revision && version) releases.set(version, revision);
+  }
+  return releases;
+}
+
+function resolveConstant(
+  text: string,
+  expression: string,
+  source: string,
+): string {
+  const value = expression.trim();
+  if (value.startsWith('"')) {
+    const literal: unknown = JSON.parse(value);
+    if (typeof literal === "string") return literal;
+  }
+  if (!/^\w+$/.test(value))
+    throw new Error(`Invalid constant in ${source}: ${value}`);
+  return capture(
+    new RegExp(`\\bconst\\s+${value}(?:\\s*:[^=]+)?\\s*=\\s*"([^"]+)"`),
+    text,
+    source,
+  );
+}
+
+function sourceArchives(source: string): Archive[] {
+  const dir = join(source, "scripts/build/deps");
+  const archives = new Map<string, Archive>();
+  for (const file of readdirSync(dir)) {
+    if (!file.endsWith(".ts")) continue;
+    const path = join(dir, file);
+    const text = readFileSync(path, "utf8");
+    if (
+      !text.includes('kind: "github-archive"') ||
+      /enabled:\s*cfg\s*=>\s*cfg\.windows\b/.test(text)
+    )
+      continue;
+
+    const symbol = capture(/export const (\w+): Dependency/, text, path);
+    const name = capture(/name:\s*"([^"]+)"/, text, path);
+    const repo = capture(/repo:\s*"([^"]+)"/, text, path);
+    const rev = resolveConstant(
+      text,
+      capture(/commit:\s*([^,\n]+)/, text, path),
+      path,
+    );
+    archives.set(symbol, {
+      name,
+      url: `https://github.com/${repo}/archive/${rev}.tar.gz`,
+    });
+  }
+
+  const index = join(dir, "index.ts");
+  const deps = capture(
+    /export const allDeps:[^=]+?=\s*\[(.*?)\];/s,
+    readFileSync(index, "utf8"),
+    index,
+  );
+  const downloads: Archive[] = [];
+  for (const [, symbol] of deps
+    .replace(/\/\/[^\n]*/g, "")
+    .matchAll(/^\s*(\w+)\s*,/gm)) {
+    const archive = symbol && archives.get(symbol);
+    if (archive) downloads.push(archive);
+  }
+
+  const headers = join(dir, "nodejs-headers.ts");
+  const text = readFileSync(headers, "utf8");
+  const nodeVersionExpr = capture(
+    /export const NODEJS_VERSION = ([^;]+);/,
+    text,
+    headers,
+  ).trim();
+  const ciPins = join(source, "scripts/build/ci-images/spec.ts");
+  const nodeVersion =
+    nodeVersionExpr === "pins.nodejs.version"
+      ? capture(
+          /nodejs:\s*\{\s*version:\s*"([^"]+)"/,
+          readFileSync(ciPins, "utf8"),
+          ciPins,
+        )
+      : resolveConstant(text, nodeVersionExpr, headers);
+  downloads.push({
+    name: "nodejs-headers",
+    url: `https://nodejs.org/dist/v${nodeVersion}/node-v${nodeVersion}-headers.tar.gz`,
+  });
+  return downloads;
+}
+
+function pinWebKit(
+  source: string,
+  current: WebKitPin,
+  force: boolean,
+): WebKitPin {
+  const path = join(source, "scripts/build/deps/webkit.ts");
+  const rev = capture(
+    /export const WEBKIT_VERSION = "([^"]+)";/,
+    readFileSync(path, "utf8"),
+    path,
+  );
+  if (rev === current.rev && current.version && !force) return current;
+
+  const result: unknown = JSON.parse(
+    output("nix-prefetch-git", [
+      "--quiet",
+      "--url",
+      "https://github.com/oven-sh/WebKit.git",
+      "--rev",
+      rev,
+      "--name",
+      "bun-webkit-source",
+      "--sparse-checkout",
+      current.sparseCheckout.join("\n"),
+    ]),
+  );
+  if (!isRecord(result) || typeof result.date !== "string") {
+    throw new Error("nix-prefetch-git returned no WebKit commit date");
+  }
+  const hash = result.hash ?? result.sha256;
+  if (typeof hash !== "string")
+    throw new Error("nix-prefetch-git returned no WebKit hash");
+  const day = capture(
+    /^(\d{4}-\d{2}-\d{2})T/,
+    result.date,
+    "WebKit commit date",
+  );
+  return {
+    rev,
+    version: `0-unstable-${day}`,
+    hash,
+    sparseCheckout: current.sparseCheckout,
+  };
+}
+
+function cargoHash(version: string, source: string): string {
+  const expression = `
+let pkgs = import ./. {}; in
+pkgs.rustPlatform.fetchCargoVendor {
+  pname = "bun-cargo-deps";
+  version = ${nixString(version)};
+  src = builtins.storePath ${nixString(source)};
+  hash = ${nixString(fakeHash)};
+}`;
+  const result = spawnSync(
+    "nix",
+    ["build", "--impure", "--no-link", "--expr", expression],
+    {
+      cwd: root,
+      encoding: "utf8",
+      maxBuffer: 16 * 1024 * 1024,
+    },
+  );
+  if (result.error) throw result.error;
+  const hash = /got:\s+(sha256-[A-Za-z0-9+/=]+)/.exec(result.stderr)?.[1];
+  if (!hash)
+    throw new Error(
+      `Cannot determine Cargo vendor hash:\n${result.stdout}${result.stderr}`,
+    );
+  return hash;
+}
+
+function bootstrapUrl(version: string, name: string): string {
+  return `${bunRepo}/releases/download/bun-v${version}/${name}.zip`;
+}
+
+function bootstrapPath(version: string, asset: BootstrapPin): string {
+  const expression = `
+let pkgs = import ./. {}; in
+pkgs.stdenvNoCC.mkDerivation {
+  pname = "bun-update-bootstrap";
+  version = ${nixString(version)};
+  src = pkgs.fetchurl {
+    url = ${nixString(bootstrapUrl(version, asset.name))};
+    hash = ${nixString(asset.hash)};
+  };
+  sourceRoot = ${nixString(asset.name)};
+  nativeBuildInputs = [ pkgs.unzip ]
+    ++ pkgs.lib.optionals pkgs.stdenv.buildPlatform.isLinux [ pkgs.autoPatchelfHook ];
+  buildInputs = pkgs.lib.optionals pkgs.stdenv.buildPlatform.isLinux [
+    pkgs.openssl pkgs.stdenv.cc.cc.lib
+  ];
+  postFixup = pkgs.lib.optionalString pkgs.stdenv.buildPlatform.isDarwin ''
+    \${pkgs.lib.getExe' pkgs.cctools "install_name_tool"} "$out/bin/bun" \\
+      -change /usr/lib/libicucore.A.dylib '\${pkgs.lib.getLib pkgs.darwin.ICU}/lib/libicucore.A.dylib'
+    \${pkgs.lib.getExe pkgs.rcodesign} sign --code-signature-flags linker-signed "$out/bin/bun"
+  '';
+  installPhase = ''
+    runHook preInstall
+    install -Dm755 bun "$out/bin/bun"
+    runHook postInstall
+  '';
+  meta.sourceProvenance = [ pkgs.lib.sourceTypes.binaryNativeCode ];
+}`;
+  return output("nix", [
+    "build",
+    "--impure",
+    "--no-link",
+    "--print-out-paths",
+    "--expr",
+    expression,
+  ]);
+}
+
+function nodeModulesHashes(
+  source: string,
+  bootstrap: string,
+): Record<string, string> {
+  const tmp = mkdtempSync(join(tmpdir(), "bun-update-"));
+  const hashes: Record<string, string> = {};
+  try {
+    for (const [platform, [os, cpu]] of Object.entries(nodeModulesTargets)) {
+      const checkout = join(tmp, platform);
+      output("cp", ["-R", "--reflink=auto", source, checkout]);
+      output("chmod", ["-R", "u+w", checkout]);
+      const home = join(tmp, `home-${platform}`);
+      const cache = join(tmp, `cache-${platform}`);
+      mkdirSync(home);
+      mkdirSync(cache);
+      const env = { ...process.env, HOME: home, BUN_INSTALL_CACHE_DIR: cache };
+      console.log(`Installing Node modules for ${platform}`);
+      for (const dir of nodeModulesDirs) {
+        output(
+          join(bootstrap, "bin/bun"),
+          ["install", "--frozen-lockfile", `--os=${os}`, `--cpu=${cpu}`],
+          join(checkout, dir),
+          env,
+        );
+      }
+      const result = join(tmp, `node-modules-${platform}`);
+      mkdirSync(result);
+      output(
+        "cp",
+        [
+          "-R",
+          "--parents",
+          ...nodeModulesDirs.map((dir) => join(dir, "node_modules")),
+          result,
+        ],
+        checkout,
+      );
+      hashes[platform] = output("nix", ["hash", "path", result]);
+    }
+    return hashes;
+  } finally {
+    rmSync(tmp, { recursive: true, force: true });
+  }
+}
+
+function saveSources(sources: Sources): void {
+  const mode = statSync(sourcesFile).mode & 0o777;
+  const tmp = mkdtempSync(join(packageDir, ".sources-"));
+  try {
+    const file = join(tmp, "sources.json");
+    writeFileSync(file, `${JSON.stringify(sources, null, 2)}\n`);
+    chmodSync(file, mode);
+    renameSync(file, sourcesFile);
+  } finally {
+    rmSync(tmp, { recursive: true, force: true });
+  }
+}
+
+function main(): void {
+  const { values } = parseArgs({
+    options: {
+      version: { type: "string" },
+      force: { type: "boolean", default: false },
+      help: { type: "boolean", short: "h", default: false },
+    },
+  });
+  if (values.help) {
+    console.log(
+      "Usage: update.mts [--version VERSION] [--force]\n\n--force  Regenerate hashes when the version is unchanged",
+    );
+    return;
+  }
+  const current: Sources = JSON.parse(readFileSync(sourcesFile, "utf8"));
+  const releases = stableReleases();
+  const version =
+    values.version ??
+    [...releases.keys()]
+      .sort((a, b) => a.localeCompare(b, "en", { numeric: true }))
+      .at(-1);
+  if (!version) throw new Error("No stable Bun releases found");
+  const revision = releases.get(version);
+  if (!revision) throw new Error(`Bun release bun-v${version} does not exist`);
+  if (version === current.version && !values.force) {
+    console.log(`Bun ${version} is already up to date`);
+    return;
+  }
+
+  console.log(`Updating Bun ${current.version} -> ${version}`);
+  const { hash: sourceHash, storePath: source } = prefetch(
+    `${bunRepo}/archive/${revision}.tar.gz`,
+    true,
+  );
+  const downloads = sourceArchives(source).map((archive) => ({
+    ...archive,
+    hash: prefetch(archive.url).hash,
+  }));
+  const bootstrapAssets: Record<string, BootstrapPin> = Object.fromEntries(
+    Object.entries(bootstrapNames).map(([platform, name]) => [
+      platform,
+      { name, hash: prefetch(bootstrapUrl(version, name)).hash },
+    ]),
+  );
+  const webkit = pinWebKit(source, current.webkit, values.force);
+  const vendorHash = cargoHash(version, source);
+  const platform = output("nix", [
+    "eval",
+    "--impure",
+    "--raw",
+    "--expr",
+    `
+let pkgs = import ./. {}; in
+pkgs.stdenv.buildPlatform.system
++ pkgs.lib.optionalString pkgs.stdenv.buildPlatform.isMusl "-musl"
+`,
+  ]);
+  const asset = bootstrapAssets[platform];
+  if (!asset)
+    throw new Error(`Unsupported Bun bootstrap platform: ${platform}`);
+  const bootstrap = bootstrapPath(version, asset);
+  saveSources({
+    version,
+    revision,
+    sourceHash,
+    cargoHash: vendorHash,
+    bootstrapAssets,
+    nodeModulesHashes: nodeModulesHashes(source, bootstrap),
+    downloads,
+    webkit,
+  });
+  console.log(`Updated ${sourcesFile}`);
+}
+
+main();
diff --git a/pkgs/by-name/bu/bun-unwrapped/update.py b/pkgs/by-name/bu/bun-unwrapped/update.py
deleted file mode 100755
index 3aba7353c2b1..000000000000
--- a/pkgs/by-name/bu/bun-unwrapped/update.py
+++ /dev/null
@@ -1,552 +0,0 @@
-#!/usr/bin/env nix-shell
-#!nix-shell -i python3 -p nix-prefetch-git python3 coreutils
-"""Update Bun's pinned sources and fixed-output hashes."""
-
-from __future__ import annotations
-
-import argparse
-import json
-import os
-import re
-import shlex
-import subprocess
-import tempfile
-from collections.abc import Mapping
-from concurrent.futures import ThreadPoolExecutor
-from dataclasses import dataclass
-from datetime import date
-from pathlib import Path
-from typing import TypedDict, cast
-
-PACKAGE_DIR = Path(__file__).resolve().parent
-NIXPKGS_ROOT = PACKAGE_DIR.parents[3]
-SOURCES_FILE = PACKAGE_DIR / "sources.json"
-
-BUN_REPOSITORY = "https://github.com/oven-sh/bun.git"
-WEBKIT_REPOSITORY = "https://github.com/oven-sh/WebKit.git"
-FAKE_HASH = "sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA="
-
-# Asset names come from Bun's GitHub release.
-BOOTSTRAP_ASSETS: dict[str, str] = {
-    "aarch64-darwin": "bun-darwin-aarch64",
-    "aarch64-linux": "bun-linux-aarch64",
-    "aarch64-linux-musl": "bun-linux-aarch64-musl",
-    "x86_64-linux": "bun-linux-x64-baseline",
-    "x86_64-linux-musl": "bun-linux-x64-musl-baseline",
-}
-
-# package.nix gets meta.platforms from these hashes. Linux installs include
-# both libc variants, so one hash covers glibc and musl.
-NODE_MODULE_TARGETS: dict[str, tuple[str, str]] = {
-    "aarch64-darwin": ("darwin", "arm64"),
-    "aarch64-linux": ("linux", "arm64"),
-    "x86_64-linux": ("linux", "x64"),
-}
-# Mirrors package.nix and emitPackageInstall() calls in upstream codegen.ts.
-NODE_MODULE_DIRS = (".", "packages/bun-error", "src/node-fallbacks")
-
-
-class BootstrapPin(TypedDict):
-    name: str
-    hash: str
-
-
-class DownloadPin(TypedDict):
-    name: str
-    url: str
-    hash: str
-
-
-class WebKitPin(TypedDict):
-    rev: str
-    version: str
-    hash: str
-    sparseCheckout: list[str]
-
-
-class Sources(TypedDict):
-    version: str
-    revision: str
-    sourceHash: str
-    cargoHash: str
-    bootstrapAssets: dict[str, BootstrapPin]
-    nodeModulesHashes: dict[str, str]
-    downloads: list[DownloadPin]
-    webkit: WebKitPin
-
-
-class Arguments(argparse.Namespace):
-    version: str | None = None
-    force: bool = False
-
-
-@dataclass(frozen=True, slots=True)
-class Archive:
-    name: str
-    url: str
-
-
-def print_command(arguments: list[str]) -> None:
-    print("+", shlex.join(arguments), flush=True)
-
-
-def run(
-    arguments: list[str],
-    *,
-    cwd: Path = NIXPKGS_ROOT,
-    env: Mapping[str, str] | None = None,
-) -> None:
-    print_command(arguments)
-    _ = subprocess.run(arguments, cwd=cwd, env=env, check=True)
-
-
-def output(
-    arguments: list[str],
-    *,
-    cwd: Path = NIXPKGS_ROOT,
-    env: Mapping[str, str] | None = None,
-) -> str:
-    print_command(arguments)
-    return subprocess.check_output(arguments, cwd=cwd, env=env, text=True).strip()
-
-
-def json_output(arguments: list[str]) -> dict[str, object]:
-    return cast(dict[str, object], json.loads(output(arguments)))
-
-
-def capture(
-    pattern: str,
-    text: str,
-    source: str | Path,
-    *,
-    flags: int = 0,
-) -> str:
-    match = re.search(pattern, text, flags)
-    if match is None:
-        raise RuntimeError(f"Cannot parse {source}")
-    return match.group(1)
-
-
-def load_sources() -> Sources:
-    return cast(Sources, json.loads(SOURCES_FILE.read_text()))
-
-
-def stable_releases() -> dict[str, str]:
-    lines = output(
-        [
-            "git",
-            "ls-remote",
-            "--tags",
-            "--refs",
-            BUN_REPOSITORY,
-            "refs/tags/bun-v*",
-        ]
-    ).splitlines()
-
-    releases: dict[str, str] = {}
-    for line in lines:
-        revision, reference = line.split("\t", 1)
-        match = re.fullmatch(r"refs/tags/bun-v(\d+\.\d+\.\d+)", reference)
-        if match is not None:
-            releases[match.group(1)] = revision
-    if not releases:
-        raise RuntimeError("No stable Bun releases found")
-    return releases
-
-
-def version_key(version: str) -> tuple[int, int, int]:
-    parts = version.split(".")
-    if len(parts) != 3:
-        raise ValueError(f"Unsupported Bun version: {version}")
-    return int(parts[0]), int(parts[1]), int(parts[2])
-
-
-def prefetch_file(url: str, *, unpack: bool = False) -> tuple[str, Path]:
-    arguments = ["nix", "store", "prefetch-file", "--json"]
-    if unpack:
-        arguments.append("--unpack")
-    arguments.append(url)
-
-    payload = json_output(arguments)
-    hash_value = payload.get("hash")
-    store_path = payload.get("storePath")
-    if not isinstance(hash_value, str) or not isinstance(store_path, str):
-        raise TypeError(f"Invalid prefetch result for {url}")
-    return hash_value, Path(store_path)
-
-
-def prefetch_hashes(archives: list[Archive]) -> dict[Archive, str]:
-    def prefetch(archive: Archive) -> tuple[Archive, str]:
-        hash_value, _ = prefetch_file(archive.url)
-        return archive, hash_value
-
-    with ThreadPoolExecutor(max_workers=4) as executor:
-        return dict(executor.map(prefetch, archives))
-
-
-def resolve_constant(text: str, expression: str, source: Path) -> str:
-    expression = expression.strip()
-    if expression.startswith('"'):
-        value = cast(object, json.loads(expression))
-        if isinstance(value, str):
-            return value
-        raise RuntimeError(f"Expected a string in {source}: {expression}")
-
-    return capture(
-        rf'(?:export\s+)?const\s+{re.escape(expression)}(?:\s*:[^=]+)?\s*=\s*"([^"]+)"',
-        text,
-        source,
-    )
-
-
-def source_archives(source: Path) -> list[Archive]:
-    # This parses Bun's current Dependency and allDeps syntax. Revisit it when
-    # upstream changes archive declarations or dependency ordering.
-    directory = source / "scripts/build/deps"
-    archives_by_symbol: dict[str, Archive] = {}
-
-    for path in sorted(directory.glob("*.ts")):
-        text = path.read_text()
-        if 'kind: "github-archive"' not in text:
-            continue
-        if re.search(r"enabled:\s*cfg\s*=>\s*cfg\.windows\b", text) is not None:
-            continue
-
-        symbol = capture(r"export const (\w+): Dependency", text, path)
-        name = capture(r'name:\s*"([^"]+)"', text, path)
-        repository = capture(r'repo:\s*"([^"]+)"', text, path)
-        commit = capture(r"commit:\s*([^,\n]+)", text, path)
-        revision = resolve_constant(text, commit, path)
-        archives_by_symbol[symbol] = Archive(
-            name,
-            f"https://github.com/{repository}/archive/{revision}.tar.gz",
-        )
-
-    index_path = directory / "index.ts"
-    all_deps = capture(
-        r"export const allDeps:[^=]+?=\s*\[(.*?)\];",
-        index_path.read_text(),
-        index_path,
-        flags=re.DOTALL,
-    )
-    order = [
-        match.group(1)
-        for match in re.finditer(
-            r"^\s*(\w+)\s*,",
-            re.sub(r"//.*", "", all_deps),
-            re.MULTILINE,
-        )
-    ]
-    archives = [
-        archives_by_symbol[name] for name in order if name in archives_by_symbol
-    ]
-
-    pins_path = source / "scripts/build/ci-images/spec.ts"
-    node_version = capture(
-        r'nodejs:\s*\{\s*version:\s*"([^"]+)"',
-        pins_path.read_text(),
-        pins_path,
-    )
-    archives.append(
-        Archive(
-            "nodejs-headers",
-            f"https://nodejs.org/dist/v{node_version}/node-v{node_version}-headers.tar.gz",
-        )
-    )
-    return archives
-
-
-def pin_downloads(
-    archives: list[Archive], hashes: dict[Archive, str]
-) -> list[DownloadPin]:
-    return [
-        {"name": archive.name, "url": archive.url, "hash": hashes[archive]}
-        for archive in archives
-    ]
-
-
-def unstable_version(commit_date: object) -> str:
-    if not isinstance(commit_date, str):
-        raise TypeError("nix-prefetch-git returned no WebKit commit date")
-
-    match = re.fullmatch(r"(\d{4}-\d{2}-\d{2})T.*", commit_date)
-    if match is None:
-        raise ValueError(f"Invalid WebKit commit date: {commit_date}")
-    try:
-        commit_day = date.fromisoformat(match.group(1))
-    except ValueError as error:
-        raise ValueError(f"Invalid WebKit commit date: {commit_date}") from error
-    return f"0-unstable-{commit_day.isoformat()}"
-
-
-def pin_webkit(source: Path, current: WebKitPin, *, force: bool) -> WebKitPin:
-    # Keep sparseCheckout in sources.json. Deriving it needs the full WebKit tree.
-    webkit_path = source / "scripts/build/deps/webkit.ts"
-    revision = capture(
-        r'export const WEBKIT_VERSION = "([^"]+)";',
-        webkit_path.read_text(),
-        webkit_path,
-    )
-    if revision == current["rev"] and not force and "version" in current:
-        return current
-
-    payload = json_output(
-        [
-            "nix-prefetch-git",
-            "--quiet",
-            "--url",
-            WEBKIT_REPOSITORY,
-            "--rev",
-            revision,
-            "--name",
-            "bun-webkit-source",
-            "--sparse-checkout",
-            "\n".join(current["sparseCheckout"]),
-        ]
-    )
-    hash_value = payload.get("hash")
-    if not isinstance(hash_value, str):
-        hash_value = payload.get("sha256")
-    if not isinstance(hash_value, str):
-        raise TypeError("nix-prefetch-git returned no WebKit hash")
-
-    return {
-        "rev": revision,
-        "version": unstable_version(payload.get("date")),
-        "hash": hash_value,
-        "sparseCheckout": current["sparseCheckout"],
-    }
-
-
-def cargo_hash(version: str, source: Path) -> str:
-    expression = f"""
-let
-  pkgs = import (builtins.toPath {json.dumps(str(NIXPKGS_ROOT))}) {{}};
-in
-pkgs.rustPlatform.fetchCargoVendor {{
-  pname = "bun-cargo-deps";
-  version = {json.dumps(version)};
-  src = builtins.storePath {json.dumps(str(source))};
-  hash = {json.dumps(FAKE_HASH)};
-}}
-"""
-    arguments = ["nix", "build", "--impure", "--no-link", "--expr", expression]
-    print_command(arguments)
-    result = subprocess.run(
-        arguments,
-        cwd=NIXPKGS_ROOT,
-        check=False,
-        stdout=subprocess.PIPE,
-        stderr=subprocess.STDOUT,
-        text=True,
-    )
-    match = re.search(r"got:\s+(sha256-[A-Za-z0-9+/=]+)", result.stdout)
-    if match is None:
-        raise RuntimeError(f"Cannot determine Cargo vendor hash:\n{result.stdout}")
-    return match.group(1)
-
-
-def bootstrap_path(version: str, asset: BootstrapPin) -> Path:
-    url = f"https://github.com/oven-sh/bun/releases/download/bun-v{version}/{asset['name']}.zip"
-    expression = f"""
-let
-  pkgs = import (builtins.toPath {json.dumps(str(NIXPKGS_ROOT))}) {{}};
-in
-pkgs.stdenvNoCC.mkDerivation {{
-  pname = "bun-update-bootstrap";
-  version = {json.dumps(version)};
-  src = pkgs.fetchurl {{
-    url = {json.dumps(url)};
-    hash = {json.dumps(asset["hash"])};
-  }};
-  sourceRoot = {json.dumps(asset["name"])};
-  nativeBuildInputs = [ pkgs.unzip ]
-    ++ pkgs.lib.optionals pkgs.stdenv.buildPlatform.isLinux [ pkgs.autoPatchelfHook ];
-  buildInputs = pkgs.lib.optionals pkgs.stdenv.buildPlatform.isLinux [
-    pkgs.openssl pkgs.stdenv.cc.cc.lib
-  ];
-  postFixup = pkgs.lib.optionalString pkgs.stdenv.buildPlatform.isDarwin ''
-    ${{pkgs.lib.getExe' pkgs.cctools "install_name_tool"}} "$out/bin/bun" \
-      -change /usr/lib/libicucore.A.dylib '${{pkgs.lib.getLib pkgs.darwin.ICU}}/lib/libicucore.A.dylib'
-    ${{pkgs.lib.getExe pkgs.rcodesign}} sign --code-signature-flags linker-signed "$out/bin/bun"
-  '';
-  installPhase = ''
-    runHook preInstall
-
-    install -Dm755 bun "$out/bin/bun"
-
-    runHook postInstall
-  '';
-
-  meta.sourceProvenance = [ pkgs.lib.sourceTypes.binaryNativeCode ];
-}}
-"""
-    return Path(
-        output(
-            [
-                "nix",
-                "build",
-                "--impure",
-                "--no-link",
-                "--print-out-paths",
-                "--expr",
-                expression,
-            ]
-        )
-    )
-
-
-def node_modules_hashes(source: Path, bootstrap: Path) -> dict[str, str]:
-    hashes: dict[str, str] = {}
-
-    with tempfile.TemporaryDirectory(prefix="bun-update-") as temporary_dir:
-        temporary = Path(temporary_dir)
-        for platform, (operating_system, cpu) in NODE_MODULE_TARGETS.items():
-            package_source = temporary / platform
-            run(["cp", "-R", "--reflink=auto", str(source), str(package_source)])
-            run(["chmod", "-R", "u+w", str(package_source)])
-
-            home = temporary / f"home-{platform}"
-            cache = temporary / f"cache-{platform}"
-            home.mkdir()
-            cache.mkdir()
-            environment = os.environ.copy()
-            environment.update(
-                {
-                    "BUN_INSTALL_CACHE_DIR": str(cache),
-                    "HOME": str(home),
-                }
-            )
-
-            for directory in NODE_MODULE_DIRS:
-                run(
-                    [
-                        str(bootstrap / "bin/bun"),
-                        "install",
-                        "--frozen-lockfile",
-                        f"--os={operating_system}",
-                        f"--cpu={cpu}",
-                    ],
-                    cwd=package_source / directory,
-                    env=environment,
-                )
-
-            result = temporary / f"node-modules-{platform}"
-            result.mkdir()
-            run(
-                [
-                    "cp",
-                    "-R",
-                    "--parents",
-                    "node_modules",
-                    "packages/bun-error/node_modules",
-                    "src/node-fallbacks/node_modules",
-                    str(result),
-                ],
-                cwd=package_source,
-            )
-            hashes[platform] = output(["nix", "hash", "path", str(result)])
-
-    return hashes
-
-
-def save_sources(sources: Sources) -> None:
-    content = json.dumps(sources, indent=2) + "\n"
-    temporary_path: Path | None = None
-    try:
-        with tempfile.NamedTemporaryFile(
-            mode="w",
-            dir=SOURCES_FILE.parent,
-            prefix=f".{SOURCES_FILE.name}.",
-            delete=False,
-        ) as temporary:
-            temporary_path = Path(temporary.name)
-            _ = temporary.write(content)
-        _ = temporary_path.replace(SOURCES_FILE)
-    except Exception:
-        if temporary_path is not None:
-            temporary_path.unlink(missing_ok=True)
-        raise
-
-
-def parse_arguments() -> Arguments:
-    parser = argparse.ArgumentParser()
-    _ = parser.add_argument("--version", help="Update to this stable Bun version")
-    _ = parser.add_argument(
-        "--force",
-        action="store_true",
-        help="Regenerate hashes when the version is unchanged",
-    )
-    return parser.parse_args(namespace=Arguments())
-
-
-def main() -> None:
-    arguments = parse_arguments()
-    current = load_sources()
-    releases = stable_releases()
-    version = arguments.version or max(releases, key=version_key)
-
-    revision = releases.get(version)
-    if revision is None:
-        raise RuntimeError(f"Bun release bun-v{version} does not exist")
-    if version == current["version"] and not arguments.force:
-        print(f"Bun {version} is already up to date")
-        return
-
-    source_hash, source = prefetch_file(
-        f"https://github.com/oven-sh/bun/archive/{revision}.tar.gz",
-        unpack=True,
-    )
-    downloads = source_archives(source)
-    bootstrap_downloads = {
-        platform: Archive(
-            platform,
-            f"https://github.com/oven-sh/bun/releases/download/bun-v{version}/{name}.zip",
-        )
-        for platform, name in BOOTSTRAP_ASSETS.items()
-    }
-    hashes = prefetch_hashes(downloads + list(bootstrap_downloads.values()))
-
-    bootstrap_assets: dict[str, BootstrapPin] = {}
-    for platform, name in BOOTSTRAP_ASSETS.items():
-        bootstrap_assets[platform] = {
-            "name": name,
-            "hash": hashes[bootstrap_downloads[platform]],
-        }
-
-    webkit = pin_webkit(source, current["webkit"], force=arguments.force)
-    cargo_vendor_hash = cargo_hash(version, source)
-    bootstrap_platform = output(
-        [
-            "nix",
-            "eval",
-            "--impure",
-            "--raw",
-            "--expr",
-            f"""
-let
-  pkgs = import (builtins.toPath {json.dumps(str(NIXPKGS_ROOT))}) {{}};
-in
-pkgs.stdenv.buildPlatform.system
-+ pkgs.lib.optionalString pkgs.stdenv.buildPlatform.isMusl "-musl"
-""",
-        ]
-    )
-    bootstrap = bootstrap_path(version, bootstrap_assets[bootstrap_platform])
-
-    updated: Sources = {
-        "version": version,
-        "revision": revision,
-        "sourceHash": source_hash,
-        "cargoHash": cargo_vendor_hash,
-        "bootstrapAssets": bootstrap_assets,
-        "nodeModulesHashes": node_modules_hashes(source, bootstrap),
-        "downloads": pin_downloads(downloads, hashes),
-        "webkit": webkit,
-    }
-    save_sources(updated)
-    print(f"Updated {SOURCES_FILE.relative_to(NIXPKGS_ROOT)}")
-
-
-if __name__ == "__main__":
-    main()
