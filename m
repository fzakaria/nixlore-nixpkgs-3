From: "9bingyin" <realbingyin@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/16] bun: 1.4.0 -> 1.4.2, simplify Nix-specific patches
Date: Sat, 22 Aug 2026 12:53:47 +0000
Message-ID: <555390.patch.03dafa936595@nixpkgs.nixlore.dev>
In-Reply-To: <555390@nixpkgs.nixlore.dev>
References: <555390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555390/commits/03dafa936595d760ba5d5cc263c0a6eb1b18bf9c
X-GitHub-Login: 9bingyin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260822125347.zMScImwJCLC83b6k6xx0_kMXX9XFOj33piz5GgETBwI@z>

Update pinned sources to 1.4.2. Move compiler and linker flags out of
the patches into NIX_CFLAGS_COMPILE and NIX_LDFLAGS, which removes the
need for fix-darwin-standalone-segment-order.patch. Restore the
upstream jsc target with readline and libedit on Darwin. Regenerate
both patches with git against the pinned source. update.py now runs on
the current platform, and the package follows the default llvmPackages.

Assisted-by: pi (Muse Spark 1.3)
---
 .../build-webkit-from-source.patch            | 32 +---------
 .../fix-darwin-standalone-segment-order.patch | 14 -----
 pkgs/by-name/bu/bun-unwrapped/package.nix     | 62 +++++++++++++------
 pkgs/by-name/bu/bun-unwrapped/sources.json    | 36 +++++------
 .../support-nix-build-environment.patch       | 46 +++-----------
 pkgs/by-name/bu/bun-unwrapped/update.py       | 29 +++++----
 6 files changed, 90 insertions(+), 129 deletions(-)
 delete mode 100644 pkgs/by-name/bu/bun-unwrapped/fix-darwin-standalone-segment-order.patch

diff --git a/pkgs/by-name/bu/bun-unwrapped/build-webkit-from-source.patch b/pkgs/by-name/bu/bun-unwrapped/build-webkit-from-source.patch
index 1e38e8dde787..70a7e0c0c509 100644
--- a/pkgs/by-name/bu/bun-unwrapped/build-webkit-from-source.patch
+++ b/pkgs/by-name/bu/bun-unwrapped/build-webkit-from-source.patch
@@ -1,25 +1,8 @@
 diff --git a/scripts/build/deps/webkit.ts b/scripts/build/deps/webkit.ts
-index 9182233..dd8aaa4 100644
+index 7e8ddecc..0aec2a7b 100644
 --- a/scripts/build/deps/webkit.ts
 +++ b/scripts/build/deps/webkit.ts
-@@ -226,7 +226,7 @@ export const webkit: Dependency = {
-       return { kind: "none" };
-     }
-
--    // Local: nested cmake, target=jsc.
-+    // Local: nested cmake, build only the static libraries Bun links.
-     //
-     // CMAKE_C_FLAGS/CMAKE_CXX_FLAGS: overrides the global dep flags source.ts
-     // would otherwise pass — WebKit's cmake sets its own -O/-g/sanitizer
-@@ -242,6 +242,7 @@ export const webkit: Dependency = {
-     // (macOS: Homebrew headers + system libs; Linux: libicu-dev) — cmake
-     // auto-detects.
-     const optFlags: string[] = computeCpuTargetFlags(cfg);
-+    optFlags.push(`-ffile-prefix-map=${webkitSrcDir(cfg)}/Source=vendor/WebKit/Source`);
-     // -fno-pic: match bun's own C++ (flags.ts) so JSC/WTF const-pointer
-     // tables land in .rodata instead of .data.rel.ro. We link -no-pie, so
-     // PIC codegen here is pure overhead (GOT indirections + ~550 KB of
-@@ -286,6 +287,16 @@ export const webkit: Dependency = {
+@@ -286,6 +286,16 @@ export const webkit: Dependency = {
        cxxOptFlagStr += ` -nostdlibinc -isystem ${join(inc, "c++", "v1")} -isystem ${inc}`;
      }
      const args: Record<string, string> = {
@@ -36,7 +19,7 @@ index 9182233..dd8aaa4 100644
        CMAKE_C_FLAGS: optFlagStr,
        CMAKE_CXX_FLAGS: cxxOptFlagStr,
        ...(cfg.abi === "android"
-@@ -328,6 +339,7 @@ export const webkit: Dependency = {
+@@ -328,6 +338,7 @@ export const webkit: Dependency = {
        ENABLE_STATIC_JSC: "ON",
        USE_THIN_ARCHIVES: "OFF",
        ENABLE_FTL_JIT: "ON",
@@ -44,12 +27,3 @@ index 9182233..dd8aaa4 100644
        CMAKE_EXPORT_COMPILE_COMMANDS: "ON",
        USE_BUN_JSC_ADDITIONS: "ON",
        USE_BUN_EVENT_LOOP: "ON",
-@@ -342,7 +354,7 @@ export const webkit: Dependency = {
-
-     const spec: NestedCmakeBuild = {
-       kind: "nested-cmake",
--      targets: ["jsc"],
-+      targets: ["JavaScriptCore", "WTF", "bmalloc"],
-       args,
-       // Release local WebKit keeps debug info so JSC crashes symbolicate.
-       // LTO stays plain Release (debug info + LTO bloats significantly).
diff --git a/pkgs/by-name/bu/bun-unwrapped/fix-darwin-standalone-segment-order.patch b/pkgs/by-name/bu/bun-unwrapped/fix-darwin-standalone-segment-order.patch
deleted file mode 100644
index e32bdf5e7e60..000000000000
--- a/pkgs/by-name/bu/bun-unwrapped/fix-darwin-standalone-segment-order.patch
+++ /dev/null
@@ -1,14 +0,0 @@
-diff --git a/scripts/build/flags.ts b/scripts/build/flags.ts
---- a/scripts/build/flags.ts
-+++ b/scripts/build/flags.ts
-@@ -1067,8 +1067,8 @@ export const linkerFlags: BuildFlag[] = [
-     // holds a single 8-byte JSC::SourceProfiler hook and is only meaningful
-     // as a dyld-shared-cache page-grouping hint, which executables don't use.
-     flag: "-Wl,-rename_segment,__DATA_DIRTY,__DATA",
--    when: c => c.darwin && c.crossTarget !== undefined,
--    desc: "macOS cross-link: keep __BUN as the last content segment so `bun build --compile` can grow it",
-+    when: c => c.darwin,
-+    desc: "macOS: keep __BUN as the last content segment so `bun build --compile` can grow it",
-   },
-   {
-     // Identical-code folding, on top of -dead_strip: dead_strip removes
diff --git a/pkgs/by-name/bu/bun-unwrapped/package.nix b/pkgs/by-name/bu/bun-unwrapped/package.nix
index cc58b20f31f3..f62acb225812 100644
--- a/pkgs/by-name/bu/bun-unwrapped/package.nix
+++ b/pkgs/by-name/bu/bun-unwrapped/package.nix
@@ -3,6 +3,7 @@
   stdenv,
   stdenvNoCC,
   runCommand,
+  symlinkJoin,
   fetchFromGitHub,
   fetchgit,
   fetchurl,
@@ -29,10 +30,12 @@
   rustc,
   cargo,
   rustPlatform,
-  llvmPackages_21,
+  llvmPackages,
   openssl,
   icu,
+  libedit,
   libxml2,
+  readline,
   sqlite,
   cctools,
   darwin,
@@ -57,6 +60,17 @@ let
     inherit (sources) webkit;
   };
 
+  # Bun's toolchain override searches one bin directory. Keep Nix's Clang
+  # wrapper while supplying the remaining LLVM tools from their separate outputs.
+  llvmToolchain = symlinkJoin {
+    name = "bun-llvm-toolchain";
+    paths = [
+      llvmPackages.clang
+      llvmPackages.llvm
+      llvmPackages.lld
+    ];
+  };
+
   bootstrapAsset =
     bootstrapAssets.${platformKey} or (throw "Unsupported Bun bootstrap platform: ${platformKey}");
 
@@ -198,19 +212,13 @@ stdenv.mkDerivation {
   __structuredAttrs = true;
 
   patches = [
-    # Keep dependency installation offline and expose Nix-specific ABI,
-    # toolchain, and runtime search path settings to Bun's build script.
+    # Keep dependency installation offline and adapt ABI and toolchain settings.
     ./support-nix-build-environment.patch
 
     # Build only the WebKit libraries linked into Bun from the pinned source.
     ./build-webkit-from-source.patch
-
-    # Keep the standalone graph segment last when linking natively on Darwin.
-    # https://github.com/oven-sh/bun/issues/40107
-    ./fix-darwin-standalone-segment-order.patch
   ];
 
-  # Recheck this pin when Bun changes its required LLVM version.
   nativeBuildInputs = [
     bootstrap
     installShellFiles
@@ -231,9 +239,9 @@ stdenv.mkDerivation {
     unzip
     nasm
     which
-    llvmPackages_21.clang
-    llvmPackages_21.llvm
-    llvmPackages_21.lld
+    llvmPackages.clang
+    llvmPackages.llvm
+    llvmPackages.lld
     rustc
     cargo
   ]
@@ -252,6 +260,10 @@ stdenv.mkDerivation {
   ++ lib.optionals isDarwin [
     darwin.ICU
     (lib.getDev sqlite)
+    # The upstream jsc target assumes Darwin provides Readline headers and
+    # links libedit. The Nix Apple SDK removes both, so provide them here.
+    (lib.getDev readline)
+    (lib.getLib libedit)
   ];
 
   # Executables produced by `bun build --compile` link against ICU. Propagate
@@ -262,7 +274,7 @@ stdenv.mkDerivation {
   dontConfigure = true;
 
   # patchelf breaks executables produced by `bun build --compile`. The Nix
-  # compiler wrapper sets the interpreter, and Bun's build sets the RPATH.
+  # compiler wrapper sets the interpreter and RPATH.
   dontPatchELF = isLinux;
 
   # Bun controls _FORTIFY_SOURCE in its own build flags.
@@ -270,11 +282,24 @@ stdenv.mkDerivation {
 
   env = {
     GIT_SHA = revision;
-    BUN_NIX_RPATH = lib.optionalString isLinux (
-      lib.makeLibraryPath [
-        stdenv.cc.cc
-        icu
+    # -gz=zlib: Nix LLVM 21 has no zstd debug compression support.
+    # -ffile-prefix-map: keep WebKit source paths out of the executable.
+    NIX_CFLAGS_COMPILE = lib.concatStringsSep " " [
+      "-gz=zlib"
+      "-ffile-prefix-map=${webkitSource}/Source=vendor/WebKit/Source"
+    ];
+    NIX_LDFLAGS = lib.concatStringsSep " " (
+      lib.optionals isLinux [
+        "--disable-new-dtags"
+        "-rpath"
+        (lib.makeLibraryPath [
+          stdenv.cc.cc
+          icu
+        ])
       ]
+      # Keep __BUN last so standalone executables can grow their module graph.
+      # https://github.com/oven-sh/bun/issues/40107
+      ++ lib.optionals isDarwin [ "-rename_segment __DATA_DIRTY __DATA" ]
     );
     BUN_WEBKIT_PATH = webkitSource;
     BUN_NIX_ABI = lib.optionalString isLinux (if isMusl then "musl" else "gnu");
@@ -284,10 +309,7 @@ stdenv.mkDerivation {
     # Upstream uses nightly-only Rust compiler options.
     RUSTC_BOOTSTRAP = 1;
     BUN_BUILD_PREFETCH_DIR = buildPrefetch;
-    CC = lib.getExe llvmPackages_21.clang;
-    CXX = lib.getExe' llvmPackages_21.clang "clang++";
-    AR = lib.getExe' llvmPackages_21.llvm "llvm-ar";
-    RANLIB = lib.getExe' llvmPackages_21.llvm "llvm-ranlib";
+    BUN_TOOLCHAIN_LLVM = llvmToolchain;
   };
 
   preBuild = ''
diff --git a/pkgs/by-name/bu/bun-unwrapped/sources.json b/pkgs/by-name/bu/bun-unwrapped/sources.json
index 2374b2ca6ed0..997d5439ec7f 100644
--- a/pkgs/by-name/bu/bun-unwrapped/sources.json
+++ b/pkgs/by-name/bu/bun-unwrapped/sources.json
@@ -1,34 +1,34 @@
 {
-  "version": "1.4.0",
-  "revision": "34cbb9a40b4bd1bd767d134a7065e66c2432a676",
-  "sourceHash": "sha256-2QSQwXhJDb7HQy/WuYgyWOzyS+Ic1V4VgmIE+xlcaL0=",
-  "cargoHash": "sha256-76wxJIJpq2sqDaE9+IH/oBwvt+iXCgG/g8BxEXhx0Hk=",
+  "version": "1.4.2",
+  "revision": "744846f844374847c902b5e7fd59b4342a51ef99",
+  "sourceHash": "sha256-N+4Dcac5aUmL+SMvCrMl3NRBvx0F/uFc7Ip3tRvoy6w=",
+  "cargoHash": "sha256-Q4oN80cRJrZwh90sR+Ajo6F2z70uf6BWt+hZSDcWEqY=",
   "bootstrapAssets": {
     "aarch64-darwin": {
       "name": "bun-darwin-aarch64",
-      "hash": "sha256-xmnpf2Fk4cluBwF0jbmN+ndJKQjL2DlMdVcTSnNd44E="
+      "hash": "sha256-kJh6OhbX21VtiGrD1VHnttPt8KHPQ6yu1iLoZ2vh0S8="
     },
     "aarch64-linux": {
       "name": "bun-linux-aarch64",
-      "hash": "sha256-SxozLuhhmD65O8/m93D/+U4+MbLDiL2uo8jtNeWO7Q4="
+      "hash": "sha256-VDKLvC2cjgyfiSxUTWbFeoO4QTnjSQnl7oF1jxrI/ac="
     },
     "aarch64-linux-musl": {
       "name": "bun-linux-aarch64-musl",
-      "hash": "sha256-V2MAzjP/Fv/NRVvxeMLwlfnfhFxsw9AoS6HJbKDoBHM="
+      "hash": "sha256-cXYLbI6jBiO4GkkHy4FdSOLqJm8uc+dRU0pEoGB5UN8="
     },
     "x86_64-linux": {
       "name": "bun-linux-x64-baseline",
-      "hash": "sha256-GE+0WV8NQBohfPfHjBvEMLqDMU2reouUgFurv3+nCX8="
+      "hash": "sha256-xngEDxT+BEDrg503y9DOTAUaMtpygGrJfeamqra/co8="
     },
     "x86_64-linux-musl": {
       "name": "bun-linux-x64-musl-baseline",
-      "hash": "sha256-YYxLwflLAjN+4hAAPAt8Bm8RVIqM3FEJ3xDbBD3EfKI="
+      "hash": "sha256-duHbhOmPIveN4Kh+MJv7vyl3MoR/lyDbNnUGRshcjBg="
     }
   },
   "nodeModulesHashes": {
-    "aarch64-darwin": "sha256-v9ytVeJXM/WD2haOZARyacH/SoHRMYGngkbaLbTv0Ec=",
-    "aarch64-linux": "sha256-6GuDQhc6OUMj2+ARxDkOYvpnLl9XgEVwhsphLwl+oKw=",
-    "x86_64-linux": "sha256-BhtxdGlzP6J/3R0NlGe107dPrEHz9EcEzzGOe1rqOy8="
+    "aarch64-darwin": "sha256-MgFDUaLABE8tHha+eygb06WGBOJPujqVwWTK/U1XECc=",
+    "aarch64-linux": "sha256-lrs/up/xPZY0LR0/eCVWbJe0Q87GPTGx28OXS4+6Hbo=",
+    "x86_64-linux": "sha256-zRkE+ju7f1wbUO+nc4Sh3hatSAVPok6S8UueI74EdIc="
   },
   "downloads": [
     {
@@ -113,8 +113,8 @@
     },
     {
       "name": "mimalloc",
-      "url": "https://github.com/oven-sh/mimalloc/archive/6a14aee24315e503fa295a1fa90fe8b24ad91774.tar.gz",
-      "hash": "sha256-D5q+An/kqplDwt81IwQ8aunrTIJB/rwAkbb1NyItJtg="
+      "url": "https://github.com/oven-sh/mimalloc/archive/6a64e1ba7f5b2130d4efccb67ec87fd0003f0f6a.tar.gz",
+      "hash": "sha256-82NDQWrYI9/MphvRitS7fw2IFKt34P1e8Wn0qc3euLg="
     },
     {
       "name": "tinycc",
@@ -123,8 +123,8 @@
     },
     {
       "name": "boringssl",
-      "url": "https://github.com/oven-sh/boringssl/archive/2288897e2e716330490893d226b4f079f9da9e0c.tar.gz",
-      "hash": "sha256-bHqvDZn/NUdchnikNUP5TVX2jUlWxLc84BQX/DWM7+c="
+      "url": "https://github.com/oven-sh/boringssl/archive/41bf9b59c2ebf277a7aa427e1ecad5cc80dd4d4f.tar.gz",
+      "hash": "sha256-pQKNVHXx6vCteFwYZmszACepIxIdYBEp9KYee/yJod0="
     },
     {
       "name": "lsquic",
@@ -138,8 +138,8 @@
     }
   ],
   "webkit": {
-    "rev": "0f966e81b78c84bb23213e391bc679c4ef83e56b",
-    "hash": "sha256-SoW16cPTTHicOdnSpO+hWXeGNg7/3FmecILrJIcBPkU=",
+    "rev": "2e2aa2290fac856d6f451ceacb58f7f5b44dd057",
+    "hash": "sha256-6H33n41YBi0w2sPJbO6zYjxW3VtIyRMR/3zjyGlFDOA=",
     "sparseCheckout": [
       "Configurations",
       "Source/cmake",
diff --git a/pkgs/by-name/bu/bun-unwrapped/support-nix-build-environment.patch b/pkgs/by-name/bu/bun-unwrapped/support-nix-build-environment.patch
index 1d97d2a54266..8c2147aa86cb 100644
--- a/pkgs/by-name/bu/bun-unwrapped/support-nix-build-environment.patch
+++ b/pkgs/by-name/bu/bun-unwrapped/support-nix-build-environment.patch
@@ -1,8 +1,8 @@
 diff --git a/scripts/build/codegen.ts b/scripts/build/codegen.ts
-index 7aa6c22..8a72591 100644
+index 36566f1e..4051819d 100644
 --- a/scripts/build/codegen.ts
 +++ b/scripts/build/codegen.ts
-@@ -150,7 +150,7 @@ export function registerCodegenRules(n: Ninja, cfg: Config): void {
+@@ -160,7 +160,7 @@ export function registerCodegenRules(n: Ninja, cfg: Config): void {
    n.rule("bun_install", {
      command: hostWin
        ? `cmd /c "cd /d $dir && ${bun} install --frozen-lockfile && ${touch} $stamp"`
@@ -12,10 +12,10 @@ index 7aa6c22..8a72591 100644
      restat: true,
      // bun install can be memory-hungry and grabs a lockfile; serialize.
 diff --git a/scripts/build/config.ts b/scripts/build/config.ts
-index 5a20204..01dd8ed 100644
+index 671839b7..01ba2c76 100644
 --- a/scripts/build/config.ts
 +++ b/scripts/build/config.ts
-@@ -529,6 +529,8 @@ export function detectHost(): Host {
+@@ -523,6 +523,8 @@ export function detectHost(): Host {
   * so it must be requested explicitly via --abi=android.
   */
  export function detectLinuxAbi(): Abi {
@@ -25,26 +25,10 @@ index 5a20204..01dd8ed 100644
  }
 
 diff --git a/scripts/build/flags.ts b/scripts/build/flags.ts
-index 184aa86..da96824 100644
+index 0b377562..e5b93471 100644
 --- a/scripts/build/flags.ts
 +++ b/scripts/build/flags.ts
-@@ -300,12 +300,12 @@ export const globalFlags: Flag[] = [
-   {
-     // Nix LLVM doesn't support zstd — but we target standard distros.
-     // Nix users can override via profile if needed.
--    flag: ["-g3", "-gz=zstd"],
-+    flag: ["-g3", "-gz=zlib"],
-     when: c => c.unix && c.debug,
--    desc: "Full debug info, zstd-compressed",
-+    desc: "Full debug info, zlib-compressed",
-   },
-   {
--    flag: ["-g", "-gz=zstd"],
-+    flag: ["-g", "-gz=zlib"],
-     when: c => c.unix && c.release && !c.lto,
-     desc: "Full debug info (types and variables) where no LTO link has to carry it: local release, asan, the non-LTO CI lanes",
-   },
-@@ -1085,14 +1085,6 @@ export const linkerFlags: Flag[] = [
+@@ -1086,14 +1086,6 @@ export const linkerFlags: Flag[] = [
      when: c => c.darwin && c.crossTarget !== undefined && c.release,
      desc: "macOS cross-link: fold identical address-insignificant functions",
    },
@@ -59,23 +43,11 @@ index 184aa86..da96824 100644
    {
      // Cross-link from a non-darwin host: same pattern as Android/FreeBSD —
      // target triple + explicit linker. -isysroot is added by the deployment-
-@@ -1767,6 +1759,11 @@ export function computeFlags(cfg: Config): ComputedFlags {
-     stripflags.push(...resolveFlagValue(f.flag, cfg));
-   }
-
-+  const nixRpath = process.env.BUN_NIX_RPATH;
-+  if (nixRpath) {
-+    ldflags.push("-Wl,--disable-new-dtags", "-Wl,-rpath," + nixRpath);
-+  }
-+
-   return { cflags, cxxflags, defines: defs, ldflags, stripflags };
- }
-
 diff --git a/scripts/build/rust.ts b/scripts/build/rust.ts
-index 5b7872b..2308113 100644
+index 5e4fa5c5..ee324357 100644
 --- a/scripts/build/rust.ts
 +++ b/scripts/build/rust.ts
-@@ -414,14 +414,9 @@ export function cargoBuildInvocation(cfg: Config): CargoInvocation {
+@@ -333,14 +333,9 @@ export function cargoBuildInvocation(cfg: Config): CargoInvocation {
      profile.name,
      "--locked",
    ];
@@ -91,7 +63,7 @@ index 5b7872b..2308113 100644
      // asan:    prebuilt std is uninstrumented; rebuilding applies
      //          `-Zsanitizer=address` so OOB/UAF inside Vec/String/HashMap are
      //          visible instead of stopping at the std boundary.
-@@ -438,7 +433,7 @@ export function cargoBuildInvocation(cfg: Config): CargoInvocation {
+@@ -357,7 +352,7 @@ export function cargoBuildInvocation(cfg: Config): CargoInvocation {
 
    // ─── rustflags ───
    // CARGO_ENCODED_RUSTFLAGS: U+001F-separated so multi-arg flags survive.
diff --git a/pkgs/by-name/bu/bun-unwrapped/update.py b/pkgs/by-name/bu/bun-unwrapped/update.py
index e39cbba1feaf..a2853367f2c9 100755
--- a/pkgs/by-name/bu/bun-unwrapped/update.py
+++ b/pkgs/by-name/bu/bun-unwrapped/update.py
@@ -1,5 +1,5 @@
 #!/usr/bin/env nix-shell
-#!nix-shell -i python3 -p nix-prefetch-git python3
+#!nix-shell -i python3 -p nix-prefetch-git python3 coreutils
 """Update Bun's pinned sources and fixed-output hashes."""
 
 from __future__ import annotations
@@ -203,7 +203,7 @@ def validate_llvm_version(source: Path) -> None:
     )
     if not version.startswith("21.1."):
         raise RuntimeError(
-            f"Bun requires LLVM {version}; update llvmPackages_21 before updating"
+            f"Bun requires LLVM {version}; update the llvmPackages assertion before updating"
         )
 
 
@@ -308,9 +308,7 @@ def pin_webkit(source: Path, current: WebKitPin, *, force: bool) -> WebKitPin:
 def cargo_hash(version: str, source: Path) -> str:
     expression = f"""
 let
-  pkgs = import (builtins.toPath {json.dumps(str(NIXPKGS_ROOT))}) {{
-    system = "x86_64-linux";
-  }};
+  pkgs = import (builtins.toPath {json.dumps(str(NIXPKGS_ROOT))}) {{}};
 in
 pkgs.rustPlatform.fetchCargoVendor {{
   pname = "bun-cargo-deps";
@@ -339,9 +337,7 @@ def bootstrap_path(version: str, asset: BootstrapPin) -> Path:
     url = f"https://github.com/oven-sh/bun/releases/download/bun-v{version}/{asset['name']}.zip"
     expression = f"""
 let
-  pkgs = import (builtins.toPath {json.dumps(str(NIXPKGS_ROOT))}) {{
-    system = "x86_64-linux";
-  }};
+  pkgs = import (builtins.toPath {json.dumps(str(NIXPKGS_ROOT))}) {{}};
 in
 pkgs.stdenvNoCC.mkDerivation {{
   pname = "bun-update-bootstrap";
@@ -351,8 +347,16 @@ pkgs.stdenvNoCC.mkDerivation {{
     hash = {json.dumps(asset["hash"])};
   }};
   sourceRoot = {json.dumps(asset["name"])};
-  nativeBuildInputs = [ pkgs.unzip pkgs.autoPatchelfHook ];
-  buildInputs = [ pkgs.openssl pkgs.stdenv.cc.cc.lib ];
+  nativeBuildInputs = [ pkgs.unzip ]
+    ++ pkgs.lib.optionals pkgs.stdenv.isLinux [ pkgs.autoPatchelfHook ];
+  buildInputs = pkgs.lib.optionals pkgs.stdenv.isLinux [
+    pkgs.openssl pkgs.stdenv.cc.cc.lib
+  ];
+  postFixup = pkgs.lib.optionalString pkgs.stdenv.isDarwin ''
+    ${{pkgs.lib.getExe' pkgs.cctools "install_name_tool"}} "$out/bin/bun" \
+      -change /usr/lib/libicucore.A.dylib '${{pkgs.lib.getLib pkgs.darwin.ICU}}/lib/libicucore.A.dylib'
+    ${{pkgs.lib.getExe pkgs.rcodesign}} sign --code-signature-flags linker-signed "$out/bin/bun"
+  '';
   installPhase = ''
     install -Dm755 bun "$out/bin/bun"
   '';
@@ -495,7 +499,10 @@ def main() -> None:
 
     webkit = pin_webkit(source, current["webkit"], force=arguments.force)
     cargo = cargo_hash(version, source)
-    bootstrap = bootstrap_path(version, bootstrap_assets["x86_64-linux"])
+    system = output(
+        ["nix", "eval", "--impure", "--raw", "--expr", "builtins.currentSystem"]
+    )
+    bootstrap = bootstrap_path(version, bootstrap_assets[system])
 
     updated: Sources = {
         "version": version,
