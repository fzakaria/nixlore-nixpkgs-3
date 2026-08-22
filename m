From: "9bingyin" <realbingyin@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/16] bun: 1.4.2 -> 1.4.3
Date: Sat, 22 Aug 2026 12:53:50 +0000
Message-ID: <555390.patch.deb18a62854d@nixpkgs.nixlore.dev>
In-Reply-To: <555390@nixpkgs.nixlore.dev>
References: <555390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555390/commits/deb18a62854deeb2211df9bae5a278436e3e6533
X-GitHub-Login: 9bingyin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260822125350.pmP4YG43X_yWmSdvhmnTvLrJrs6VNzYysZH8ghifJV8@z>

Supply standard-library sources and vendor dependencies for Bun's new
Rust build graph. Adapt type reflection for Rust 1.99.

Disable WebKit PCH on Darwin with Clang 21. Disable whole-program vtable
optimization for non-LTO WebKit. Add upstream Rust and offline runtime
tests.

https://bun.com/blog/bun-v1.4.3

Assisted-by: pi (GPT-6.1 Sol)
---
 pkgs/by-name/bu/bun-unwrapped/package.nix     |  84 +++++++---
 .../bu/bun-unwrapped/rust-1.99-compat.patch   |  85 ++++++++++
 pkgs/by-name/bu/bun-unwrapped/sources.json    |  70 ++++----
 .../support-nix-build-environment.patch       |  63 ++-----
 pkgs/by-name/bu/bun-unwrapped/tests.nix       | 137 +++++++++++++++
 pkgs/by-name/bu/bun-unwrapped/update.py       |  19 ++-
 .../bu/bun-unwrapped/use-nix-webkit.patch     |   8 +-
 pkgs/by-name/bu/bun-unwrapped/webkit.nix      | 158 ++++++++++++++++++
 .../bu/bun-unwrapped/webkit/package.nix       | 154 -----------------
 pkgs/by-name/bu/bun/package.nix               |  14 +-
 10 files changed, 515 insertions(+), 277 deletions(-)
 create mode 100644 pkgs/by-name/bu/bun-unwrapped/rust-1.99-compat.patch
 create mode 100644 pkgs/by-name/bu/bun-unwrapped/tests.nix
 create mode 100644 pkgs/by-name/bu/bun-unwrapped/webkit.nix
 delete mode 100644 pkgs/by-name/bu/bun-unwrapped/webkit/package.nix

diff --git a/pkgs/by-name/bu/bun-unwrapped/package.nix b/pkgs/by-name/bu/bun-unwrapped/package.nix
index 534c06b965af..f7b74cc6d91b 100644
--- a/pkgs/by-name/bu/bun-unwrapped/package.nix
+++ b/pkgs/by-name/bu/bun-unwrapped/package.nix
@@ -4,6 +4,7 @@
   buildPackages,
   pkgsBuildBuild,
   callPackage,
+  callPackages,
   runCommand,
   symlinkJoin,
   fetchFromGitHub,
@@ -15,8 +16,6 @@
   perl,
   gitMinimal,
   nasm,
-  rustc,
-  cargo,
   rustPlatform,
   llvmPackages,
   icu,
@@ -24,12 +23,14 @@
   cctools,
   darwin,
   rcodesign,
-  bun-webkit ? callPackage ./webkit/package.nix {
+  bun-webkit ? callPackage ./webkit.nix {
     inherit llvmPackages;
   },
 }:
 
 let
+  inherit (buildPackages) rustc cargo;
+  rustLibSrc = buildPackages.rustPlatform.rustLibSrc;
   sources = lib.importJSON ./sources.json;
   inherit (sources)
     bootstrapAssets
@@ -42,10 +43,21 @@ let
   inherit (hostPlatform) isDarwin isLinux isMusl;
   isCross = buildPlatform != hostPlatform;
   bootstrapPlatformKey = buildPlatform.system + lib.optionalString buildPlatform.isMusl "-musl";
-  hostClang = pkgsBuildBuild.llvmPackages.clang;
+  buildClang = pkgsBuildBuild.llvmPackages.clang;
+
+  # Bun rebuilds std as part of its Rust dependency graph.
+  rustSysroot = buildPackages.symlinkJoin {
+    name = "bun-rust-sysroot-${rustc.version}";
+    paths = [ rustc.unwrapped ];
+    postBuild = ''
+      mkdir -p "$out/lib/rustlib/src/rust"
+      ln -s ${rustLibSrc} "$out/lib/rustlib/src/rust/library"
+    '';
+  };
+  rustcWithLibSrc = rustc.override { sysroot = rustSysroot; };
 
-  # Bun checks the LLVM major in scripts/build/tools.ts. Review llvmPackages when
-  # it changes. The override accepts one bin directory, so join the LLVM outputs.
+  # BUN_TOOLCHAIN_LLVM accepts one bin directory and bypasses the version pin.
+  # Rust bitcode still requires clang and rustc to use the same LLVM major.
   llvmToolchain = symlinkJoin {
     name = "bun-llvm-toolchain";
     paths = [
@@ -65,15 +77,6 @@ let
     nodeModulesHashes.${buildPlatform.system}
       or (throw "Unsupported Bun node_modules platform: ${buildPlatform.system}");
 
-  # macOS libicucore lacks _ubrk_clone. Use Nix ICU until Bun stops needing it.
-  fixDarwinBinary =
-    binary:
-    lib.optionalString isDarwin ''
-      '${lib.getExe' cctools "${cctools.targetPrefix}install_name_tool"}' "${binary}" \
-        -change /usr/lib/libicucore.A.dylib '${lib.getLib darwin.ICU}/lib/libicucore.A.dylib'
-      '${lib.getExe rcodesign}' sign --code-signature-flags linker-signed "${binary}"
-    '';
-
   src = fetchFromGitHub {
     owner = "oven-sh";
     repo = "bun";
@@ -143,6 +146,8 @@ let
           --code-signature-flags linker-signed \
           "$out/bin/bun"
       '';
+
+    meta.sourceProvenance = [ lib.sourceTypes.binaryNativeCode ];
   };
 
   # Keep these directories in sync with NODE_MODULE_DIRS in update.py and
@@ -205,18 +210,32 @@ let
     inherit version src;
     hash = sources.cargoHash;
   };
+
+  # build-std also resolves registry crates from the matching Rust source tree.
+  cargoVendor = runCommand "bun-cargo-vendor-${version}" { } ''
+    mkdir -p "$out"
+    for crate in ${cargoDeps}/source-registry-0/* ${rustLibSrc}/vendor/*; do
+      name="''${crate##*/}"
+      if [ ! -e "$out/$name" ]; then
+        ln -s "$crate" "$out/$name"
+      fi
+    done
+  '';
 in
-stdenv.mkDerivation {
+stdenv.mkDerivation (finalAttrs: {
   pname = "bun-unwrapped";
   inherit version src;
 
   __structuredAttrs = true;
 
   patches = [
-    # Review after upstream changes dependency installs, Linux targets, Rust
-    # release flags, or host tool discovery.
+    # Review after upstream changes dependency installs, Linux targets, or
+    # host tool discovery.
     ./support-nix-build-environment.patch
 
+    # The pinned nightly's type_info::of helper is not available in Rust 1.99.
+    ./rust-1.99-compat.patch
+
     # Keep this bridge in sync with build() and provides() in webkit.ts.
     ./use-nix-webkit.patch
   ];
@@ -228,7 +247,7 @@ stdenv.mkDerivation {
 
   depsBuildBuild = lib.optionals (isLinux && isCross) [
     pkgsBuildBuild.stdenv.cc
-    hostClang
+    buildClang
   ];
 
   nativeBuildInputs = [
@@ -243,7 +262,7 @@ stdenv.mkDerivation {
     llvmPackages.clang
     llvmPackages.llvm
     llvmPackages.lld
-    rustc
+    rustcWithLibSrc
     cargo
   ]
   ++ lib.optionals isDarwin [
@@ -282,6 +301,8 @@ stdenv.mkDerivation {
     NIX_CFLAGS_COMPILE = lib.concatStringsSep " " [
       # Nix LLVM 21 has no zstd debug compression support.
       "-gz=zlib"
+      # WebKit is native code; its lambda types are invisible to ThinLTO.
+      "-fno-whole-program-vtables"
       # Keep the build-only WebKit output out of the Bun runtime closure.
       "-ffile-prefix-map=${bun-webkit}=build/release/deps/webkit"
     ];
@@ -303,13 +324,15 @@ stdenv.mkDerivation {
       if buildPlatform.isMusl then "musl" else "gnu"
     );
     BUN_NIX_CROSS = lib.optionalString (isLinux && isCross) "1";
-    BUN_NIX_HOST_CC = lib.optionalString isCross "${hostClang}/bin/clang";
-    BUN_NIX_HOST_CXX = lib.optionalString isCross "${hostClang}/bin/clang++";
+    BUN_NIX_HOST_CC = lib.optionalString isCross "${buildClang}/bin/clang";
+    BUN_NIX_HOST_CXX = lib.optionalString isCross "${buildClang}/bin/clang++";
 
     # Upstream uses nightly-only Rust compiler options.
     RUSTC_BOOTSTRAP = 1;
     BUN_BUILD_PREFETCH_DIR = buildPrefetch;
     BUN_TOOLCHAIN_LLVM = llvmToolchain;
+    BUN_TOOLCHAIN_RUST = rustcWithLibSrc;
+    BUN_TOOLCHAIN_CARGO = lib.getExe cargo;
   };
 
   preBuild = ''
@@ -328,7 +351,7 @@ stdenv.mkDerivation {
     mkdir -p "$HOME" "$BUN_INSTALL" "$CARGO_HOME" "$RUSTUP_HOME"
 
     substitute ${cargoDeps}/.cargo/config.toml "$CARGO_HOME/config.toml" \
-      --replace-fail '@vendor@' '${cargoDeps}'
+      --replace-fail '@vendor@/source-registry-0' '${cargoVendor}'
     cat >> "$CARGO_HOME/config.toml" <<EOF
 
     [net]
@@ -370,7 +393,12 @@ stdenv.mkDerivation {
     runHook postInstall
   '';
 
-  postFixup = fixDarwinBinary "$out/bin/bun";
+  # macOS libicucore lacks _ubrk_clone. Use Nix ICU until Bun stops needing it.
+  postFixup = lib.optionalString isDarwin ''
+    '${lib.getExe' cctools "${cctools.targetPrefix}install_name_tool"}' "$out/bin/bun" \
+      -change /usr/lib/libicucore.A.dylib '${lib.getLib darwin.ICU}/lib/libicucore.A.dylib'
+    '${lib.getExe rcodesign}' sign --code-signature-flags linker-signed "$out/bin/bun"
+  '';
 
   doInstallCheck = buildPlatform.canExecute hostPlatform;
   __darwinAllowLocalNetworking = true;
@@ -422,6 +450,12 @@ stdenv.mkDerivation {
   passthru = {
     updateScript = ./update.py;
     webkit = bun-webkit;
+    tests = lib.optionalAttrs (!isCross) (
+      callPackages ./tests.nix {
+        bun-unwrapped = finalAttrs.finalPackage;
+        inherit bootstrap rustcWithLibSrc cargo;
+      }
+    );
   };
 
   meta = {
@@ -445,4 +479,4 @@ stdenv.mkDerivation {
     mainProgram = "bun";
     platforms = builtins.attrNames nodeModulesHashes;
   };
-}
+})
diff --git a/pkgs/by-name/bu/bun-unwrapped/rust-1.99-compat.patch b/pkgs/by-name/bu/bun-unwrapped/rust-1.99-compat.patch
new file mode 100644
index 000000000000..a37c53431e9c
--- /dev/null
+++ b/pkgs/by-name/bu/bun-unwrapped/rust-1.99-compat.patch
@@ -0,0 +1,85 @@
+diff --git a/src/collections/lib.rs b/src/collections/lib.rs
+index 57539df..1583f64 100644
+--- a/src/collections/lib.rs
++++ b/src/collections/lib.rs
+@@ -1,6 +1,7 @@
+ //! bun_collections — crate root. Thin re-export hub.
+ 
+ #![feature(
++    core_intrinsics,
+     type_info,
+     adt_const_params,
+     unsized_const_params,
+@@ -8,7 +9,7 @@
+     const_trait_impl,
+     allocator_api
+ )]
+-#![allow(incomplete_features)]
++#![allow(incomplete_features, internal_features)]
+ #![warn(unused_must_use)]
+ 
+ pub mod hive_array;
+diff --git a/src/collections/multi_array_list.rs b/src/collections/multi_array_list.rs
+index fda15fa..a77e229 100644
+--- a/src/collections/multi_array_list.rs
++++ b/src/collections/multi_array_list.rs
+@@ -47,7 +47,7 @@
+ 
+ use core::alloc::Layout;
+ use core::marker::PhantomData;
+-use core::mem::type_info;
++use core::intrinsics::type_id;
+ use core::mem::{ManuallyDrop, MaybeUninit};
+ use core::ptr::{self, NonNull};
+ use std::alloc::{Allocator, Global};
+@@ -253,7 +253,7 @@ use crate::const_str_eq;
+ 
+ // The reflection methods on `TypeId` are compile-time-only functions: they can
+ // be called from a `const` item or an inline `const { }` block, not from a
+-// `const fn` body. `type_info::of::<F>()` is `TypeId::of` without the `'static`
++// `const fn` body. `type_id::<F>()` is `TypeId::of` without the `'static`
+ // bound — reflected field ids are not `'static`-restricted, and column callers
+ // routinely use lifetime-carrying field types (`&'a [u8]`, `Ref<'a>`).
+ 
+@@ -318,7 +318,7 @@ impl<T> Reflected<T> {
+     /// fields cannot sum past `size_of::<T>()`). A single-variant enum with an
+     /// explicit `#[repr(int)]` still passes; its tag would never be written.
+     const COUNT: usize = {
+-        let id = type_info::of::<T>();
++        let id = type_id::<T>();
+         assert!(
+             id.variants() == 1,
+             "MultiArrayList<T>: T must be a struct with named fields",
+@@ -352,7 +352,7 @@ impl<T> Reflected<T> {
+ 
+     /// `[FieldMeta; COUNT]` in declaration order.
+     const META: [FieldMeta; MAX_FIELDS] = {
+-        let id = type_info::of::<T>();
++        let id = type_id::<T>();
+         let n = Self::COUNT;
+         assert!(
+             n <= MAX_FIELDS,
+@@ -443,7 +443,7 @@ impl<T> Reflected<T> {
+     #[cfg(test)]
+     const fn index_of<const NAME: &'static str>() -> usize {
+         const {
+-            let id = type_info::of::<T>();
++            let id = type_id::<T>();
+             let mut i = 0;
+             while i < Self::COUNT {
+                 if const_str_eq(id.field(0, i).name(), NAME) {
+@@ -466,12 +466,12 @@ impl<T> Reflected<T> {
+     /// rejected.
+     const fn check<const NAME: &'static str, F>() -> usize {
+         const {
+-            let id = type_info::of::<T>();
++            let id = type_id::<T>();
+             let mut i = 0;
+             while i < Self::COUNT {
+                 let f = id.field(0, i);
+                 if const_str_eq(f.name(), NAME) {
+-                    if !(f.type_id() == type_info::of::<F>()) {
++                    if !(f.type_id() == type_id::<F>()) {
+                         assert!(
+                             Self::META[i].size == core::mem::size_of::<F>(),
+                             "MultiArrayList: column type does not match field type",
diff --git a/pkgs/by-name/bu/bun-unwrapped/sources.json b/pkgs/by-name/bu/bun-unwrapped/sources.json
index d92b8c3eae85..9e524d30fa4c 100644
--- a/pkgs/by-name/bu/bun-unwrapped/sources.json
+++ b/pkgs/by-name/bu/bun-unwrapped/sources.json
@@ -1,40 +1,40 @@
 {
-  "version": "1.4.2",
-  "revision": "744846f844374847c902b5e7fd59b4342a51ef99",
-  "sourceHash": "sha256-N+4Dcac5aUmL+SMvCrMl3NRBvx0F/uFc7Ip3tRvoy6w=",
-  "cargoHash": "sha256-Q4oN80cRJrZwh90sR+Ajo6F2z70uf6BWt+hZSDcWEqY=",
+  "version": "1.4.3",
+  "revision": "c6da4a4d3010e5553438c60f6bd76d981976867c",
+  "sourceHash": "sha256-NXKOmxQHguwkGIuq9z5kFrektrxPEmFzjoBHWyOlovU=",
+  "cargoHash": "sha256-041/YqOJ8Tm5gfnRtac5yDSmdyKyQnKdO5rv8FUeOoc=",
   "bootstrapAssets": {
     "aarch64-darwin": {
       "name": "bun-darwin-aarch64",
-      "hash": "sha256-kJh6OhbX21VtiGrD1VHnttPt8KHPQ6yu1iLoZ2vh0S8="
+      "hash": "sha256-gK/UwGm0am+o8+xSC+vHUKeEPkqNW5WD0prUNsAKNAM="
     },
     "aarch64-linux": {
       "name": "bun-linux-aarch64",
-      "hash": "sha256-VDKLvC2cjgyfiSxUTWbFeoO4QTnjSQnl7oF1jxrI/ac="
+      "hash": "sha256-76mBPaXtckI7+Ef5FujSxHwNd2rdlyNUAmp14Q2pqiE="
     },
     "aarch64-linux-musl": {
       "name": "bun-linux-aarch64-musl",
-      "hash": "sha256-cXYLbI6jBiO4GkkHy4FdSOLqJm8uc+dRU0pEoGB5UN8="
+      "hash": "sha256-jeigADzCcHu1VYh+PUUOJOHt8/YF9JE5PontYaiFNCA="
     },
     "x86_64-linux": {
       "name": "bun-linux-x64-baseline",
-      "hash": "sha256-xngEDxT+BEDrg503y9DOTAUaMtpygGrJfeamqra/co8="
+      "hash": "sha256-H8LtrIQxApCeOhvh2NmALMYHHPB05n6IIx9P/g+LOXs="
     },
     "x86_64-linux-musl": {
       "name": "bun-linux-x64-musl-baseline",
-      "hash": "sha256-duHbhOmPIveN4Kh+MJv7vyl3MoR/lyDbNnUGRshcjBg="
+      "hash": "sha256-S1sLVQP26/FRYejFbrWiYxNMBc2YqG3BHuQ6xb2phi4="
     }
   },
   "nodeModulesHashes": {
-    "aarch64-darwin": "sha256-MgFDUaLABE8tHha+eygb06WGBOJPujqVwWTK/U1XECc=",
-    "aarch64-linux": "sha256-lrs/up/xPZY0LR0/eCVWbJe0Q87GPTGx28OXS4+6Hbo=",
-    "x86_64-linux": "sha256-zRkE+ju7f1wbUO+nc4Sh3hatSAVPok6S8UueI74EdIc="
+    "aarch64-darwin": "sha256-cMY9sk0wiEP77jLvqg7dd6mKk5sfUtrQowAPQJQDUTA=",
+    "aarch64-linux": "sha256-WBVogHQ9VG32Fpn2tTrxQnSx1RBYJe93g5stEUV5ziw=",
+    "x86_64-linux": "sha256-lXuuA9NAw+UqTAkHfzSB6ng5iHrHqGsox1CVTZjFEU4="
   },
   "downloads": [
     {
       "name": "picohttpparser",
-      "url": "https://github.com/h2o/picohttpparser/archive/066d2b1e9ab820703db0837a7255d92d30f0c9f5.tar.gz",
-      "hash": "sha256-Y3/yq29cf34FpbXcOT1c8v6o1HVPys6q+TX//1wTI+4="
+      "url": "https://github.com/h2o/picohttpparser/archive/f4d94b48b31e0abae029ebeafcfd9ca0680ede58.tar.gz",
+      "hash": "sha256-vXc/rR4sZTK3pl72tg3sNhKj5WbjyEQnLMLLq4ncfpw="
     },
     {
       "name": "zlib",
@@ -48,23 +48,23 @@
     },
     {
       "name": "brotli",
-      "url": "https://github.com/google/brotli/archive/v1.1.0.tar.gz",
-      "hash": "sha256-5yCmyilCi4A/StFlNxdx9TmPq6OX7fZ3iDehhZnqE/8="
+      "url": "https://github.com/google/brotli/archive/028fb5a23661f123017c060daa546b55cf4bde29.tar.gz",
+      "hash": "sha256-Cv4JpTyLrZhhyN0fwShDCNVPGdKXm6NUHP3MmwX+Ng8="
     },
     {
       "name": "libdeflate",
-      "url": "https://github.com/ebiggers/libdeflate/archive/c8c56a20f8f621e6a966b716b31f1dedab6a41e3.tar.gz",
-      "hash": "sha256-HlzAa9vz4SRdi4nJ41iPUH48i8U/6Lgil3Cp6GYd6oE="
+      "url": "https://github.com/ebiggers/libdeflate/archive/92e6a0db9fa848d742f9eb286c92afc60f2c3dda.tar.gz",
+      "hash": "sha256-r1ZJgUmCf1pePx/7ZTx5yMdVV/PcLK9gAsrDilm4RLc="
     },
     {
       "name": "libarchive",
-      "url": "https://github.com/libarchive/libarchive/archive/ded82291ab41d5e355831b96b0e1ff49e24d8939.tar.gz",
-      "hash": "sha256-BC8O/nFHBj/5uhDxo47QgOlJvL0Evb81kriEbdEbHaI="
+      "url": "https://github.com/libarchive/libarchive/archive/27cbc7827172698143e440801fc0ba39ccb4f1f5.tar.gz",
+      "hash": "sha256-gemB7/R0baTIDmYi3IJ7Iy5jM/8uJzIKbuj96GyJG5I="
     },
     {
       "name": "libjpeg-turbo",
-      "url": "https://github.com/libjpeg-turbo/libjpeg-turbo/archive/e352b02f794f701407b39af08576035ba3360d60.tar.gz",
-      "hash": "sha256-RA86lDkMeOq4j3S5KUTS9rJI5ZLphEEuOJiF37V5a/A="
+      "url": "https://github.com/libjpeg-turbo/libjpeg-turbo/archive/c85e6b905bf237038faa936dab160ebfc5da0344.tar.gz",
+      "hash": "sha256-RSCaPzFe1hVtrI1/pFG4vmLYPy2qVYHLa5Tunz+Cz28="
     },
     {
       "name": "libspng",
@@ -83,8 +83,8 @@
     },
     {
       "name": "hdrhistogram",
-      "url": "https://github.com/HdrHistogram/HdrHistogram_c/archive/be60a9987ee48d0abf0d7b6a175bad8d6c1585d1.tar.gz",
-      "hash": "sha256-gRxeWuUwOnWt5QaIiAr2qtXS+VHsV4X2gYa9GGNc38k="
+      "url": "https://github.com/HdrHistogram/HdrHistogram_c/archive/18c7a324383dded1451d15621cd018b0048057d0.tar.gz",
+      "hash": "sha256-QnKQwgZ+xMkZYy+bo3LsKqyQBUGFePMu85LbX5ihKjI="
     },
     {
       "name": "highway",
@@ -103,18 +103,18 @@
     },
     {
       "name": "lshpack",
-      "url": "https://github.com/litespeedtech/ls-hpack/archive/8905c024b6d052f083a3d11d0a169b3c2735c8a1.tar.gz",
-      "hash": "sha256-B9i/kBuxsVVD846r0jk4UZ4SEO6621Lz1lHW7xMO+XM="
+      "url": "https://github.com/litespeedtech/ls-hpack/archive/cf0f70dd10b352194c97448eb5d00b4aa484f531.tar.gz",
+      "hash": "sha256-sTjY/HHl9/NTtXhJQs8IrVcFDXsyESHwlWJ/aWdX+fg="
     },
     {
       "name": "lsqpack",
-      "url": "https://github.com/litespeedtech/ls-qpack/archive/1e9c5b8e59f8161c54f168a570c8bfdc59ded0c3.tar.gz",
-      "hash": "sha256-6dir5bfB41uZCKlSHirNfB0XVHurwB1zxyl+Aq67zC0="
+      "url": "https://github.com/litespeedtech/ls-qpack/archive/91567706c41c0d97ab8dc576873ecd472d7869fa.tar.gz",
+      "hash": "sha256-Ho96aamu45cMs/qPvCLi3wC32vjytR2vNfUAAebGlDw="
     },
     {
       "name": "mimalloc",
-      "url": "https://github.com/oven-sh/mimalloc/archive/6a64e1ba7f5b2130d4efccb67ec87fd0003f0f6a.tar.gz",
-      "hash": "sha256-82NDQWrYI9/MphvRitS7fw2IFKt34P1e8Wn0qc3euLg="
+      "url": "https://github.com/oven-sh/mimalloc/archive/92ef6587c57b262f6e6abf513f7776a2f8d12aeb.tar.gz",
+      "hash": "sha256-HnCLFzC5ayG52q1DzWexDLSvE4pz2vVJ21/cDKrGlRA="
     },
     {
       "name": "tinycc",
@@ -128,8 +128,8 @@
     },
     {
       "name": "lsquic",
-      "url": "https://github.com/litespeedtech/lsquic/archive/3181911301b1aa4f54c1ed690901abc674ee08fb.tar.gz",
-      "hash": "sha256-+MuQ+zJ+uRWXwjFjv1lsDRiCVgvjW2Ydm6hIkcxGFzU="
+      "url": "https://github.com/litespeedtech/lsquic/archive/f812ceb9529e26717df78c6064a2ff648b949f3e.tar.gz",
+      "hash": "sha256-xagdC4EOhdNe2UYOF1dscfAoHr+roF2FnAvf2Mlt9z0="
     },
     {
       "name": "nodejs-headers",
@@ -138,9 +138,9 @@
     }
   ],
   "webkit": {
-    "rev": "2e2aa2290fac856d6f451ceacb58f7f5b44dd057",
-    "version": "0-unstable-2026-09-04",
-    "hash": "sha256-6H33n41YBi0w2sPJbO6zYjxW3VtIyRMR/3zjyGlFDOA=",
+    "rev": "0c06faadf65bf8e8c8ad3a5a8aca83e1e9ed653f",
+    "version": "0-unstable-2026-10-06",
+    "hash": "sha256-K+V3yJTPuUAS8EIXF5NO1kvSMkgr1e5kz9pWrww1I0Q=",
     "sparseCheckout": [
       "Configurations",
       "Source/cmake",
diff --git a/pkgs/by-name/bu/bun-unwrapped/support-nix-build-environment.patch b/pkgs/by-name/bu/bun-unwrapped/support-nix-build-environment.patch
index 7346b7dc8b5e..3676f47c4ae1 100644
--- a/pkgs/by-name/bu/bun-unwrapped/support-nix-build-environment.patch
+++ b/pkgs/by-name/bu/bun-unwrapped/support-nix-build-environment.patch
@@ -1,8 +1,8 @@
 diff --git a/scripts/build/codegen.ts b/scripts/build/codegen.ts
-index 36566f1e..4051819d 100644
+index 2488108..bb3d0f9 100644
 --- a/scripts/build/codegen.ts
 +++ b/scripts/build/codegen.ts
-@@ -160,7 +160,7 @@ export function registerCodegenRules(n: Ninja, cfg: Config): void {
+@@ -163,7 +163,7 @@ export function registerCodegenRules(n: Ninja, cfg: CodegenFields): void {
    n.rule("bun_install", {
      command: hostWin
        ? `cmd /c "cd /d $dir && ${bun} install --frozen-lockfile && ${touch} $stamp"`
@@ -12,10 +12,10 @@ index 36566f1e..4051819d 100644
      restat: true,
      // bun install can be memory-hungry and grabs a lockfile; serialize.
 diff --git a/scripts/build/config.ts b/scripts/build/config.ts
-index 671839b7..aa669b3d 100644
+index a4dfed0..c15853b 100644
 --- a/scripts/build/config.ts
 +++ b/scripts/build/config.ts
-@@ -523,6 +523,8 @@ export function detectHost(): Host {
+@@ -545,6 +545,8 @@ export function detectHost(): Host {
   * so it must be requested explicitly via --abi=android.
   */
  export function detectLinuxAbi(): Abi {
@@ -23,32 +23,32 @@ index 671839b7..aa669b3d 100644
 +  if (nixAbi === "musl" || nixAbi === "gnu") return nixAbi;
    return existsSync("/etc/alpine-release") ? "musl" : "gnu";
  }
-
-@@ -1020,7 +1022,7 @@ export function resolveConfig(partial: PartialConfig, toolchain: Toolchain): Con
+ 
+@@ -1143,7 +1145,7 @@ export function resolveConfig(partial: PartialConfig, toolchain: Toolchain): Con
        sysroot = detectLinuxMuslSysroot(arch);
        if (sysroot !== undefined || isCross) {
          crossTarget = `${llvmArch}-alpine-linux-musl`;
 -        if (sysroot === undefined) {
 +        if (sysroot === undefined && process.env.BUN_NIX_CROSS !== "1") {
-           const p = arch === "aarch64" ? "/opt/linux-sysroot-musl-arm64" : "/opt/linux-sysroot-musl";
+           const p = locations.muslSysroot[arch];
            throw new BuildError(`--os=linux --arch=${arch} --abi=musl requires a musl sysroot when cross-compiling`, {
-             hint: `Set LINUX_MUSL_SYSROOT or provision ${p} (see install_linux_musl_sysroot() in scripts/bootstrap.sh).`,
-@@ -1036,7 +1038,7 @@ export function resolveConfig(partial: PartialConfig, toolchain: Toolchain): Con
+             hint: `Set LINUX_MUSL_SYSROOT or provision ${p} (see the muslSysroot tool of scripts/build/ci-images/spec.ts).`,
+@@ -1159,7 +1161,7 @@ export function resolveConfig(partial: PartialConfig, toolchain: Toolchain): Con
            : detectLinuxGlibcSysroot(arch);
        if (sysroot !== undefined || isCross) {
          crossTarget = `${llvmArch}-linux-gnu`;
 -        if (sysroot === undefined) {
 +        if (sysroot === undefined && process.env.BUN_NIX_CROSS !== "1") {
-           const p = arch === "aarch64" ? "/opt/linux-sysroot-glibc-arm64" : "/opt/linux-sysroot-glibc";
+           const p = locations.glibcSysroot[arch];
            throw new BuildError(`--os=linux --arch=${arch} --abi=gnu cross-compile requires a glibc sysroot`, {
-             hint: `Set LINUX_GLIBC_SYSROOT or provision ${p} (see install_linux_glibc_sysroot() in scripts/bootstrap.sh).`,
+             hint: `Set LINUX_GLIBC_SYSROOT or provision ${p} (see the glibcSysroot tool of scripts/build/ci-images/spec.ts).`,
 diff --git a/scripts/build/flags.ts b/scripts/build/flags.ts
-index 0b377562..e5b93471 100644
+index 64dcf87..25d06b0 100644
 --- a/scripts/build/flags.ts
 +++ b/scripts/build/flags.ts
-@@ -1086,14 +1086,6 @@ export const linkerFlags: Flag[] = [
-     when: c => c.darwin && c.crossTarget !== undefined && c.release,
-     desc: "macOS cross-link: fold identical address-insignificant functions",
+@@ -1138,14 +1138,6 @@ export const linkerFlags: Flag[] = [
+     when: c => c.darwin && linksWithLld(c),
+     desc: "macOS cross-link: fold identical address-insignificant functions (release)",
    },
 -  {
 -    // -ld_new selects Apple's new linker — only meaningful (and only
@@ -61,40 +61,11 @@ index 0b377562..e5b93471 100644
    {
      // Cross-link from a non-darwin host: same pattern as Android/FreeBSD —
      // target triple + explicit linker. -isysroot is added by the deployment-
-diff --git a/scripts/build/rust.ts b/scripts/build/rust.ts
-index 5e4fa5c5..ee324357 100644
---- a/scripts/build/rust.ts
-+++ b/scripts/build/rust.ts
-@@ -333,14 +333,9 @@ export function cargoBuildInvocation(cfg: Config): CargoInvocation {
-     profile.name,
-     "--locked",
-   ];
--  if (tier3 || cfg.release || cfg.asan) {
-+  if (tier3 || cfg.asan) {
-     // Rebuild std from source (cargoBuildStdArg) because:
-     // tier3:   no prebuilt `rust-std` exists.
--    // release: prebuilt std is native code built for generic x86-64 with no
--    //          `.llvm_addrsig`. Rebuilding with our RUSTFLAGS gets it
--    //          `-Ctarget-cpu=` (AVX2/BMI in core::str / hashbrown), and under
--    //          `cfg.lto` it becomes bitcode that joins the cross-language LTO
--    //          unit + safe ICF instead of being an opaque blob in the link.
-     // asan:    prebuilt std is uninstrumented; rebuilding applies
-     //          `-Zsanitizer=address` so OOB/UAF inside Vec/String/HashMap are
-     //          visible instead of stopping at the std boundary.
-@@ -357,7 +352,7 @@ export function cargoBuildInvocation(cfg: Config): CargoInvocation {
-
-   // ─── rustflags ───
-   // CARGO_ENCODED_RUSTFLAGS: U+001F-separated so multi-arg flags survive.
--  const rustflags: string[] = [];
-+  const rustflags: string[] = ["-Aunknown-lints"];
-   // Match the C/C++ side's `-fno-pic` / `-Wl,-no-pie` (flags.ts:929,1001) on
-   // the targets where bun links as a position-dependent ET_EXEC. With the
-   // default `pic`, every Rust `&'static [T]` / `&'static str` / vtable is a
 diff --git a/scripts/build/tools.ts b/scripts/build/tools.ts
-index 4aa4474b..a3a061cf 100644
+index be695c0..15aa1a9 100644
 --- a/scripts/build/tools.ts
 +++ b/scripts/build/tools.ts
-@@ -484,9 +484,9 @@ export function resolveLlvmToolchain(
+@@ -579,9 +579,9 @@ export function resolveLlvmToolchain(
    // host, cc/cxx are clang-cl (which defaults to a *-windows-msvc triple,
    // emits COFF, and can't drive an ELF link) — host tools must stay on plain
    // clang/clang++.
diff --git a/pkgs/by-name/bu/bun-unwrapped/tests.nix b/pkgs/by-name/bu/bun-unwrapped/tests.nix
new file mode 100644
index 000000000000..067236072598
--- /dev/null
+++ b/pkgs/by-name/bu/bun-unwrapped/tests.nix
@@ -0,0 +1,137 @@
+{
+  lib,
+  stdenv,
+  runCommand,
+  darwin,
+  cmake,
+  ninja,
+  nasm,
+  perl,
+  gitMinimal,
+  llvmPackages,
+  bootstrap,
+  rustcWithLibSrc,
+  cargo,
+  bun-unwrapped,
+}:
+
+let
+  inherit (bun-unwrapped) version src;
+  inherit (stdenv.hostPlatform) isDarwin isLinux;
+
+  rustTestConfig = builtins.toFile "bun-rust-unit-configure.json" (
+    builtins.toJSON {
+      profile = "release";
+      overrides = {
+        os = stdenv.hostPlatform.parsed.kernel.name;
+        arch = if stdenv.hostPlatform.isAarch64 then "aarch64" else "x64";
+        canary = false;
+        webkit = "prebuilt";
+        staticLibatomic = false;
+      }
+      // lib.optionalAttrs isLinux {
+        abi = if stdenv.hostPlatform.isMusl then "musl" else "gnu";
+      };
+    }
+  );
+in
+{
+  rust-unit = stdenv.mkDerivation {
+    pname = "bun-rust-unit-tests";
+    inherit version src;
+    inherit (bun-unwrapped) patches preBuild;
+
+    __structuredAttrs = true;
+    strictDeps = true;
+    nativeBuildInputs = [
+      bootstrap
+      rustcWithLibSrc
+      cargo
+      cmake
+      ninja
+      perl
+      gitMinimal
+      llvmPackages.clang
+      llvmPackages.llvm
+      llvmPackages.lld
+    ]
+    ++ lib.optional stdenv.hostPlatform.isx86_64 nasm;
+    env = {
+      inherit (bun-unwrapped.env)
+        GIT_SHA
+        RUSTC_BOOTSTRAP
+        BUN_BUILD_PREFETCH_DIR
+        BUN_NIX_BUILD_ABI
+        BUN_TOOLCHAIN_LLVM
+        BUN_TOOLCHAIN_RUST
+        BUN_TOOLCHAIN_CARGO
+        ;
+    };
+
+    dontConfigure = true;
+    buildPhase = ''
+      runHook preBuild
+
+      # Replay configure without downloading upstream's optional Ninja fork.
+      bun scripts/build.ts --config-file=${rustTestConfig}
+      ninja -C build/release -j"$NIX_BUILD_CORES" clone-lolhtml clone-rust-argon2
+
+      runHook postBuild
+    '';
+
+    doCheck = true;
+    checkPhase = ''
+      runHook preCheck
+
+      export BUN_CODEGEN_DIR="$PWD/build/release/codegen"
+      # Pool tests share drop counters with thread-local cleanup.
+      cargo test --offline --locked -p bun_collections --lib -j"$NIX_BUILD_CORES" -- --test-threads=1
+
+      runHook postCheck
+    '';
+
+    installPhase = ''
+      runHook preInstall
+      mkdir -p "$out"
+      runHook postInstall
+    '';
+  };
+
+  offline-runtime =
+    runCommand "bun-offline-runtime-tests-${version}"
+      {
+        nativeBuildInputs = [ bun-unwrapped ] ++ lib.optional isDarwin darwin.DarwinTools;
+      }
+      ''
+        cp -R ${src} source
+        chmod -R u+w source
+        cd source
+
+        export HOME="$TMPDIR/home"
+        export CI=1
+        export BUN_ENABLE_CRASH_REPORTING=0
+        mkdir -p "$HOME"
+
+        # Nix's 64 MiB stack limit exceeds Bun's Mach-O stack. Match a macOS shell.
+        ${lib.optionalString isDarwin ''
+          ulimit -s 8192
+        ''}
+
+        # These upstream tests use built-in modules and checked-in fixtures only.
+        bun test --expose-internals --isolate --bail --only-failures \
+          test/js/bun/jsonl \
+          test/js/bun/jsonc \
+          test/js/bun/json5 \
+          test/js/bun/toml \
+          test/js/bun/yaml \
+          test/js/bun/ini \
+          test/js/bun/sqlite \
+          test/js/bun/util/hash.test.js \
+          test/js/bun/util/bun-cryptohasher.test.ts \
+          test/js/node/buffer-utf16.test.ts \
+          test/js/web/fetch/blob-cow.test.ts \
+          test/js/web/url/url-wpt-constructor.test.ts
+
+        touch "$out"
+      '';
+}
diff --git a/pkgs/by-name/bu/bun-unwrapped/update.py b/pkgs/by-name/bu/bun-unwrapped/update.py
index c6cf3db94019..3aba7353c2b1 100755
--- a/pkgs/by-name/bu/bun-unwrapped/update.py
+++ b/pkgs/by-name/bu/bun-unwrapped/update.py
@@ -241,9 +241,12 @@ def source_archives(source: Path) -> list[Archive]:
         archives_by_symbol[name] for name in order if name in archives_by_symbol
     ]
 
-    node_headers_path = directory / "nodejs-headers.ts"
-    node_headers = node_headers_path.read_text()
-    node_version = resolve_constant(node_headers, "NODEJS_VERSION", node_headers_path)
+    pins_path = source / "scripts/build/ci-images/spec.ts"
+    node_version = capture(
+        r'nodejs:\s*\{\s*version:\s*"([^"]+)"',
+        pins_path.read_text(),
+        pins_path,
+    )
     archives.append(
         Archive(
             "nodejs-headers",
@@ -368,8 +371,14 @@ pkgs.stdenvNoCC.mkDerivation {{
     ${{pkgs.lib.getExe pkgs.rcodesign}} sign --code-signature-flags linker-signed "$out/bin/bun"
   '';
   installPhase = ''
+    runHook preInstall
+
     install -Dm755 bun "$out/bin/bun"
+
+    runHook postInstall
   '';
+
+  meta.sourceProvenance = [ pkgs.lib.sourceTypes.binaryNativeCode ];
 }}
 """
     return Path(
@@ -506,7 +515,7 @@ def main() -> None:
         }
 
     webkit = pin_webkit(source, current["webkit"], force=arguments.force)
-    cargo = cargo_hash(version, source)
+    cargo_vendor_hash = cargo_hash(version, source)
     bootstrap_platform = output(
         [
             "nix",
@@ -529,7 +538,7 @@ pkgs.stdenv.buildPlatform.system
         "version": version,
         "revision": revision,
         "sourceHash": source_hash,
-        "cargoHash": cargo,
+        "cargoHash": cargo_vendor_hash,
         "bootstrapAssets": bootstrap_assets,
         "nodeModulesHashes": node_modules_hashes(source, bootstrap),
         "downloads": pin_downloads(downloads, hashes),
diff --git a/pkgs/by-name/bu/bun-unwrapped/use-nix-webkit.patch b/pkgs/by-name/bu/bun-unwrapped/use-nix-webkit.patch
index a8d63f8233fc..fe264d6ef553 100644
--- a/pkgs/by-name/bu/bun-unwrapped/use-nix-webkit.patch
+++ b/pkgs/by-name/bu/bun-unwrapped/use-nix-webkit.patch
@@ -1,10 +1,10 @@
 diff --git a/scripts/build/deps/webkit.ts b/scripts/build/deps/webkit.ts
-index 7e8ddec..f641590 100644
+index 0e90a21..78bd2c8 100644
 --- a/scripts/build/deps/webkit.ts
 +++ b/scripts/build/deps/webkit.ts
 @@ -190,6 +190,14 @@ export const webkit: Dependency = {
    versionMacro: "WEBKIT",
-
+ 
    source: cfg => {
 +    if (process.env.BUN_WEBKIT_DIR) {
 +      return {
@@ -19,7 +19,7 @@ index 7e8ddec..f641590 100644
          kind: "prebuilt",
 @@ -222,6 +230,9 @@ export const webkit: Dependency = {
    },
-
+ 
    build: cfg => {
 +    if (process.env.BUN_WEBKIT_DIR) {
 +      return { kind: "none" };
@@ -33,6 +33,6 @@ index 7e8ddec..f641590 100644
      // resolve-against-srcDir would point at vendor/WebKit/ (wrong).
 -    const buildDir = depBuildDir(cfg, "WebKit");
 +    const buildDir = process.env.BUN_WEBKIT_DIR ?? depBuildDir(cfg, "WebKit");
-
+ 
      // Lib paths: emitNestedCmake resolves these relative to the build dir's
      // libSubdir — we set none, so it's buildDir root. But WebKit's libs are
diff --git a/pkgs/by-name/bu/bun-unwrapped/webkit.nix b/pkgs/by-name/bu/bun-unwrapped/webkit.nix
new file mode 100644
index 000000000000..a14730e4d8c0
--- /dev/null
+++ b/pkgs/by-name/bu/bun-unwrapped/webkit.nix
@@ -0,0 +1,158 @@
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
+  sources = lib.importJSON ./sources.json;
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
+  # update.py updates the revision and hash, not sparseCheckout. Add paths when
+  # a new WebKit revision needs them.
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
+  # Review these settings against Bun's local WebKit build in webkit.ts.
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
+  # Clang 21 omits BuiltinsSourceProvider's vtable when consuming WebKit's PCH.
+  ++ lib.optionals (isDarwin && lib.versions.major llvmPackages.clang.version == "21") [
+    (lib.cmakeBool "CMAKE_DISABLE_PRECOMPILE_HEADERS" true)
+  ]
+  ++ lib.optionals isDarwin [
+    (lib.cmakeFeature "CMAKE_OSX_SYSROOT" "")
+    (lib.cmakeFeature "CMAKE_Swift_COMPILER" "${llvmPackages.stdenv.cc}/bin/clang")
+    (lib.cmakeFeature "GPERF_EXECUTABLE" (lib.getExe gperf))
+    (lib.cmakeFeature "Mig_EXECUTABLE" (lib.getExe' darwin.bootstrap_cmds "mig"))
+  ];
+
+  # Match computeCpuTargetFlags() in webkit.ts. Bun and JavaScriptCore need the
+  # same CPU baseline.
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
+  # webkit.ts provides() reads these libraries and generated headers directly.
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
diff --git a/pkgs/by-name/bu/bun-unwrapped/webkit/package.nix b/pkgs/by-name/bu/bun-unwrapped/webkit/package.nix
deleted file mode 100644
index eb581cb61019..000000000000
--- a/pkgs/by-name/bu/bun-unwrapped/webkit/package.nix
+++ /dev/null
@@ -1,154 +0,0 @@
-{
-  lib,
-  llvmPackages,
-  fetchgit,
-  cmake,
-  ninja,
-  pkg-config,
-  bison,
-  gawk,
-  gperf,
-  python3,
-  ruby,
-  perl,
-  icu,
-  libxml2,
-  zlib,
-  darwin,
-  cctools,
-  sqlite,
-  readline,
-  libedit,
-  bun-unwrapped,
-}:
-
-let
-  sources = lib.importJSON ../sources.json;
-  inherit (llvmPackages.stdenv.hostPlatform)
-    isAarch64
-    isDarwin
-    isLinux
-    isx86_64
-    ;
-in
-llvmPackages.stdenv.mkDerivation (finalAttrs: {
-  pname = "bun-webkit";
-  inherit (sources.webkit) version;
-
-  # update.py updates the revision and hash, not sparseCheckout. Add paths when
-  # a new WebKit revision needs them.
-  src = fetchgit {
-    name = "bun-webkit-source";
-    url = "https://github.com/oven-sh/WebKit.git";
-    inherit (sources.webkit) rev hash sparseCheckout;
-  };
-
-  __structuredAttrs = true;
-  strictDeps = true;
-
-  nativeBuildInputs = [
-    cmake
-    ninja
-    pkg-config
-    bison
-    gawk
-    gperf
-    python3
-    ruby
-    perl
-  ]
-  ++ lib.optionals isDarwin [
-    cctools
-    darwin.bootstrap_cmds
-  ];
-
-  buildInputs = [
-    libxml2
-    zlib
-  ]
-  ++ lib.optional isLinux icu
-  ++ lib.optionals isDarwin [
-    darwin.ICU
-    sqlite
-    readline
-    libedit
-  ];
-
-  # Review these settings against Bun's local WebKit build in webkit.ts.
-  cmakeBuildType = "RelWithDebInfo";
-  cmakeFlags = [
-    (lib.cmakeFeature "PORT" "JSCOnly")
-    (lib.cmakeBool "ENABLE_STATIC_JSC" true)
-    (lib.cmakeBool "USE_THIN_ARCHIVES" false)
-    (lib.cmakeBool "ENABLE_FTL_JIT" true)
-    (lib.cmakeBool "ENABLE_TOOLS" false)
-    (lib.cmakeBool "ENABLE_API_TESTS" false)
-    (lib.cmakeBool "USE_BUN_JSC_ADDITIONS" true)
-    (lib.cmakeBool "USE_BUN_EVENT_LOOP" true)
-    (lib.cmakeBool "USE_MIMALLOC" true)
-    (lib.cmakeBool "USE_EXTERNAL_MIMALLOC" true)
-    (lib.cmakeBool "ENABLE_BUN_SKIP_FAILING_ASSERTIONS" true)
-    (lib.cmakeBool "ALLOW_LINE_AND_COLUMN_NUMBER_IN_BUILTINS" true)
-    (lib.cmakeBool "ENABLE_REMOTE_INSPECTOR" true)
-    (lib.cmakeBool "ENABLE_MEDIA_SOURCE" false)
-    (lib.cmakeBool "ENABLE_MEDIA_STREAM" false)
-    (lib.cmakeBool "ENABLE_WEB_RTC" false)
-    (lib.cmakeBool "CMAKE_POSITION_INDEPENDENT_CODE" false)
-  ]
-  ++ lib.optionals isDarwin [
-    (lib.cmakeFeature "CMAKE_OSX_SYSROOT" "")
-    (lib.cmakeFeature "CMAKE_Swift_COMPILER" "${llvmPackages.stdenv.cc}/bin/clang")
-    (lib.cmakeFeature "GPERF_EXECUTABLE" (lib.getExe gperf))
-    (lib.cmakeFeature "Mig_EXECUTABLE" (lib.getExe' darwin.bootstrap_cmds "mig"))
-  ];
-
-  # Match computeCpuTargetFlags() in webkit.ts. Bun and JavaScriptCore need the
-  # same CPU baseline.
-  env.NIX_CFLAGS_COMPILE = lib.concatStringsSep " " (
-    [
-      "-gz=zlib"
-      "-ffile-prefix-map=${finalAttrs.src}/Source=vendor/WebKit/Source"
-      "-fno-pic"
-      "-fno-pie"
-      "-no-pie"
-    ]
-    ++ lib.optional isx86_64 "-march=nehalem"
-    ++ lib.optional (isAarch64 && isDarwin) "-mcpu=apple-m1"
-    ++ lib.optionals (isAarch64 && isLinux) [
-      "-march=armv8-a+crc"
-      "-mtune=ampere1"
-    ]
-  );
-
-  ninjaFlags = [ "jsc" ];
-
-  # webkit.ts provides() reads these libraries and generated headers directly.
-  installPhase = ''
-    runHook preInstall
-
-    mkdir -p "$out/lib"
-    cp lib/lib*.a "$out/lib/"
-    install -Dm644 cmakeconfig.h "$out/cmakeconfig.h"
-
-    for directory in \
-      JavaScriptCore/Headers \
-      JavaScriptCore/PrivateHeaders \
-      WTF/Headers \
-      bmalloc/Headers; do
-      mkdir -p "$out/$directory"
-      cp -rL "$directory"/. "$out/$directory/"
-    done
-
-    # Make Bun's prebuilt dependency rule accept this already-built tree.
-    printf 'nix\n' > "$out/.identity"
-
-    runHook postInstall
-  '';
-
-  meta = {
-    description = "Build of WebKit with extra patches used by Bun";
-    homepage = "https://github.com/oven-sh/WebKit";
-    license = lib.licenses.lgpl21Only;
-    inherit (bun-unwrapped.meta) maintainers platforms;
-  };
-})
diff --git a/pkgs/by-name/bu/bun/package.nix b/pkgs/by-name/bu/bun/package.nix
index c11e24e84a16..89fa3d2a0909 100644
--- a/pkgs/by-name/bu/bun/package.nix
+++ b/pkgs/by-name/bu/bun/package.nix
@@ -6,17 +6,14 @@
   bun-unwrapped,
 }:
 
-let
-  unwrapped = bun-unwrapped;
-in
 symlinkJoin {
   pname = "bun";
-  inherit (unwrapped) version; # nixpkgs-update: no auto update
+  inherit (bun-unwrapped) version; # nixpkgs-update: no auto update
 
   __structuredAttrs = true;
   strictDeps = true;
 
-  paths = [ unwrapped ];
+  paths = [ bun-unwrapped ];
 
   nativeBuildInputs = lib.optionals stdenv.hostPlatform.isLinux [ makeBinaryWrapper ];
 
@@ -30,11 +27,12 @@ symlinkJoin {
   '';
 
   passthru = {
-    inherit unwrapped;
+    unwrapped = bun-unwrapped;
+    inherit (bun-unwrapped) tests;
   };
 
   meta = {
-    inherit (unwrapped.meta)
+    inherit (bun-unwrapped.meta)
       changelog
       description
       homepage
@@ -49,6 +47,6 @@ symlinkJoin {
     hydraPlatforms = [ ];
 
     # Prefer the wrapper when both packages are installed in the same profile.
-    priority = (unwrapped.meta.priority or lib.meta.defaultPriority) - 1;
+    priority = (bun-unwrapped.meta.priority or lib.meta.defaultPriority) - 1;
   };
 }
