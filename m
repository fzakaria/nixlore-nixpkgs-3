From: "9bingyin" <realbingyin@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 15/16] bun: 1.4.5 -> 1.5.0
Date: Sat, 22 Aug 2026 12:53:57 +0000
Message-ID: <555390.patch.88bcf33c8f42@nixpkgs.nixlore.dev>
In-Reply-To: <555390@nixpkgs.nixlore.dev>
References: <555390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555390/commits/88bcf33c8f42f04658fb31592e83cb3d14cb0d04
X-GitHub-Login: 9bingyin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260822125357.G3fOum31SSQ441j8Jm1Q8UfnFKxWUmCCvh_6dKdlJN8@z>

https://bun.com/blog/bun-v1.5

Assisted-by: pi (GPT-6.3 Astra)
---
 pkgs/by-name/bu/bun-unwrapped/bootstrap.nix   |  74 ++++
 .../fix-build-with-rust-1.100.patch           | 101 ++++++
 pkgs/by-name/bu/bun-unwrapped/package.nix     | 193 ++++------
 pkgs/by-name/bu/bun-unwrapped/sources.json    | 116 ++----
 .../support-nix-build-environment.patch       |  46 +--
 pkgs/by-name/bu/bun-unwrapped/tests.nix       |  41 +--
 pkgs/by-name/bu/bun-unwrapped/update.mts      | 336 +++++++-----------
 .../bu/bun-unwrapped/use-nix-webkit.patch     |  38 --
 pkgs/by-name/bu/bun-unwrapped/webkit.nix      | 162 ---------
 9 files changed, 420 insertions(+), 687 deletions(-)
 create mode 100644 pkgs/by-name/bu/bun-unwrapped/bootstrap.nix
 create mode 100644 pkgs/by-name/bu/bun-unwrapped/fix-build-with-rust-1.100.patch
 delete mode 100644 pkgs/by-name/bu/bun-unwrapped/use-nix-webkit.patch
 delete mode 100644 pkgs/by-name/bu/bun-unwrapped/webkit.nix

diff --git a/pkgs/by-name/bu/bun-unwrapped/bootstrap.nix b/pkgs/by-name/bu/bun-unwrapped/bootstrap.nix
new file mode 100644
index 000000000000..c38b1e42adee
--- /dev/null
+++ b/pkgs/by-name/bu/bun-unwrapped/bootstrap.nix
@@ -0,0 +1,74 @@
+{
+  lib,
+  stdenvNoCC,
+  stdenv,
+  fetchurl,
+  unzip,
+  patchelf,
+  cctools,
+  rcodesign,
+  darwin,
+  bootstrapVersion,
+  bootstrapAssets,
+}:
+
+let
+  inherit (stdenv) hostPlatform;
+  bootstrapPlatformKey = hostPlatform.system + lib.optionalString hostPlatform.isMusl "-musl";
+  bootstrapAsset = bootstrapAssets.${bootstrapPlatformKey};
+in
+stdenvNoCC.mkDerivation {
+  pname = "bun-bootstrap";
+  version = bootstrapVersion;
+
+  src = fetchurl {
+    url = "https://github.com/oven-sh/bun/releases/download/bun-v${bootstrapVersion}/${bootstrapAsset.name}.zip";
+    inherit (bootstrapAsset) hash;
+  };
+  sourceRoot = bootstrapAsset.name;
+
+  strictDeps = true;
+  nativeBuildInputs = [
+    unzip
+  ]
+  ++ lib.optional hostPlatform.isLinux patchelf
+  ++ lib.optionals hostPlatform.isDarwin [
+    cctools
+    rcodesign
+  ];
+  buildInputs = lib.optional hostPlatform.isDarwin darwin.ICU;
+
+  dontConfigure = true;
+  dontBuild = true;
+
+  installPhase = ''
+    runHook preInstall
+
+    install -Dm755 bun "$out/bin/bun"
+
+    runHook postInstall
+  '';
+
+  postFixup =
+    lib.optionalString hostPlatform.isLinux ''
+      patchelf --set-interpreter '${stdenv.cc.bintools.dynamicLinker}' "$out/bin/bun"
+    ''
+    + lib.optionalString hostPlatform.isDarwin ''
+      '${lib.getExe' cctools "${cctools.targetPrefix}install_name_tool"}' \
+        "$out/bin/bun" \
+        -change /usr/lib/libicucore.A.dylib \
+        '${lib.getLib darwin.ICU}/lib/libicucore.A.dylib'
+      '${lib.getExe rcodesign}' sign \
+        --code-signature-flags linker-signed \
+        "$out/bin/bun"
+    '';
+
+  meta = {
+    mainProgram = "bun";
+    license = lib.licenses.AND [
+      lib.licenses.mit
+      lib.licenses.lgpl21Only
+    ];
+    sourceProvenance = [ lib.sourceTypes.binaryNativeCode ];
+  };
+}
diff --git a/pkgs/by-name/bu/bun-unwrapped/fix-build-with-rust-1.100.patch b/pkgs/by-name/bu/bun-unwrapped/fix-build-with-rust-1.100.patch
new file mode 100644
index 000000000000..9b26445e6182
--- /dev/null
+++ b/pkgs/by-name/bu/bun-unwrapped/fix-build-with-rust-1.100.patch
@@ -0,0 +1,101 @@
+diff --git a/src/bun_alloc/ast_alloc.rs b/src/bun_alloc/ast_alloc.rs
+index e49253d..dad0684 100644
+--- a/src/bun_alloc/ast_alloc.rs
++++ b/src/bun_alloc/ast_alloc.rs
+@@ -451,9 +451,6 @@ unsafe impl Allocator for AstAlloc {
+     }
+ }
+
+-// `Vec::{drain, splice, extract_if}` require it of any allocator but `Global`.
+-impl core::alloc::AllocatorNightly for AstAlloc {}
+-
+ // ── AstVec construction helpers ──────────────────────────────────────────
+ // `Vec<T, A>` has no `Default` / `From<&[T]>` for non-`Global` `A`, so the
+ // 81 `DeclList::default()` / `::from_slice()` etc. call sites need these.
+diff --git a/src/collections/multi_array_list.rs b/src/collections/multi_array_list.rs
+index 49b19d6..8d6fafe 100644
+--- a/src/collections/multi_array_list.rs
++++ b/src/collections/multi_array_list.rs
+@@ -270,7 +270,7 @@ impl<T> Reflected<T> {
+     /// crashes rustc in `Type::of` instead (rust-lang/rust#165150).
+     const COUNT: usize = {
+         assert!(
+-            matches!(type_info::Type::of::<T>().kind, type_info::TypeKind::Struct),
++            matches!(type_info::Type::of::<T>().kind, type_info::TypeKind::Struct(_)),
+             "MultiArrayList<T>: T must be a struct with named fields",
+         );
+         type_info::of::<T>().fields(0)
+diff --git a/src/crash_handler/lib.rs b/src/crash_handler/lib.rs
+index 96edf31..2028e8f 100644
+--- a/src/crash_handler/lib.rs
++++ b/src/crash_handler/lib.rs
+@@ -3027,7 +3027,7 @@ mod draft {
+             // With SIG_DFL installed and the signal unblocked this terminates the process.
+             bun_core::signal::raise(sig);
+             // If we somehow get here, fall through to a guaranteed-fatal trap.
+-            core::intrinsics::abort_immediate();
++            core::intrinsics::abort();
+         }
+         #[cfg(windows)]
+         {
+diff --git a/src/lsquic_sys/lib.rs b/src/lsquic_sys/lib.rs
+index ba755d6..0528476 100644
+--- a/src/lsquic_sys/lib.rs
++++ b/src/lsquic_sys/lib.rs
+@@ -464,7 +464,7 @@ impl EngineCell {
+         unsafe { self.0.get().as_ref() }
+     }
+     pub fn conn_count(&self) -> c_uint {
+-        self.engine().map_or(0, lsquic_engine_conn_count)
++        self.engine().map_or(0, |engine| lsquic_engine_conn_count(engine))
+     }
+     pub fn cid_in_use(&self, cid: &[u8]) -> bool {
+         self.engine().is_some_and(|e| {
+diff --git a/src/runtime/test_runner/expect_deferred.rs b/src/runtime/test_runner/expect_deferred.rs
+index 5b4cac7..8f165bb 100644
+--- a/src/runtime/test_runner/expect_deferred.rs
++++ b/src/runtime/test_runner/expect_deferred.rs
+@@ -798,7 +798,7 @@ impl ExpectDeferred {
+                 continue;
+             }
+             let is_handled = js::promise_get_cached(deferred)
+-                .is_some_and(ExpectDeferred__isHandled);
++                .is_some_and(|promise| ExpectDeferred__isHandled(promise));
+             crate::dispatch::fold(this.abandon(global, deferred, Some(buntest)));
+             if is_handled {
+                 continue;
+diff --git a/src/runtime/test_runner/timers/FakeTimers.rs b/src/runtime/test_runner/timers/FakeTimers.rs
+index 856ea92..1a23f9e 100644
+--- a/src/runtime/test_runner/timers/FakeTimers.rs
++++ b/src/runtime/test_runner/timers/FakeTimers.rs
+@@ -1515,7 +1515,7 @@ fn use_fake_timers(
+         }
+         Flavor::Jest => options
+             .now
+-            .unwrap_or_else(JSMock__getCurrentUnixTimeMs),
++            .unwrap_or_else(|| JSMock__getCurrentUnixTimeMs()),
+     };
+     error_if_reading_globals(global)?;
+     let ended = FakeTimers::install(global, &options, date_now)?;
+diff --git a/src/uws_sys/socket.rs b/src/uws_sys/socket.rs
+index 9c37849..9e9fc73 100644
+--- a/src/uws_sys/socket.rs
++++ b/src/uws_sys/socket.rs
+@@ -329,7 +329,7 @@ impl<'a, const IS_SSL: bool> NewSocketHandler<'a, IS_SSL> {
+     }
+
+     pub fn get_verify_error(&self) -> us_bun_verify_error_t<'static> {
+-        self.with_open_ssl(crate::ssl::us_ssl_socket_verify_error_from_ssl)
++        self.with_open_ssl(|ssl| crate::ssl::us_ssl_socket_verify_error_from_ssl(ssl))
+             .unwrap_or_default()
+     }
+
+@@ -604,7 +604,7 @@ impl<'a, const IS_SSL: bool> NewSocketHandler<'a, IS_SSL> {
+     /// Refuse a bad server chain during the handshake, before the client
+     /// certificate goes out. Client-only; call it before the handshake is driven.
+     pub fn set_inline_reject(&self) {
+-        self.with_open_ssl(crate::ssl::us_ssl_set_inline_reject);
++        self.with_open_ssl(|ssl| crate::ssl::us_ssl_set_inline_reject(ssl));
+     }
+
+     /// Drop the handshake flight that usockets holds across the handshake callback.
diff --git a/pkgs/by-name/bu/bun-unwrapped/package.nix b/pkgs/by-name/bu/bun-unwrapped/package.nix
index 11f53d5b134a..f610938080a5 100644
--- a/pkgs/by-name/bu/bun-unwrapped/package.nix
+++ b/pkgs/by-name/bu/bun-unwrapped/package.nix
@@ -2,27 +2,21 @@
   lib,
   buildPackages,
   pkgsBuildBuild,
-  callPackage,
   callPackages,
   runCommand,
   fetchFromGitHub,
+  fetchgit,
+  perl,
+  python3,
   fetchurl,
   installShellFiles,
-  cmake,
-  ninja,
-  go,
-  perl,
   gitMinimal,
-  nasm,
   llvmPackages_23,
   icu,
   sqlite,
   cctools,
   darwin,
   rcodesign,
-  bun-webkit ? callPackage ./webkit.nix {
-    llvmPackages = llvmPackages_23;
-  },
 }:
 
 let
@@ -33,25 +27,33 @@ let
   buildLlvmPackages = buildPackages.llvmPackages_23;
   clangPrefix = buildLlvmPackages.clang.targetPrefix;
   sources = lib.importJSON ./sources.json;
-  inherit (sources)
-    bootstrapAssets
-    nodeModulesHashes
-    revision
-    version
-    ;
+  inherit (sources) nodeModulesHashes version;
 
   inherit (hostPlatform) isDarwin isLinux isMusl;
   isCross = buildPlatform != hostPlatform;
-  bootstrapPlatformKey = buildPlatform.system + lib.optionalString buildPlatform.isMusl "-musl";
   buildClang = pkgsBuildBuild.llvmPackages_23.clang;
 
+  bootstrap = buildPackages.callPackage ./bootstrap.nix {
+    inherit (sources) bootstrapVersion bootstrapAssets;
+  };
+
   # Bun rebuilds std as part of its Rust dependency graph.
   rustSysroot = buildPackages.symlinkJoin {
     name = "bun-rust-sysroot-${rustc.version}";
     paths = [ rustc.unwrapped ];
     postBuild = ''
-      mkdir -p "$out/lib/rustlib/src/rust"
-      ln -s ${rustLibSrc} "$out/lib/rustlib/src/rust/library"
+      library="$out/lib/rustlib/src/rust/library"
+      mkdir -p "$library"
+      cp -R --no-preserve=mode ${rustLibSrc}/. "$library/"
+
+      # rustc 1.100 still projects field 0 on ADT variants during const eval.
+      # Supply a zero-sized field until rust-lang/rust@da0baa24c41d is available.
+      for kind in Struct Enum Union; do
+        substituteInPlace "$library/core/src/mem/type_info.rs" \
+          --replace-fail "    $kind," "    $kind(crate::marker::PhantomData<()>),"
+        substituteInPlace "$library/core/src/field.rs" \
+          --replace-fail "TypeKind::$kind =>" "TypeKind::$kind(_) =>"
+      done
     '';
   };
   rustcWithLibSrc = rustc.override { sysroot = rustSysroot; };
@@ -72,23 +74,19 @@ let
     '';
   };
 
-  bootstrapAsset =
-    bootstrapAssets.${bootstrapPlatformKey}
-      or (throw "Unsupported Bun bootstrap platform: ${bootstrapPlatformKey}");
-
-  # Node modules contain build-time tools such as esbuild, so select them for
-  # the platform that runs the build. Linux installs include both libc variants.
-  nodeModulesHash =
-    nodeModulesHashes.${buildPlatform.system}
-      or (throw "Unsupported Bun node_modules platform: ${buildPlatform.system}");
-
   src = fetchFromGitHub {
     owner = "oven-sh";
     repo = "bun";
-    rev = revision;
+    tag = "bun-v${version}";
     hash = sources.sourceHash;
   };
 
+  webkitSrc = fetchgit {
+    name = "bun-webkit-source";
+    url = "https://github.com/oven-sh/WebKit.git";
+    inherit (sources.webkit) rev hash sparseCheckout;
+  };
+
   # Bun's cache consumes the original archives, not unpacked GitHub sources.
   downloads = map (
     download:
@@ -101,60 +99,6 @@ let
   # Bun stores prefetched archives under the first 32 characters of SHA-256(url).
   cacheKey = download: builtins.substring 0 32 (builtins.hashString "sha256" download.url);
 
-  bootstrap = buildPackages.stdenvNoCC.mkDerivation {
-    pname = "bun-bootstrap";
-    inherit version;
-
-    src = fetchurl {
-      url = "https://github.com/oven-sh/bun/releases/download/bun-v${version}/${bootstrapAsset.name}.zip";
-      inherit (bootstrapAsset) hash;
-    };
-    sourceRoot = bootstrapAsset.name;
-
-    strictDeps = true;
-    nativeBuildInputs = [
-      buildPackages.unzip
-    ]
-    ++ lib.optional buildPlatform.isLinux buildPackages.patchelf
-    ++ lib.optionals buildPlatform.isDarwin [
-      buildPackages.cctools
-      buildPackages.rcodesign
-    ];
-    buildInputs = lib.optional buildPlatform.isDarwin buildPackages.darwin.ICU;
-
-    dontConfigure = true;
-    dontBuild = true;
-
-    installPhase = ''
-      runHook preInstall
-
-      install -Dm755 bun "$out/bin/bun"
-
-      runHook postInstall
-    '';
-
-    # The bootstrap runs on buildPlatform, so use buildPackages for its fixups.
-    postFixup =
-      lib.optionalString buildPlatform.isLinux ''
-        if patchelf --print-interpreter "$out/bin/bun" >/dev/null 2>&1; then
-          patchelf \
-            --set-interpreter '${buildPackages.stdenv.cc.bintools.dynamicLinker}' \
-            "$out/bin/bun"
-        fi
-      ''
-      + lib.optionalString buildPlatform.isDarwin ''
-        '${lib.getExe' buildPackages.cctools "${buildPackages.cctools.targetPrefix}install_name_tool"}' \
-          "$out/bin/bun" \
-          -change /usr/lib/libicucore.A.dylib \
-          '${lib.getLib buildPackages.darwin.ICU}/lib/libicucore.A.dylib'
-        '${lib.getExe buildPackages.rcodesign}' sign \
-          --code-signature-flags linker-signed \
-          "$out/bin/bun"
-      '';
-
-    meta.sourceProvenance = [ lib.sourceTypes.binaryNativeCode ];
-  };
-
   # Keep these directories in sync with nodeModulesDirs in update.mts and
   # emitPackageInstall() calls in upstream codegen.ts.
   nodeModules = buildPackages.stdenvNoCC.mkDerivation {
@@ -190,6 +134,7 @@ let
       cp -R --parents \
         node_modules \
         packages/bun-error/node_modules \
+        packages/bun-types/node_modules \
         src/node-fallbacks/node_modules \
         "$out"
 
@@ -198,7 +143,8 @@ let
 
     outputHashMode = "recursive";
     outputHashAlgo = "sha256";
-    outputHash = nodeModulesHash;
+    # Build-time tools such as esbuild run on the build platform.
+    outputHash = nodeModulesHashes.${buildPlatform.system};
   };
 
   buildPrefetch = runCommand "bun-build-prefetch-${version}" { } ''
@@ -234,17 +180,19 @@ stdenv.mkDerivation (finalAttrs: {
   __structuredAttrs = true;
 
   patches = [
-    # Review after upstream changes dependency installs, Linux targets, or
-    # host tool discovery.
+    # Use Nix-provided dependencies, cross compilers and Darwin linker instead
+    # of installing packages or relying on upstream's CI toolchains.
     ./support-nix-build-environment.patch
 
-    # Keep this bridge in sync with build() and provides() in webkit.ts.
-    ./use-nix-webkit.patch
+    # Adapt Bun's nightly APIs to Rust 1.100. Remove the TypeKind change together
+    # with the private sysroot workaround once rustc includes this fix:
+    # https://github.com/rust-lang/rust/commit/da0baa24c41da903b35aa146503e4261ffe26aaa
+    ./fix-build-with-rust-1.100.patch
   ];
 
   disallowedReferences = [
     bootstrap
-    bun-webkit
+    webkitSrc
   ];
 
   depsBuildBuild = lib.optionals (isLinux && isCross) [
@@ -254,17 +202,14 @@ stdenv.mkDerivation (finalAttrs: {
   nativeBuildInputs = [
     bootstrap
     installShellFiles
-    cmake
-    ninja
-    go
-    perl
     gitMinimal
+    perl
+    python3
     buildLlvmPackages.llvm
     buildLlvmPackages.lld
     rustcWithLibSrc
     cargo
   ]
-  ++ lib.optional hostPlatform.isx86_64 nasm
   ++ lib.optionals isDarwin [
     cctools
     darwin.bootstrap_cmds
@@ -273,14 +218,12 @@ stdenv.mkDerivation (finalAttrs: {
 
   # nixpkgs removes SQLite headers from apple-sdk. Bun uses the header while
   # compiling, then loads macOS libsqlite3.dylib at runtime.
-  buildInputs = [
-    bun-webkit
-  ]
-  ++ lib.optionals isLinux [ icu ]
-  ++ lib.optionals isDarwin [
-    darwin.ICU
-    (lib.getDev sqlite)
-  ];
+  buildInputs =
+    lib.optional isLinux icu
+    ++ lib.optionals isDarwin [
+      darwin.ICU
+      (lib.getDev sqlite)
+    ];
 
   # Executables produced by `bun build --compile` link against ICU. Propagate
   # its library output so downstream fixup hooks can resolve that dependency.
@@ -297,15 +240,10 @@ stdenv.mkDerivation (finalAttrs: {
   hardeningDisable = [ "fortify" ];
 
   env = {
-    GIT_SHA = revision;
-    NIX_CFLAGS_COMPILE = lib.concatStringsSep " " [
-      # Use zlib for compressed debug sections.
-      "-gz=zlib"
-      # WebKit is native code; its lambda types are invisible to ThinLTO.
-      "-fno-whole-program-vtables"
-      # Keep the build-only WebKit output out of the Bun runtime closure.
-      "-ffile-prefix-map=${bun-webkit}=build/release/deps/webkit"
-    ];
+    # Release archives have no .git directory for bun --revision.
+    GIT_SHA = sources.revision;
+    # Use zlib for compressed debug sections.
+    NIX_CFLAGS_COMPILE = "-gz=zlib";
     NIX_LDFLAGS = lib.concatStringsSep " " (
       lib.optionals isLinux [
         "--disable-new-dtags"
@@ -319,7 +257,6 @@ stdenv.mkDerivation (finalAttrs: {
       # https://github.com/oven-sh/bun/issues/40107
       ++ lib.optionals isDarwin [ "-rename_segment __DATA_DIRTY __DATA" ]
     );
-    BUN_WEBKIT_DIR = bun-webkit;
     BUN_NIX_BUILD_ABI = lib.optionalString buildPlatform.isLinux (
       if buildPlatform.isMusl then "musl" else "gnu"
     );
@@ -327,12 +264,13 @@ stdenv.mkDerivation (finalAttrs: {
 
     # Upstream uses nightly-only Rust compiler options.
     RUSTC_BOOTSTRAP = 1;
-    # Bun still declares allocator_api, while Rust 1.100's std already declares allocator_ext.
     NIX_RUSTFLAGS = lib.concatStringsSep " " [
-      "-Zcrate-attr=feature(allocator_ext)"
-      "-A stable-features"
-      "-A unused-features"
+      # Bun returns mutable borrows from loops in bun_core and bun_collections.
+      "-Zpolonius=next"
+      # Rust 1.100 gates custom allocator Vec operations in the parser and React compiler.
+      "-Zcrate-attr=feature(optimize_attribute,allocator_ext)"
       "-A duplicate-features"
+      "-A unused-features"
     ];
     BUN_BUILD_PREFETCH_DIR = buildPrefetch;
     BUN_TOOLCHAIN_LLVM = llvmToolchain;
@@ -341,13 +279,8 @@ stdenv.mkDerivation (finalAttrs: {
   };
 
   preBuild = ''
-    cp -R "${nodeModules}/node_modules" node_modules
-    cp -R "${nodeModules}/packages/bun-error/node_modules" packages/bun-error/node_modules
-    cp -R "${nodeModules}/src/node-fallbacks/node_modules" src/node-fallbacks/node_modules
-    chmod -R u+w \
-      node_modules \
-      packages/bun-error/node_modules \
-      src/node-fallbacks/node_modules
+    cp -R "${nodeModules}/." .
+    chmod -R u+w node_modules packages/{bun-error,bun-types}/node_modules src/node-fallbacks/node_modules
 
     export HOME="$TMPDIR/home"
     export BUN_INSTALL="$TMPDIR/bun-install"
@@ -367,6 +300,10 @@ stdenv.mkDerivation (finalAttrs: {
   buildPhase = ''
     runHook preBuild
 
+    # WebKit embeds relative source paths that bypass -ffile-prefix-map.
+    mkdir -p vendor
+    cp -R ${webkitSrc} vendor/WebKit
+
     buildArgs=(
       --os=${hostPlatform.parsed.kernel.name}
       --arch=${if hostPlatform.isAarch64 then "aarch64" else "x64"}
@@ -455,7 +392,6 @@ stdenv.mkDerivation (finalAttrs: {
 
   passthru = {
     updateScript = ./update.mts;
-    webkit = bun-webkit;
     tests = lib.optionalAttrs (!isCross) (
       callPackages ./tests.nix {
         bun-unwrapped = finalAttrs.finalPackage;
@@ -467,14 +403,15 @@ stdenv.mkDerivation (finalAttrs: {
 
   meta = {
     homepage = "https://bun.sh";
-    changelog = "https://bun.sh/blog/bun-v${version}";
+    changelog = "https://bun.sh/blog/bun-v${finalAttrs.version}";
     description = "Incredibly fast JavaScript runtime, bundler, transpiler and package manager – all in one";
     longDescription = ''
       All in one fast & easy-to-use tool. Instead of 1,000 node_modules for development, you only need bun.
     '';
-    license = with lib.licenses; [
-      mit # Bun core
-      lgpl21Only # JavaScriptCore and WebKit
+    # See LICENSE.md for the statically linked libraries.
+    license = lib.licenses.AND [
+      lib.licenses.mit # Bun
+      lib.licenses.lgpl21Only # JavaScriptCore and TinyCC
     ];
     maintainers = [
       lib.maintainers.DAlperin
diff --git a/pkgs/by-name/bu/bun-unwrapped/sources.json b/pkgs/by-name/bu/bun-unwrapped/sources.json
index b9dffb3855c6..d48d8c7c0856 100644
--- a/pkgs/by-name/bu/bun-unwrapped/sources.json
+++ b/pkgs/by-name/bu/bun-unwrapped/sources.json
@@ -1,90 +1,41 @@
 {
-  "version": "1.4.5",
-  "revision": "a7733435cf40429e3b35c36072769df2052b80f1",
-  "sourceHash": "sha256-tDQ+U/bA2MWRZZHlLu0VcFoXb/lCODUk95D8jeNqwws=",
-  "cargoHash": "sha256-+ZSnARdGQBVSmKwkmm5xgt08zOKcl9E2bHMeEAciIYQ=",
+  "version": "1.5.0",
+  "revision": "9749a871ac9f4fec0bc51eea60116890314e5e37",
+  "sourceHash": "sha256-TGMZIyWfB+J/pGqP15LZQKjpvW2awTa/CwarJgpSvEw=",
+  "cargoHash": "sha256-yTgdraFy29PsCUiudhIqopf0cqpx02m+TvN1UUrKKI0=",
+  "bootstrapVersion": "1.4.4",
   "bootstrapAssets": {
     "aarch64-darwin": {
       "name": "bun-darwin-aarch64",
-      "hash": "sha256-tda8LhPK8U5XyJZh6J79Bz/xYWW0G/5DiCYWQQYJzRA="
+      "hash": "sha256-wkDX8My5DCY6hJ/NsJt+5iYw2SE0jtaq/ahrnVd7xRA="
     },
     "aarch64-linux": {
       "name": "bun-linux-aarch64",
-      "hash": "sha256-GGVqO/DqVkH1eWrkITt1JVV5pwoP3tLzN5M3hVaM34Q="
+      "hash": "sha256-uqa7NvUdblhWHgK76oJQOKnfRU9nPW13bou/hvjHhQ4="
     },
     "aarch64-linux-musl": {
       "name": "bun-linux-aarch64-musl",
-      "hash": "sha256-1lV2XToMD99wfifHqhpPLITxu8H3Wdt+bj08W+QUOWw="
+      "hash": "sha256-V/AbAqxxE8Yck18o84wuq4SePJcNqyH4tkCoex72UAk="
     },
     "x86_64-linux": {
       "name": "bun-linux-x64-baseline",
-      "hash": "sha256-3LI6GKHC//EtV7zvaW27tC62f94p9DgW7LWVRZokxGM="
+      "hash": "sha256-4ERutVmVdy65iUvrrppr42jZhai5Jx7hJEhvmUbu3XY="
     },
     "x86_64-linux-musl": {
       "name": "bun-linux-x64-musl-baseline",
-      "hash": "sha256-lvuUEI7thy/2I+05AH1rVpmoOl0Ahvz7qEkhwYFF4+Y="
+      "hash": "sha256-bpw3CYspOSCu0ov7UaskDibSO/3Zu/7LOtQorBZlSbw="
     }
   },
   "nodeModulesHashes": {
-    "aarch64-darwin": "sha256-NrFnj+BuXtdQN13HdRLM5BRYcOsGMJIBaBkkChZ+Hyg=",
-    "aarch64-linux": "sha256-ZHFgUaw1q2dBKApNfmZRyeDoEEM5Uw3mnwVkrvPD3X8=",
-    "x86_64-linux": "sha256-PncRz9AfubyfDkvJUaMYb39ceMftHc5xipG8yqqUukU="
+    "aarch64-darwin": "sha256-uqRNmBP7tTv94h6foAoEybF1Xf2IcX0obq4zvdnvSn0=",
+    "aarch64-linux": "sha256-flqkBQfiXDzo5xtDo/eGaePfSGesNcQuNH6Yq9g1/XI=",
+    "x86_64-linux": "sha256-NDz7RIQy/1pFExlXcUPLCBh8DtTO/cmjJbmfJ1bqYnI="
   },
   "downloads": [
     {
-      "name": "picohttpparser",
-      "url": "https://github.com/h2o/picohttpparser/archive/f4d94b48b31e0abae029ebeafcfd9ca0680ede58.tar.gz",
-      "hash": "sha256-vXc/rR4sZTK3pl72tg3sNhKj5WbjyEQnLMLLq4ncfpw="
-    },
-    {
-      "name": "zlib",
-      "url": "https://github.com/zlib-ng/zlib-ng/archive/12731092979c6d07f42da27da673a9f6c7b13586.tar.gz",
-      "hash": "sha256-oNKl0SLIS1ank6FVOpwzJ/sut0ab96hreePHvl2S6NY="
-    },
-    {
-      "name": "zstd",
-      "url": "https://github.com/facebook/zstd/archive/f8745da6ff1ad1e7bab384bd1f9d742439278e99.tar.gz",
-      "hash": "sha256-SwvR8M+yXmG5EDw18nOVUw/1tMDSUToA/XRYSehepSw="
-    },
-    {
-      "name": "brotli",
-      "url": "https://github.com/google/brotli/archive/db24a98aed38a16de78cc05ca15cdd8dc2a0d92d.tar.gz",
-      "hash": "sha256-ETuWhd/BTdLzNg0HcoMmbuwvvfsP4+VgDxG+FR2g1o4="
-    },
-    {
-      "name": "libdeflate",
-      "url": "https://github.com/ebiggers/libdeflate/archive/92e6a0db9fa848d742f9eb286c92afc60f2c3dda.tar.gz",
-      "hash": "sha256-r1ZJgUmCf1pePx/7ZTx5yMdVV/PcLK9gAsrDilm4RLc="
-    },
-    {
-      "name": "libarchive",
-      "url": "https://github.com/libarchive/libarchive/archive/27cbc7827172698143e440801fc0ba39ccb4f1f5.tar.gz",
-      "hash": "sha256-gemB7/R0baTIDmYi3IJ7Iy5jM/8uJzIKbuj96GyJG5I="
-    },
-    {
-      "name": "libjpeg-turbo",
-      "url": "https://github.com/libjpeg-turbo/libjpeg-turbo/archive/c85e6b905bf237038faa936dab160ebfc5da0344.tar.gz",
-      "hash": "sha256-RSCaPzFe1hVtrI1/pFG4vmLYPy2qVYHLa5Tunz+Cz28="
-    },
-    {
-      "name": "libspng",
-      "url": "https://github.com/randy408/libspng/archive/fb768002d4288590083a476af628e51c3f1d47cd.tar.gz",
-      "hash": "sha256-1laBMpDXCnULaedoMj/zs4da34wujC/bTlfKFGer+Go="
-    },
-    {
-      "name": "libwebp",
-      "url": "https://github.com/webmproject/libwebp/archive/b7e29b9d75bd31422b00c2a446d49d7af06c328d.tar.gz",
-      "hash": "sha256-dvuJtEVP8hYbsMyiz4MuGbi0ABsO9C+8wrSkN8lFsrY="
-    },
-    {
-      "name": "cares",
-      "url": "https://github.com/c-ares/c-ares/archive/0b88066f79ac9745d6819899f1794df91b73c873.tar.gz",
-      "hash": "sha256-NwfBPFahZMqE0Y14AMfvtfwjq3O3SmejQGNmfr+66W4="
-    },
-    {
-      "name": "hdrhistogram",
-      "url": "https://github.com/HdrHistogram/HdrHistogram_c/archive/18c7a324383dded1451d15621cd018b0048057d0.tar.gz",
-      "hash": "sha256-QnKQwgZ+xMkZYy+bo3LsKqyQBUGFePMu85LbX5ihKjI="
+      "name": "nodejs",
+      "url": "https://nodejs.org/dist/v26.12.1/node-v26.12.1-headers.tar.gz",
+      "hash": "sha256-qYPNzqluhdE3ubgHzHdrtVZPyePhyRhdWbv6p4Hv0I8="
     },
     {
       "name": "highway",
@@ -101,21 +52,11 @@
       "url": "https://github.com/sru-systems/rust-argon2/archive/ed81866f163f0c7026aa6fd8388adf37242eb32a.tar.gz",
       "hash": "sha256-53x5dETxkfr0iNScdsT0XBCz2SdeA2TuELbQXPvle68="
     },
-    {
-      "name": "lshpack",
-      "url": "https://github.com/litespeedtech/ls-hpack/archive/cf0f70dd10b352194c97448eb5d00b4aa484f531.tar.gz",
-      "hash": "sha256-sTjY/HHl9/NTtXhJQs8IrVcFDXsyESHwlWJ/aWdX+fg="
-    },
     {
       "name": "lsqpack",
       "url": "https://github.com/litespeedtech/ls-qpack/archive/91567706c41c0d97ab8dc576873ecd472d7869fa.tar.gz",
       "hash": "sha256-Ho96aamu45cMs/qPvCLi3wC32vjytR2vNfUAAebGlDw="
     },
-    {
-      "name": "mimalloc",
-      "url": "https://github.com/oven-sh/mimalloc/archive/92ef6587c57b262f6e6abf513f7776a2f8d12aeb.tar.gz",
-      "hash": "sha256-HnCLFzC5ayG52q1DzWexDLSvE4pz2vVJ21/cDKrGlRA="
-    },
     {
       "name": "tinycc",
       "url": "https://github.com/oven-sh/tinycc/archive/05f0fafaa3be31e31d7b4b5c17dc60f62c991171.tar.gz",
@@ -123,37 +64,22 @@
     },
     {
       "name": "boringssl",
-      "url": "https://github.com/oven-sh/boringssl/archive/fe703e9faa3bfd22b04eb192066856557b7e015c.tar.gz",
-      "hash": "sha256-pShCjso2F2SmCj+C9jcjm/Rtw2t9WwNQCthwZ1480C8="
+      "url": "https://github.com/oven-sh/boringssl/archive/3b0ec9f1c48faf732ff266a876053a503da3cb2d.tar.gz",
+      "hash": "sha256-9G6y/74jeV0RuBHshwwNRAqb0iD0eDWUJqL3HTeLJk0="
     },
     {
       "name": "lsquic",
       "url": "https://github.com/litespeedtech/lsquic/archive/f52c00172e04f9b889ab9e28d21e5d1805133cfb.tar.gz",
       "hash": "sha256-xWmzxItZ89+guOjv3hgcWZMXt7lp6YGK17fDeTHjtRQ="
-    },
-    {
-      "name": "nodejs-headers",
-      "url": "https://nodejs.org/dist/v26.3.0/node-v26.3.0-headers.tar.gz",
-      "hash": "sha256-/KETxdWt2L+xqjESmiSsuNSappqzwiosxWmuyIlgUm0="
     }
   ],
   "webkit": {
-    "rev": "d6375c72affe0f70222cdcb45012b10f0bf3a9d5",
-    "version": "0-unstable-2026-10-21",
-    "hash": "sha256-4DYGZfawinUre+Wo/JgpiR1ipXwtxxnqqFD6gRv+YAI=",
+    "rev": "98ba5155977261a0fdb17431816ab17b7fff031b",
+    "hash": "sha256-YrntrjNS7vPgm/4ljyTSSoyJjqXErzW3Wqi1DAH+u1o=",
     "sparseCheckout": [
-      "Configurations",
-      "Source/cmake",
       "Source/JavaScriptCore",
       "Source/WTF",
-      "Source/bmalloc",
-      "Source/ThirdParty/capstone",
-      "Source/ThirdParty/gmock",
-      "Source/ThirdParty/gtest",
-      "Source/ThirdParty/unifdef",
-      "Source/ThirdParty/xdgmime",
-      "Tools/Scripts",
-      "WebKitLibraries"
+      "Source/bmalloc"
     ]
   }
 }
diff --git a/pkgs/by-name/bu/bun-unwrapped/support-nix-build-environment.patch b/pkgs/by-name/bu/bun-unwrapped/support-nix-build-environment.patch
index 0c90827229da..176d95b4ea9e 100644
--- a/pkgs/by-name/bu/bun-unwrapped/support-nix-build-environment.patch
+++ b/pkgs/by-name/bu/bun-unwrapped/support-nix-build-environment.patch
@@ -1,21 +1,25 @@
 diff --git a/scripts/build/codegen.ts b/scripts/build/codegen.ts
-index 40556b1..ff4a94b 100644
+index c62da28..21a51e3 100644
 --- a/scripts/build/codegen.ts
 +++ b/scripts/build/codegen.ts
-@@ -158,7 +158,7 @@ export function registerCodegenRules(n: Ninja, cfg: CodegenFields): void {
-   n.rule("bun_install", {
-     command: hostWin
-       ? `cmd /c "cd /d $dir && ${bun} install --frozen-lockfile && ${touch} $stamp"`
--      : `cd $dir && ${bun} install --frozen-lockfile && ${touch} $stamp`,
-+      : `touch $stamp`,
-     description: "install $dir",
-     restat: true,
-     // bun install can be memory-hungry and grabs a lockfile; serialize.
+@@ -303,6 +303,12 @@ function emitPackageInstall(n: Graph, cfg: CodegenFields, pkgDir: string): strin
+   const stampName = pkgDir.replace(/[^A-Za-z0-9]+/g, "_");
+   const stamp = resolve(cfg.buildDir, "stamps", `install_${stampName}.stamp`);
+
++  // Nix already installed these packages offline; treat them as inputs.
++  if (rule === "bun_install") {
++    n.phony(stamp, [...inputs, ...depPackageJsons]);
++    return stamp;
++  }
++
+   n.build({
+     outputs: [stamp],
+     implicitOutputs: depPackageJsons,
 diff --git a/scripts/build/config.ts b/scripts/build/config.ts
-index e32ce31..6d11736 100644
+index 5afad82..1309a70 100644
 --- a/scripts/build/config.ts
 +++ b/scripts/build/config.ts
-@@ -556,6 +556,8 @@ export function detectHost(): Host {
+@@ -661,6 +661,8 @@ export function detectHost(): Host {
   * so it must be requested explicitly via --abi=android.
   */
  export function detectLinuxAbi(): Abi {
@@ -23,8 +27,8 @@ index e32ce31..6d11736 100644
 +  if (nixAbi === "musl" || nixAbi === "gnu") return nixAbi;
    return existsSync("/etc/alpine-release") ? "musl" : "gnu";
  }
- 
-@@ -1169,7 +1171,7 @@ export function resolveConfig(partial: PartialConfig, toolchain: Toolchain): Con
+
+@@ -1347,7 +1349,7 @@ export function resolveConfig(partial: PartialConfig, toolchain: Toolchain): Con
        sysroot = detectLinuxMuslSysroot(arch);
        if (sysroot !== undefined || isCross) {
          crossTarget = `${llvmArch}-alpine-linux-musl`;
@@ -33,7 +37,7 @@ index e32ce31..6d11736 100644
            const p = locations.muslSysroot[arch];
            throw new BuildError(`--os=linux --arch=${arch} --abi=musl requires a musl sysroot when cross-compiling`, {
              hint: `Set LINUX_MUSL_SYSROOT or provision ${p} (see the muslSysroot tool of scripts/build/ci-images/spec.ts).`,
-@@ -1185,7 +1187,7 @@ export function resolveConfig(partial: PartialConfig, toolchain: Toolchain): Con
+@@ -1363,7 +1365,7 @@ export function resolveConfig(partial: PartialConfig, toolchain: Toolchain): Con
            : detectLinuxGlibcSysroot(arch);
        if (sysroot !== undefined || isCross) {
          crossTarget = `${llvmArch}-linux-gnu`;
@@ -43,10 +47,10 @@ index e32ce31..6d11736 100644
            throw new BuildError(`--os=linux --arch=${arch} --abi=gnu cross-compile requires a glibc sysroot`, {
              hint: `Set LINUX_GLIBC_SYSROOT or provision ${p} (see the glibcSysroot tool of scripts/build/ci-images/spec.ts).`,
 diff --git a/scripts/build/flags.ts b/scripts/build/flags.ts
-index 5b322de..8da1505 100644
+index e189669..adb56d0 100644
 --- a/scripts/build/flags.ts
 +++ b/scripts/build/flags.ts
-@@ -1155,14 +1155,6 @@ export const linkerFlags: Flag[] = [
+@@ -1268,14 +1268,6 @@ export const linkerFlags: Flag[] = [
      when: c => c.darwin && linksWithLld(c),
      desc: "macOS cross-link: fold identical address-insignificant functions (release)",
    },
@@ -62,10 +66,10 @@ index 5b322de..8da1505 100644
      // Cross-link from a non-darwin host: same pattern as Android/FreeBSD —
      // target triple + explicit linker. -isysroot is added by the deployment-
 diff --git a/scripts/build/rust/units.ts b/scripts/build/rust/units.ts
-index 46efb00..6f7660e 100644
+index fa7f870..3801528 100644
 --- a/scripts/build/rust/units.ts
 +++ b/scripts/build/rust/units.ts
-@@ -593,6 +593,8 @@ function buildScriptRunManifest(ctx: ManifestContext, unit: RustUnit): BuildScri
+@@ -616,6 +616,8 @@ function buildScriptRunManifest(ctx: ManifestContext, unit: RustUnit): BuildScri
    const env: Record<string, string> = {
      ...ctx.baseEnv,
      ...packageEnv(unit.pkg, ctx.cargo),
@@ -75,10 +79,10 @@ index 46efb00..6f7660e 100644
      TARGET: info.triple,
      HOST: plan.rustc.host,
 diff --git a/scripts/build/tools.ts b/scripts/build/tools.ts
-index dfdc117..ac426c6 100644
+index 2383ea9..ef0f86c 100644
 --- a/scripts/build/tools.ts
 +++ b/scripts/build/tools.ts
-@@ -584,9 +584,9 @@ export function resolveLlvmToolchain(
+@@ -589,9 +589,9 @@ export function resolveLlvmToolchain(
    // host, cc/cxx are clang-cl (which defaults to a *-windows-msvc triple,
    // emits COFF, and can't drive an ELF link) — host tools must stay on plain
    // clang/clang++.
diff --git a/pkgs/by-name/bu/bun-unwrapped/tests.nix b/pkgs/by-name/bu/bun-unwrapped/tests.nix
index a1f0e94f311d..57333faa7fbd 100644
--- a/pkgs/by-name/bu/bun-unwrapped/tests.nix
+++ b/pkgs/by-name/bu/bun-unwrapped/tests.nix
@@ -3,12 +3,8 @@
   stdenv,
   runCommand,
   darwin,
-  cmake,
-  ninja,
-  nasm,
-  perl,
-  gitMinimal,
   llvmPackages,
+  gitMinimal,
   bootstrap,
   rustcWithLibSrc,
   cargo,
@@ -17,23 +13,7 @@
 
 let
   inherit (bun-unwrapped) version src;
-  inherit (stdenv.hostPlatform) isDarwin isLinux;
-
-  rustTestConfig = builtins.toFile "bun-rust-unit-configure.json" (
-    builtins.toJSON {
-      profile = "release";
-      overrides = {
-        os = stdenv.hostPlatform.parsed.kernel.name;
-        arch = if stdenv.hostPlatform.isAarch64 then "aarch64" else "x64";
-        canary = false;
-        webkit = "prebuilt";
-        staticLibatomic = false;
-      }
-      // lib.optionalAttrs isLinux {
-        abi = if stdenv.hostPlatform.isMusl then "musl" else "gnu";
-      };
-    }
-  );
+  inherit (stdenv.hostPlatform) isDarwin;
 in
 {
   rust-unit = stdenv.mkDerivation {
@@ -45,17 +25,13 @@ in
     strictDeps = true;
     nativeBuildInputs = [
       bootstrap
+      gitMinimal
       rustcWithLibSrc
       cargo
-      cmake
-      ninja
-      perl
-      gitMinimal
       llvmPackages.clang
       llvmPackages.llvm
       llvmPackages.lld
-    ]
-    ++ lib.optional stdenv.hostPlatform.isx86_64 nasm;
+    ];
     env = {
       inherit (bun-unwrapped.env)
         GIT_SHA
@@ -73,9 +49,8 @@ in
     buildPhase = ''
       runHook preBuild
 
-      # Replay configure without downloading upstream's optional Ninja fork.
-      bun scripts/build.ts --config-file=${rustTestConfig}
-      ninja -C build/release -j"$NIX_BUILD_CORES" clone-lolhtml clone-rust-argon2
+      bun scripts/build.ts --profile=release --canary=off --static-libatomic=off \
+        --target=clone-lolhtml --target=clone-rust-argon2 -j"$NIX_BUILD_CORES"
 
       runHook postBuild
     '';
@@ -86,7 +61,9 @@ in
 
       export BUN_CODEGEN_DIR="$PWD/build/release/codegen"
       # Pool tests share drop counters with thread-local cleanup.
-      cargo test --offline --locked -p bun_collections --lib -j"$NIX_BUILD_CORES" -- --test-threads=1
+      CARGO_PROFILE_DEV_PANIC=unwind cargo test --offline --locked \
+        -Zbuild-std --target ${stdenv.hostPlatform.rust.rustcTarget} \
+        -p bun_collections --lib -j"$NIX_BUILD_CORES" -- --test-threads=1
 
       runHook postCheck
     '';
diff --git a/pkgs/by-name/bu/bun-unwrapped/update.mts b/pkgs/by-name/bu/bun-unwrapped/update.mts
index e25ddfc285ba..3fa5af5bc622 100755
--- a/pkgs/by-name/bu/bun-unwrapped/update.mts
+++ b/pkgs/by-name/bu/bun-unwrapped/update.mts
@@ -2,11 +2,10 @@
 /*
 #!nix-shell -i node -p cacert coreutils git nix nix-prefetch-git nodejs
 */
-import { execFile, execFileSync, spawnSync } from "node:child_process";
+import { execFile, execFileSync } from "node:child_process";
 import {
   mkdirSync,
   mkdtempSync,
-  readdirSync,
   readFileSync,
   rmSync,
   writeFileSync,
@@ -58,7 +57,6 @@ interface BootstrapPin {
 
 interface WebKitPin {
   rev: string;
-  version: string;
   hash: string;
   sparseCheckout: string[];
 }
@@ -68,6 +66,7 @@ interface Sources {
   revision: string;
   sourceHash: string;
   cargoHash: string;
+  bootstrapVersion: string;
   bootstrapAssets: Record<string, BootstrapPin>;
   nodeModulesHashes: Record<string, string>;
   downloads: (Archive & { hash: string })[];
@@ -169,112 +168,53 @@ function fetchStableReleases(): Map<string, string> {
   return releases;
 }
 
-function resolveConstant(
-  text: string,
-  expression: string,
-  source: string,
-): string {
-  const value = expression.trim();
-  if (value.startsWith('"')) {
-    const literal: unknown = JSON.parse(value);
-    if (typeof literal === "string") return literal;
-  }
-  if (!/^\w+$/.test(value)) {
-    throw new Error(`Invalid constant in ${source}: ${value}`);
-  }
-  return capture(
-    new RegExp(`\\bconst\\s+${value}(?:\\s*:[^=]+)?\\s*=\\s*"([^"]+)"`),
-    text,
-    source,
-  );
-}
-
-function readNodejsHeadersArchive(source: string): Archive {
-  const headersFile = join(source, "scripts/build/deps/nodejs-headers.ts");
-  const text = readFileSync(headersFile, "utf8");
-  const versionExpr = capture(
-    /export const NODEJS_VERSION = ([^;]+);/,
-    text,
-    headersFile,
-  ).trim();
-
-  let nodeVersion: string;
-  if (versionExpr === "pins.nodejs.version") {
-    const ciPins = join(source, "scripts/build/ci-images/spec.ts");
-    nodeVersion = capture(
-      /nodejs:\s*\{\s*version:\s*"([^"]+)"/,
-      readFileSync(ciPins, "utf8"),
-      ciPins,
-    );
-  } else {
-    nodeVersion = resolveConstant(text, versionExpr, headersFile);
-  }
-
-  return {
-    name: "nodejs-headers",
-    url: `https://nodejs.org/dist/v${nodeVersion}/node-v${nodeVersion}-headers.tar.gz`,
+async function readBuildPins(source: string) {
+  const build = join(source, "scripts/build");
+  // config.ts and deps/webkit.ts import each other. Evaluate config first.
+  await import(join(build, "config.ts"));
+  const { pins } = await import(join(build, "ci-images/spec.ts"));
+  const { allDeps } = await import(join(build, "deps/index.ts"));
+  const { WEBKIT_VERSION } = await import(join(build, "deps/webkit.ts"));
+  const { githubArchiveUrl } = await import(join(build, "download.ts"));
+
+  const archives: Archive[] = [];
+  const config = {
+    cwd: source,
+    cacheDir: source,
+    nodejsVersion: pins.nodejs.version,
   };
-}
-
-function readSourceArchives(source: string): Archive[] {
-  const depsDir = join(source, "scripts/build/deps");
-  const archives = new Map<string, Archive>();
-
-  for (const file of readdirSync(depsDir)) {
-    if (!file.endsWith(".ts")) continue;
-    const path = join(depsDir, file);
-    const text = readFileSync(path, "utf8");
-    if (
-      !text.includes('kind: "github-archive"') ||
-      /enabled:\s*cfg\s*=>\s*cfg\.windows\b/.test(text)
-    ) {
-      continue;
+  for (const dep of allDeps) {
+    if (dep.name === "WebKit") continue;
+    const src = dep.source(config);
+    if (src.kind === "github-archive") {
+      archives.push({
+        name: dep.name,
+        url: githubArchiveUrl(src.repo, src.commit),
+      });
+    } else if (src.kind === "prebuilt") {
+      archives.push({ name: dep.name, url: src.url });
+    } else if (src.kind !== "in-tree") {
+      throw new Error(`Unexpected source for ${dep.name}: ${src.kind}`);
     }
-
-    const symbol = capture(/export const (\w+): Dependency/, text, path);
-    const name = capture(/name:\s*"([^"]+)"/, text, path);
-    const repo = capture(/repo:\s*"([^"]+)"/, text, path);
-    const rev = resolveConstant(
-      text,
-      capture(/commit:\s*([^,\n]+)/, text, path),
-      path,
-    );
-    archives.set(symbol, {
-      name,
-      url: `https://github.com/${repo}/archive/${rev}.tar.gz`,
-    });
   }
 
-  const indexFile = join(depsDir, "index.ts");
-  const allDepsBlock = capture(
-    /export const allDeps:[^=]+?=\s*\[(.*?)\];/s,
-    readFileSync(indexFile, "utf8"),
-    indexFile,
-  );
-
-  const downloads: Archive[] = [];
-  for (const [, symbol] of allDepsBlock
-    .replace(/\/\/[^\n]*/g, "")
-    .matchAll(/^\s*(\w+)\s*,/gm)) {
-    const archive = symbol ? archives.get(symbol) : undefined;
-    if (archive) downloads.push(archive);
-  }
-  downloads.push(readNodejsHeadersArchive(source));
-  return downloads;
+  return {
+    archives,
+    bootstrapVersion: pins.bun.version,
+    webkitRev: capture(
+      /^autobuild-([a-f0-9]{40})$/,
+      WEBKIT_VERSION,
+      "WEBKIT_VERSION",
+    ),
+  };
 }
 
 function updateWebKitPin(
-  source: string,
+  rev: string,
   current: WebKitPin,
   force: boolean,
 ): WebKitPin {
-  const webkitFile = join(source, "scripts/build/deps/webkit.ts");
-  const rev = capture(
-    /export const WEBKIT_VERSION = "([^"]+)";/,
-    readFileSync(webkitFile, "utf8"),
-    webkitFile,
-  );
-  if (rev === current.rev && current.version && !force) return current;
+  if (rev === current.rev && !force) return current;
 
   const result = JSON.parse(
     run("nix-prefetch-git", [
@@ -290,18 +230,10 @@ function updateWebKitPin(
     ]),
   ) as Record<string, unknown>;
 
-  const hash = result.hash ?? result.sha256;
-  if (typeof result.date !== "string" || typeof hash !== "string") {
-    throw new Error("nix-prefetch-git returned incomplete WebKit metadata");
+  if (typeof result.hash !== "string") {
+    throw new Error("nix-prefetch-git returned no WebKit hash");
   }
-
-  const day = capture(/^(\d{4}-\d{2}-\d{2})T/, result.date, "WebKit date");
-  return {
-    rev,
-    version: `0-unstable-${day}`,
-    hash,
-    sparseCheckout: current.sparseCheckout,
-  };
+  return { rev, hash: result.hash, sparseCheckout: current.sparseCheckout };
 }
 
 function computeCargoHash(version: string, source: string): string {
@@ -316,109 +248,65 @@ pkgs.rustPlatform.fetchCargoVendor {
   hash = fakeHash;
 }`;
 
-  const result = spawnSync(
-    "nix-build",
-    [
-      "--no-out-link",
-      "--argstr",
-      "version",
-      version,
-      "--argstr",
-      "source",
-      source,
-      "--argstr",
-      "fakeHash",
-      fakeHash,
-      "-E",
-      expr,
-    ],
-    {
+  const args = [
+    "--no-out-link",
+    "--argstr",
+    "version",
+    version,
+    "--argstr",
+    "source",
+    source,
+    "--argstr",
+    "fakeHash",
+    fakeHash,
+    "-E",
+    expr,
+  ];
+  try {
+    execFileSync("nix-build", args, {
       cwd: nixpkgsRoot,
       encoding: "utf8",
+      stdio: "pipe",
       maxBuffer: 16 * 1024 * 1024,
-    },
-  );
-  if (result.error) throw result.error;
-
-  const hash = /got:\s+(sha256-[A-Za-z0-9+/=]+)/.exec(result.stderr)?.[1];
-  if (!hash) {
-    throw new Error(
-      `Cannot determine Cargo vendor hash:\n${result.stdout}${result.stderr}`,
-    );
+    });
+  } catch (error) {
+    // Only the expected fixed-output hash mismatch supplies a new hash.
+    if (
+      error instanceof Error &&
+      "status" in error &&
+      typeof error.status === "number" &&
+      "stderr" in error &&
+      typeof error.stderr === "string"
+    ) {
+      const mismatch =
+        /specified:\s+(\S+)\s+got:\s+(sha256-[A-Za-z0-9+/]{43}=)/.exec(
+          error.stderr,
+        );
+      if (mismatch?.[1] === fakeHash && mismatch[2]) return mismatch[2];
+    }
+    throw error;
   }
-  return hash;
+  throw new Error("Cargo vendor build unexpectedly succeeded with a fake hash");
 }
 
 function buildBootstrap(
   version: string,
   assets: Record<string, BootstrapPin>,
 ): string {
-  const expr = `{ version, bunRepo, assetsJson }:
-let
-  pkgs = import ./. { };
-  inherit (pkgs.stdenv) buildPlatform;
-  platformKey =
-    buildPlatform.system
-    + pkgs.lib.optionalString buildPlatform.isMusl "-musl";
-  assets = builtins.fromJSON assetsJson;
-  asset =
-    assets.\${platformKey}
-      or (throw "Unsupported Bun bootstrap platform: \${platformKey}");
-in
-pkgs.stdenvNoCC.mkDerivation {
-  pname = "bun-update-bootstrap";
-  inherit version;
-  src = pkgs.fetchurl {
-    url = "\${bunRepo}/releases/download/bun-v\${version}/\${asset.name}.zip";
-    inherit (asset) hash;
-  };
-  sourceRoot = asset.name;
-  nativeBuildInputs =
-    [ pkgs.unzip ]
-    ++ pkgs.lib.optional buildPlatform.isLinux pkgs.patchelf
-    ++ pkgs.lib.optionals buildPlatform.isDarwin [
-      pkgs.cctools
-      pkgs.rcodesign
-    ];
-  buildInputs = pkgs.lib.optional buildPlatform.isDarwin pkgs.darwin.ICU;
-  dontConfigure = true;
-  dontBuild = true;
-  installPhase = ''
-    runHook preInstall
-    install -Dm755 bun "$out/bin/bun"
-    runHook postInstall
-  '';
-  postFixup =
-    pkgs.lib.optionalString buildPlatform.isLinux ''
-      if patchelf --print-interpreter "$out/bin/bun" >/dev/null 2>&1; then
-        patchelf --set-interpreter '\${pkgs.stdenv.cc.bintools.dynamicLinker}' "$out/bin/bun"
-      fi
-    ''
-    + pkgs.lib.optionalString buildPlatform.isDarwin ''
-      '\${pkgs.lib.getExe' pkgs.cctools "\${pkgs.cctools.targetPrefix}install_name_tool"}' \\
-        "$out/bin/bun" \\
-        -change /usr/lib/libicucore.A.dylib \\
-        '\${pkgs.lib.getLib pkgs.darwin.ICU}/lib/libicucore.A.dylib'
-      '\${pkgs.lib.getExe pkgs.rcodesign}' sign \\
-        --code-signature-flags linker-signed \\
-        "$out/bin/bun"
-    '';
-  meta.sourceProvenance = [ pkgs.lib.sourceTypes.binaryNativeCode ];
-}`;
-
   return run("nix-build", [
     "--no-out-link",
     "--argstr",
-    "version",
+    "bootstrapVersion",
     version,
     "--argstr",
-    "bunRepo",
-    bunRepo,
-    "--argstr",
     "assetsJson",
     JSON.stringify(assets),
     "-E",
-    expr,
+    `{ bootstrapVersion, assetsJson }:
+      (import ./. {}).callPackage ./pkgs/by-name/bu/bun-unwrapped/bootstrap.nix {
+        inherit bootstrapVersion;
+        bootstrapAssets = builtins.fromJSON assetsJson;
+      }`,
   ]);
 }
 
@@ -459,6 +347,7 @@ function computeNodeModulesHashes(
           "-R",
           "--parents",
           ...nodeModulesDirs.map((dir) => join(dir, "node_modules")),
+          "packages/bun-types/node_modules",
           result,
         ],
         { cwd: checkout },
@@ -511,36 +400,41 @@ async function main(): Promise<void> {
 
   console.log(`Updating Bun ${current.version} -> ${version}`);
   const { hash: sourceHash, storePath: source } = await prefetch(
-    `${bunRepo}/archive/${revision}.tar.gz`,
+    `${bunRepo}/archive/refs/tags/bun-v${version}.tar.gz`,
     true,
   );
+  const { archives, bootstrapVersion, webkitRev } = await readBuildPins(source);
   const cachedDownloads = new Map(
     current.downloads.map((item) => [item.url, item.hash]),
   );
-  const downloads = await mapConcurrent(
-    readSourceArchives(source),
-    4,
-    async (archive) => {
-      const cachedHash = values.force
-        ? undefined
-        : cachedDownloads.get(archive.url);
-      const hash = cachedHash ?? (await prefetch(archive.url)).hash;
-      return { ...archive, hash };
-    },
-  );
+  const downloads = await mapConcurrent(archives, 4, async (archive) => {
+    const cachedHash = values.force
+      ? undefined
+      : cachedDownloads.get(archive.url);
+    const hash = cachedHash ?? (await prefetch(archive.url)).hash;
+    return { ...archive, hash };
+  });
   const bootstrapAssets: Record<string, BootstrapPin> = Object.fromEntries(
     await mapConcurrent(
       Object.entries(bootstrapNames),
       4,
       async ([platform, name]) => {
-        const { hash } = await prefetch(bootstrapUrl(version, name));
+        const cached = current.bootstrapAssets[platform];
+        if (
+          !values.force &&
+          current.bootstrapVersion === bootstrapVersion &&
+          cached?.name === name
+        ) {
+          return [platform, cached] as const;
+        }
+        const { hash } = await prefetch(bootstrapUrl(bootstrapVersion, name));
         return [platform, { name, hash }] as const;
       },
     ),
   );
-  const webkit = updateWebKitPin(source, current.webkit, values.force);
+  const webkit = updateWebKitPin(webkitRev, current.webkit, values.force);
   const cargoHash = computeCargoHash(version, source);
-  const bootstrapDir = buildBootstrap(version, bootstrapAssets);
+  const bootstrapDir = buildBootstrap(bootstrapVersion, bootstrapAssets);
   const nodeModulesHashes = computeNodeModulesHashes(source, bootstrapDir);
 
   const updated: Sources = {
@@ -548,6 +442,7 @@ async function main(): Promise<void> {
     revision,
     sourceHash,
     cargoHash,
+    bootstrapVersion,
     bootstrapAssets,
     nodeModulesHashes,
     downloads,
@@ -557,4 +452,23 @@ async function main(): Promise<void> {
   console.log(`Updated ${sourcesFile}`);
 }
 
-await main();
+try {
+  await main();
+} catch (error) {
+  // Forward child diagnostics without Node's "Command failed" wrapper.
+  if (
+    !(error instanceof Error) ||
+    !("stdout" in error) ||
+    !("stderr" in error)
+  ) {
+    throw error;
+  }
+  const status =
+    "status" in error ? error.status : "code" in error ? error.code : undefined;
+  const signal = "signal" in error ? error.signal : undefined;
+  if (typeof status !== "number" && typeof signal !== "string") throw error;
+  if (typeof error.stdout === "string") process.stdout.write(error.stdout);
+  if (typeof error.stderr === "string") process.stderr.write(error.stderr);
+  if (typeof status === "number") process.exitCode = status;
+  else if (typeof signal === "string") process.kill(process.pid, signal);
+}
diff --git a/pkgs/by-name/bu/bun-unwrapped/use-nix-webkit.patch b/pkgs/by-name/bu/bun-unwrapped/use-nix-webkit.patch
deleted file mode 100644
index fe264d6ef553..000000000000
--- a/pkgs/by-name/bu/bun-unwrapped/use-nix-webkit.patch
+++ /dev/null
@@ -1,38 +0,0 @@
-diff --git a/scripts/build/deps/webkit.ts b/scripts/build/deps/webkit.ts
-index 0e90a21..78bd2c8 100644
---- a/scripts/build/deps/webkit.ts
-+++ b/scripts/build/deps/webkit.ts
-@@ -190,6 +190,14 @@ export const webkit: Dependency = {
-   versionMacro: "WEBKIT",
- 
-   source: cfg => {
-+    if (process.env.BUN_WEBKIT_DIR) {
-+      return {
-+        kind: "prebuilt",
-+        url: `file://${process.env.BUN_WEBKIT_DIR}`,
-+        identity: "nix",
-+        destDir: process.env.BUN_WEBKIT_DIR,
-+      };
-+    }
-     if (cfg.webkit === "prebuilt") {
-       const src: Source = {
-         kind: "prebuilt",
-@@ -222,6 +230,9 @@ export const webkit: Dependency = {
-   },
- 
-   build: cfg => {
-+    if (process.env.BUN_WEBKIT_DIR) {
-+      return { kind: "none" };
-+    }
-     if (cfg.webkit === "prebuilt") {
-       return { kind: "none" };
-     }
-@@ -414,7 +425,7 @@ export const webkit: Dependency = {
-     // Local: paths relative to BUILD dir (headers generated during build).
-     // includes uses ABSOLUTE paths via depBuildDir() — source.ts's
-     // resolve-against-srcDir would point at vendor/WebKit/ (wrong).
--    const buildDir = depBuildDir(cfg, "WebKit");
-+    const buildDir = process.env.BUN_WEBKIT_DIR ?? depBuildDir(cfg, "WebKit");
- 
-     // Lib paths: emitNestedCmake resolves these relative to the build dir's
-     // libSubdir — we set none, so it's buildDir root. But WebKit's libs are
diff --git a/pkgs/by-name/bu/bun-unwrapped/webkit.nix b/pkgs/by-name/bu/bun-unwrapped/webkit.nix
deleted file mode 100644
index f88e14294b8d..000000000000
--- a/pkgs/by-name/bu/bun-unwrapped/webkit.nix
+++ /dev/null
@@ -1,162 +0,0 @@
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
-  sources = lib.importJSON ./sources.json;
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
-  # update.mts updates the revision and hash, not sparseCheckout. Add paths when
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
-    darwin.sigtool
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
-  postPatch = lib.optionalString isDarwin ''
-    substituteInPlace Source/cmake/WebKitMacros.cmake \
-      --replace-fail /usr/bin/codesign \
-        'CODESIGN_ALLOCATE=${cctools}/bin/${cctools.targetPrefix}codesign_allocate codesign'
-  '';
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
-    (lib.cmakeFeature "CMAKE_OSX_DEPLOYMENT_TARGET" llvmPackages.stdenv.hostPlatform.darwinMinVersion)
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
