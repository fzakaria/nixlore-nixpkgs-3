From: "9bingyin" <realbingyin@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/16] bun: 1.3.13 -> 1.4.0, build from source
Date: Sat, 22 Aug 2026 12:53:44 +0000
Message-ID: <555390.patch.225ca6a5be56@nixpkgs.nixlore.dev>
In-Reply-To: <555390@nixpkgs.nixlore.dev>
References: <555390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555390/commits/225ca6a5be56c78f9c94282be1736b1b60be937d
X-GitHub-Login: 9bingyin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260822125344.Ch3QfNk5zYWA1VCQFYYt_FP8NH5BTV9aQKBctCqytUc@z>

- add bun-unwrapped with fixed Bun, WebKit, Cargo and node module sources
- keep bun as a lightweight wrapper for Linux compilation paths
- add an update script and propagate ICU for compiled executables

Assisted-by: pi (GPT-5.6 Sol)
---
 .../build-webkit-from-source.patch            |  55 ++
 pkgs/by-name/bu/bun-unwrapped/package.nix     | 435 ++++++++++++++
 pkgs/by-name/bu/bun-unwrapped/sources.nix     |  96 ++++
 .../support-nix-build-environment.patch       | 102 ++++
 pkgs/by-name/bu/bun-unwrapped/update.py       | 537 ++++++++++++++++++
 pkgs/by-name/bu/bun-unwrapped/webkit.nix      |  25 +
 pkgs/by-name/bu/bun/package.nix               | 147 ++---
 7 files changed, 1287 insertions(+), 110 deletions(-)
 create mode 100644 pkgs/by-name/bu/bun-unwrapped/build-webkit-from-source.patch
 create mode 100644 pkgs/by-name/bu/bun-unwrapped/package.nix
 create mode 100644 pkgs/by-name/bu/bun-unwrapped/sources.nix
 create mode 100644 pkgs/by-name/bu/bun-unwrapped/support-nix-build-environment.patch
 create mode 100755 pkgs/by-name/bu/bun-unwrapped/update.py
 create mode 100644 pkgs/by-name/bu/bun-unwrapped/webkit.nix

diff --git a/pkgs/by-name/bu/bun-unwrapped/build-webkit-from-source.patch b/pkgs/by-name/bu/bun-unwrapped/build-webkit-from-source.patch
new file mode 100644
index 000000000000..1e38e8dde787
--- /dev/null
+++ b/pkgs/by-name/bu/bun-unwrapped/build-webkit-from-source.patch
@@ -0,0 +1,55 @@
+diff --git a/scripts/build/deps/webkit.ts b/scripts/build/deps/webkit.ts
+index 9182233..dd8aaa4 100644
+--- a/scripts/build/deps/webkit.ts
++++ b/scripts/build/deps/webkit.ts
+@@ -226,7 +226,7 @@ export const webkit: Dependency = {
+       return { kind: "none" };
+     }
+
+-    // Local: nested cmake, target=jsc.
++    // Local: nested cmake, build only the static libraries Bun links.
+     //
+     // CMAKE_C_FLAGS/CMAKE_CXX_FLAGS: overrides the global dep flags source.ts
+     // would otherwise pass — WebKit's cmake sets its own -O/-g/sanitizer
+@@ -242,6 +242,7 @@ export const webkit: Dependency = {
+     // (macOS: Homebrew headers + system libs; Linux: libicu-dev) — cmake
+     // auto-detects.
+     const optFlags: string[] = computeCpuTargetFlags(cfg);
++    optFlags.push(`-ffile-prefix-map=${webkitSrcDir(cfg)}/Source=vendor/WebKit/Source`);
+     // -fno-pic: match bun's own C++ (flags.ts) so JSC/WTF const-pointer
+     // tables land in .rodata instead of .data.rel.ro. We link -no-pie, so
+     // PIC codegen here is pure overhead (GOT indirections + ~550 KB of
+@@ -286,6 +287,16 @@ export const webkit: Dependency = {
+       cxxOptFlagStr += ` -nostdlibinc -isystem ${join(inc, "c++", "v1")} -isystem ${inc}`;
+     }
+     const args: Record<string, string> = {
++      ...(cfg.darwin
++        ? {
++            CMAKE_OSX_SYSROOT: "",
++            // JSCOnly has no Swift targets, but WebKit probes swiftc before
++            // feature selection. The path only needs to exist.
++            CMAKE_Swift_COMPILER: cfg.cc,
++            GPERF_EXECUTABLE: process.env.BUN_NIX_GPERF!,
++            Mig_EXECUTABLE: process.env.BUN_NIX_MIG!,
++          }
++        : {}),
+       CMAKE_C_FLAGS: optFlagStr,
+       CMAKE_CXX_FLAGS: cxxOptFlagStr,
+       ...(cfg.abi === "android"
+@@ -328,6 +339,7 @@ export const webkit: Dependency = {
+       ENABLE_STATIC_JSC: "ON",
+       USE_THIN_ARCHIVES: "OFF",
+       ENABLE_FTL_JIT: "ON",
++      ENABLE_TOOLS: "OFF",
+       CMAKE_EXPORT_COMPILE_COMMANDS: "ON",
+       USE_BUN_JSC_ADDITIONS: "ON",
+       USE_BUN_EVENT_LOOP: "ON",
+@@ -342,7 +354,7 @@ export const webkit: Dependency = {
+
+     const spec: NestedCmakeBuild = {
+       kind: "nested-cmake",
+-      targets: ["jsc"],
++      targets: ["JavaScriptCore", "WTF", "bmalloc"],
+       args,
+       // Release local WebKit keeps debug info so JSC crashes symbolicate.
+       // LTO stays plain Release (debug info + LTO bloats significantly).
diff --git a/pkgs/by-name/bu/bun-unwrapped/package.nix b/pkgs/by-name/bu/bun-unwrapped/package.nix
new file mode 100644
index 000000000000..e8c2a8b38b88
--- /dev/null
+++ b/pkgs/by-name/bu/bun-unwrapped/package.nix
@@ -0,0 +1,435 @@
+{
+  lib,
+  stdenv,
+  stdenvNoCC,
+  runCommand,
+  fetchFromGitHub,
+  fetchgit,
+  fetchurl,
+  autoPatchelfHook,
+  installShellFiles,
+  unzip,
+  cacert,
+  cmake,
+  ninja,
+  pkg-config,
+  bison,
+  gawk,
+  gperf,
+  python3,
+  go,
+  libtool,
+  automake,
+  autoconf,
+  ruby,
+  perl,
+  git,
+  nasm,
+  which,
+  rustc,
+  cargo,
+  rustPlatform,
+  llvmPackages_21,
+  openssl,
+  icu,
+  libxml2,
+  sqlite,
+  cctools,
+  darwin,
+  rcodesign,
+}:
+
+let
+  version = "1.4.0";
+  revision = "34cbb9a40b4bd1bd767d134a7065e66c2432a676";
+  isLinux = stdenv.hostPlatform.isLinux;
+  isDarwin = stdenv.hostPlatform.isDarwin;
+  isMusl = stdenv.hostPlatform.isMusl;
+  platformKey = stdenv.hostPlatform.system + lib.optionalString isMusl "-musl";
+  webkitSource = import ./webkit.nix { inherit fetchgit; };
+
+  bootstrapAssets = {
+    "aarch64-darwin" = {
+      name = "bun-darwin-aarch64";
+      hash = "sha256-xmnpf2Fk4cluBwF0jbmN+ndJKQjL2DlMdVcTSnNd44E=";
+    };
+    "aarch64-linux" = {
+      name = "bun-linux-aarch64";
+      hash = "sha256-SxozLuhhmD65O8/m93D/+U4+MbLDiL2uo8jtNeWO7Q4=";
+    };
+    "aarch64-linux-musl" = {
+      name = "bun-linux-aarch64-musl";
+      hash = "sha256-V2MAzjP/Fv/NRVvxeMLwlfnfhFxsw9AoS6HJbKDoBHM=";
+    };
+    "x86_64-linux" = {
+      name = "bun-linux-x64-baseline";
+      hash = "sha256-GE+0WV8NQBohfPfHjBvEMLqDMU2reouUgFurv3+nCX8=";
+    };
+    "x86_64-linux-musl" = {
+      name = "bun-linux-x64-musl-baseline";
+      hash = "sha256-YYxLwflLAjN+4hAAPAt8Bm8RVIqM3FEJ3xDbBD3EfKI=";
+    };
+  };
+
+  bootstrapAsset =
+    bootstrapAssets.${platformKey} or (throw "Unsupported Bun bootstrap platform: ${platformKey}");
+
+  # bun install selects native packages such as esbuild for the host platform.
+  # Linux installs keep both glibc and musl variants, so the hash only differs
+  # by system and CPU architecture.
+  nodeModulesHashes = {
+    "aarch64-darwin" = "sha256-v9ytVeJXM/WD2haOZARyacH/SoHRMYGngkbaLbTv0Ec=";
+    "aarch64-linux" = "sha256-6GuDQhc6OUMj2+ARxDkOYvpnLl9XgEVwhsphLwl+oKw=";
+    "x86_64-linux" = "sha256-BhtxdGlzP6J/3R0NlGe107dPrEHz9EcEzzGOe1rqOy8=";
+  };
+  nodeModulesHash =
+    nodeModulesHashes.${stdenv.hostPlatform.system}
+      or (throw "Unsupported Bun node_modules platform: ${stdenv.hostPlatform.system}");
+
+  fixDarwinBinary =
+    binary:
+    lib.optionalString isDarwin ''
+      '${lib.getExe' cctools "${cctools.targetPrefix}install_name_tool"}' "${binary}" \
+        -change /usr/lib/libicucore.A.dylib '${lib.getLib darwin.ICU}/lib/libicucore.A.dylib'
+      '${lib.getExe rcodesign}' sign --code-signature-flags linker-signed "${binary}"
+    '';
+
+  src = fetchFromGitHub {
+    owner = "oven-sh";
+    repo = "bun";
+    rev = revision;
+    hash = "sha256-2QSQwXhJDb7HQy/WuYgyWOzyS+Ic1V4VgmIE+xlcaL0=";
+  };
+
+  downloads = import ./sources.nix { inherit fetchurl; };
+
+  # Bun stores prefetched archives under the first 32 characters of SHA-256(url).
+  cacheKey = download: builtins.substring 0 32 (builtins.hashString "sha256" download.url);
+
+  bootstrap = stdenvNoCC.mkDerivation {
+    pname = "bun-bootstrap";
+    inherit version;
+
+    src = fetchurl {
+      url = "https://github.com/oven-sh/bun/releases/download/bun-v${version}/${bootstrapAsset.name}.zip";
+      inherit (bootstrapAsset) hash;
+    };
+    sourceRoot = bootstrapAsset.name;
+
+    strictDeps = true;
+    nativeBuildInputs = [
+      unzip
+    ]
+    ++ lib.optionals isLinux [ autoPatchelfHook ]
+    ++ lib.optionals isDarwin [
+      cctools
+      rcodesign
+    ];
+    buildInputs =
+      lib.optionals isLinux [
+        openssl
+        stdenv.cc.cc.lib
+      ]
+      ++ lib.optionals isDarwin [ darwin.ICU ];
+
+    dontConfigure = true;
+    dontBuild = true;
+
+    installPhase = ''
+      runHook preInstall
+
+      install -Dm755 bun "$out/bin/bun"
+
+      runHook postInstall
+    '';
+
+    postFixup = fixDarwinBinary "$out/bin/bun";
+  };
+
+  nodeModules = stdenvNoCC.mkDerivation {
+    pname = "bun-node-modules";
+    inherit version src;
+
+    strictDeps = true;
+    nativeBuildInputs = [
+      bootstrap
+      cacert
+    ];
+    dontConfigure = true;
+    dontFixup = true;
+
+    buildPhase = ''
+      runHook preBuild
+
+      export HOME="$TMPDIR/home"
+      export BUN_INSTALL_CACHE_DIR="$TMPDIR/bun-cache"
+      mkdir -p "$HOME" "$BUN_INSTALL_CACHE_DIR"
+
+      for packageDir in . packages/bun-error src/node-fallbacks; do
+        (cd "$packageDir" && bun install --frozen-lockfile)
+      done
+
+      runHook postBuild
+    '';
+
+    installPhase = ''
+      runHook preInstall
+
+      mkdir -p "$out"
+      cp -R --parents \
+        node_modules \
+        packages/bun-error/node_modules \
+        src/node-fallbacks/node_modules \
+        "$out"
+
+      runHook postInstall
+    '';
+
+    outputHashMode = "recursive";
+    outputHashAlgo = "sha256";
+    outputHash = nodeModulesHash;
+  };
+
+  buildPrefetch = runCommand "bun-build-prefetch-${version}" { } ''
+    mkdir -p "$out/by-url"
+    ${lib.concatMapStringsSep "\n" (download: ''
+      ln -s ${download} "$out/by-url/${cacheKey download}"
+    '') downloads}
+  '';
+
+  cargoDeps = rustPlatform.fetchCargoVendor {
+    pname = "bun-cargo-deps";
+    inherit version src;
+    hash = "sha256-76wxJIJpq2sqDaE9+IH/oBwvt+iXCgG/g8BxEXhx0Hk=";
+  };
+in
+stdenv.mkDerivation {
+  pname = "bun-unwrapped";
+  inherit version src;
+
+  __structuredAttrs = true;
+
+  patches = [
+    # Keep dependency installation offline and expose Nix-specific ABI,
+    # toolchain, and runtime search path settings to Bun's build script.
+    ./support-nix-build-environment.patch
+
+    # Build only the WebKit libraries linked into Bun from the pinned source.
+    ./build-webkit-from-source.patch
+  ];
+
+  # Bun 1.4.0 accepts only LLVM 21.1.x. Recheck this pin when updating Bun.
+  nativeBuildInputs = [
+    bootstrap
+    installShellFiles
+    cmake
+    ninja
+    pkg-config
+    bison
+    gawk
+    gperf
+    python3
+    go
+    libtool
+    automake
+    autoconf
+    ruby
+    perl
+    git
+    unzip
+    nasm
+    which
+    llvmPackages_21.clang
+    llvmPackages_21.llvm
+    llvmPackages_21.lld
+    rustc
+    cargo
+  ]
+  ++ lib.optionals isDarwin [
+    cctools
+    darwin.bootstrap_cmds
+    rcodesign
+  ];
+
+  # nixpkgs removes SQLite headers from apple-sdk. Bun uses the header while
+  # compiling, then loads macOS libsqlite3.dylib at runtime.
+  buildInputs = [
+    libxml2
+  ]
+  ++ lib.optionals isLinux [ icu ]
+  ++ lib.optionals isDarwin [
+    darwin.ICU
+    (lib.getDev sqlite)
+  ];
+
+  # Executables produced by `bun build --compile` link against ICU. Propagate
+  # its library output so downstream fixup hooks can resolve that dependency.
+  propagatedBuildInputs = lib.optionals isLinux [ (lib.getLib icu) ];
+
+  strictDeps = true;
+  dontConfigure = true;
+
+  # patchelf breaks executables produced by `bun build --compile`. The Nix
+  # compiler wrapper sets the interpreter, and Bun's build sets the RPATH.
+  dontPatchELF = isLinux;
+
+  # Bun controls _FORTIFY_SOURCE in its own build flags.
+  hardeningDisable = [ "fortify" ];
+
+  env = {
+    GIT_SHA = revision;
+    BUN_NIX_RPATH = lib.optionalString isLinux (
+      lib.makeLibraryPath [
+        stdenv.cc.cc
+        icu
+      ]
+    );
+    BUN_WEBKIT_PATH = webkitSource;
+    BUN_NIX_ABI = lib.optionalString isLinux (if isMusl then "musl" else "gnu");
+    BUN_NIX_GPERF = lib.optionalString isDarwin (lib.getExe gperf);
+    BUN_NIX_MIG = lib.optionalString isDarwin (lib.getExe' darwin.bootstrap_cmds "mig");
+
+    # Upstream uses nightly-only Rust compiler options.
+    RUSTC_BOOTSTRAP = 1;
+    BUN_BUILD_PREFETCH_DIR = buildPrefetch;
+    CC = lib.getExe llvmPackages_21.clang;
+    CXX = lib.getExe' llvmPackages_21.clang "clang++";
+    AR = lib.getExe' llvmPackages_21.llvm "llvm-ar";
+    RANLIB = lib.getExe' llvmPackages_21.llvm "llvm-ranlib";
+  };
+
+  preBuild = ''
+    cp -R "${nodeModules}/node_modules" node_modules
+    cp -R "${nodeModules}/packages/bun-error/node_modules" packages/bun-error/node_modules
+    cp -R "${nodeModules}/src/node-fallbacks/node_modules" src/node-fallbacks/node_modules
+    chmod -R u+w \
+      node_modules \
+      packages/bun-error/node_modules \
+      src/node-fallbacks/node_modules
+
+    export HOME="$TMPDIR/home"
+    export BUN_INSTALL="$TMPDIR/bun-install"
+    export CARGO_HOME="$TMPDIR/cargo-home"
+    export RUSTUP_HOME="$TMPDIR/rustup-home"
+    mkdir -p "$HOME" "$BUN_INSTALL" "$CARGO_HOME" "$RUSTUP_HOME"
+
+    substitute ${cargoDeps}/.cargo/config.toml "$CARGO_HOME/config.toml" \
+      --replace-fail '@vendor@' '${cargoDeps}'
+    cat >> "$CARGO_HOME/config.toml" <<EOF
+
+    [net]
+    offline = true
+    EOF
+  '';
+
+  buildPhase = ''
+    runHook preBuild
+
+    buildArgs=(
+      --profile=release
+      --canary=off
+      --webkit=local
+      --static-libatomic=off
+      --cache-dir="$TMPDIR/bun-build-cache"
+      -j"$NIX_BUILD_CORES"
+    )
+    ${lib.optionalString isLinux ''
+      buildArgs+=(--abi=${if isMusl then "musl" else "gnu"})
+    ''}
+    bun scripts/build.ts "''${buildArgs[@]}"
+
+    runHook postBuild
+  '';
+
+  installPhase = ''
+    runHook preInstall
+
+    install -Dm755 build/release/bun "$out/bin/bun"
+    ln -s bun "$out/bin/bunx"
+    installShellCompletion --cmd bun \
+      --bash completions/bun.bash \
+      --fish completions/bun.fish \
+      --zsh completions/bun.zsh
+
+    runHook postInstall
+  '';
+
+  postFixup = fixDarwinBinary "$out/bin/bun";
+
+  doInstallCheck = true;
+  installCheckPhase = ''
+    runHook preInstallCheck
+
+    "$out/bin/bun" --version | grep -Fx '${version}'
+
+    # JavaScriptCore and ICU. The upstream libc probe hardcodes /usr/lib/libc.so
+    # on musl, which does not exist in Nix; keep the other 32 Intl tests.
+    ${lib.optionalString isMusl ''
+      CI=1 "$out/bin/bun" test test/js/web/intl/intl.test.ts \
+        --test-name-pattern='^(?!.*default locale under C\.UTF-8).*$'
+    ''}
+    ${lib.optionalString (!isMusl) ''
+      CI=1 "$out/bin/bun" test test/js/web/intl/intl.test.ts
+    ''}
+
+    # JIT, WebAssembly, SQLite and compiled executables.
+    CI=1 "$out/bin/bun" test \
+      test/regression/issue/32793.test.ts \
+      test/regression/issue/14709.test.ts \
+      test/js/web/fetch/wasm-streaming.test.ts \
+      test/bundler/bun-build-compile-wasm.test.ts
+
+    # Runtime, TypeScript and module loading.
+    CI=1 "$out/bin/bun" test test/cli/run/run-eval.test.ts
+
+    # Offline workspace installation.
+    CI=1 "$out/bin/bun" test test/regression/issue/3192.test.ts
+
+    # Bundling with code splitting.
+    CI=1 "$out/bin/bun" test test/regression/issue/5344.test.ts
+
+    # Native compilation and signal handling through bun:ffi.
+    ${lib.optionalString isLinux ''
+      CI=1 \
+        C_INCLUDE_PATH="${lib.getDev stdenv.cc.libc}/include" \
+        LIBRARY_PATH="${lib.getLib stdenv.cc.libc}/lib" \
+        "$out/bin/bun" test test/regression/issue/20144/20144.test.ts
+    ''}
+    ${lib.optionalString isDarwin ''
+      CI=1 "$out/bin/bun" test test/regression/issue/20144/20144.test.ts
+    ''}
+
+    runHook postInstallCheck
+  '';
+
+  passthru = {
+    inherit
+      bootstrap
+      nodeModules
+      buildPrefetch
+      cargoDeps
+      ;
+    inherit webkitSource;
+    webkitRevision = webkitSource.rev;
+    updateScript = ./update.py;
+  };
+
+  meta = {
+    homepage = "https://bun.sh";
+    changelog = "https://bun.sh/blog/bun-v${version}";
+    description = "JavaScript runtime, bundler, transpiler, and package manager";
+    license = with lib.licenses; [
+      mit # Bun core
+      lgpl21Only # JavaScriptCore and WebKit
+    ];
+    maintainers = [
+      lib.maintainers.DAlperin
+      lib.maintainers.jk
+      lib.maintainers.thilobillerbeck
+      lib.maintainers.cdmistman
+      lib.maintainers._9bingyin
+    ];
+    mainProgram = "bun";
+    platforms = builtins.attrNames nodeModulesHashes;
+  };
+}
diff --git a/pkgs/by-name/bu/bun-unwrapped/sources.nix b/pkgs/by-name/bu/bun-unwrapped/sources.nix
new file mode 100644
index 000000000000..06da8cd3e677
--- /dev/null
+++ b/pkgs/by-name/bu/bun-unwrapped/sources.nix
@@ -0,0 +1,96 @@
+{ fetchurl }:
+
+# Bun's URL-keyed cache consumes the original archives. fetchFromGitHub would
+# unpack them, so keep these inputs as separate fetchurl derivations.
+let
+  download =
+    name: url: hash:
+    fetchurl {
+      inherit url hash;
+      name = "bun-${name}.tar.gz";
+    };
+in
+[
+  (download "picohttpparser"
+    "https://github.com/h2o/picohttpparser/archive/066d2b1e9ab820703db0837a7255d92d30f0c9f5.tar.gz"
+    "sha256-Y3/yq29cf34FpbXcOT1c8v6o1HVPys6q+TX//1wTI+4="
+  )
+  (download "zlib"
+    "https://github.com/zlib-ng/zlib-ng/archive/12731092979c6d07f42da27da673a9f6c7b13586.tar.gz"
+    "sha256-oNKl0SLIS1ank6FVOpwzJ/sut0ab96hreePHvl2S6NY="
+  )
+  (download "zstd"
+    "https://github.com/facebook/zstd/archive/f8745da6ff1ad1e7bab384bd1f9d742439278e99.tar.gz"
+    "sha256-SwvR8M+yXmG5EDw18nOVUw/1tMDSUToA/XRYSehepSw="
+  )
+  (download "brotli" "https://github.com/google/brotli/archive/v1.1.0.tar.gz"
+    "sha256-5yCmyilCi4A/StFlNxdx9TmPq6OX7fZ3iDehhZnqE/8="
+  )
+  (download "libdeflate"
+    "https://github.com/ebiggers/libdeflate/archive/c8c56a20f8f621e6a966b716b31f1dedab6a41e3.tar.gz"
+    "sha256-HlzAa9vz4SRdi4nJ41iPUH48i8U/6Lgil3Cp6GYd6oE="
+  )
+  (download "libarchive"
+    "https://github.com/libarchive/libarchive/archive/ded82291ab41d5e355831b96b0e1ff49e24d8939.tar.gz"
+    "sha256-BC8O/nFHBj/5uhDxo47QgOlJvL0Evb81kriEbdEbHaI="
+  )
+  (download "libjpeg-turbo"
+    "https://github.com/libjpeg-turbo/libjpeg-turbo/archive/e352b02f794f701407b39af08576035ba3360d60.tar.gz"
+    "sha256-RA86lDkMeOq4j3S5KUTS9rJI5ZLphEEuOJiF37V5a/A="
+  )
+  (download "libspng"
+    "https://github.com/randy408/libspng/archive/fb768002d4288590083a476af628e51c3f1d47cd.tar.gz"
+    "sha256-1laBMpDXCnULaedoMj/zs4da34wujC/bTlfKFGer+Go="
+  )
+  (download "libwebp"
+    "https://github.com/webmproject/libwebp/archive/b7e29b9d75bd31422b00c2a446d49d7af06c328d.tar.gz"
+    "sha256-dvuJtEVP8hYbsMyiz4MuGbi0ABsO9C+8wrSkN8lFsrY="
+  )
+  (download "cares"
+    "https://github.com/c-ares/c-ares/archive/c7a3138dcfe3bb0eaaf10c0c24c36dc66dc790ab.tar.gz"
+    "sha256-yeobMCmyOwQ3bCKb1RlInO4YCHTsSM2GOl3LpijA/gM="
+  )
+  (download "hdrhistogram"
+    "https://github.com/HdrHistogram/HdrHistogram_c/archive/be60a9987ee48d0abf0d7b6a175bad8d6c1585d1.tar.gz"
+    "sha256-gRxeWuUwOnWt5QaIiAr2qtXS+VHsV4X2gYa9GGNc38k="
+  )
+  (download "highway"
+    "https://github.com/google/highway/archive/2607d3b5b0113992fe84d3848859eae13b3b52c1.tar.gz"
+    "sha256-dB1wV4Hgs+QGvtqPH5lPuuATISN86AI6GtkPuveUDCU="
+  )
+  (download "lolhtml"
+    "https://github.com/oven-sh/lol-html/archive/725ce499aa9b71e38b7a2d0a9fbb6d7294a4079e.tar.gz"
+    "sha256-r9g+2+Gi1KzLcuhpzUIYu4Zl/aK3yyxRBvxL6AABp0g="
+  )
+  (download "rust-argon2"
+    "https://github.com/sru-systems/rust-argon2/archive/ed81866f163f0c7026aa6fd8388adf37242eb32a.tar.gz"
+    "sha256-53x5dETxkfr0iNScdsT0XBCz2SdeA2TuELbQXPvle68="
+  )
+  (download "lshpack"
+    "https://github.com/litespeedtech/ls-hpack/archive/8905c024b6d052f083a3d11d0a169b3c2735c8a1.tar.gz"
+    "sha256-B9i/kBuxsVVD846r0jk4UZ4SEO6621Lz1lHW7xMO+XM="
+  )
+  (download "lsqpack"
+    "https://github.com/litespeedtech/ls-qpack/archive/1e9c5b8e59f8161c54f168a570c8bfdc59ded0c3.tar.gz"
+    "sha256-6dir5bfB41uZCKlSHirNfB0XVHurwB1zxyl+Aq67zC0="
+  )
+  (download "mimalloc"
+    "https://github.com/oven-sh/mimalloc/archive/6a14aee24315e503fa295a1fa90fe8b24ad91774.tar.gz"
+    "sha256-D5q+An/kqplDwt81IwQ8aunrTIJB/rwAkbb1NyItJtg="
+  )
+  (download "tinycc"
+    "https://github.com/oven-sh/tinycc/archive/05f0fafaa3be31e31d7b4b5c17dc60f62c991171.tar.gz"
+    "sha256-UHUGgDEpI6Wf3TauQfcJHY415RkJ0OCyWwsz6pU0vAg="
+  )
+  (download "boringssl"
+    "https://github.com/oven-sh/boringssl/archive/2288897e2e716330490893d226b4f079f9da9e0c.tar.gz"
+    "sha256-bHqvDZn/NUdchnikNUP5TVX2jUlWxLc84BQX/DWM7+c="
+  )
+  (download "lsquic"
+    "https://github.com/litespeedtech/lsquic/archive/3181911301b1aa4f54c1ed690901abc674ee08fb.tar.gz"
+    "sha256-+MuQ+zJ+uRWXwjFjv1lsDRiCVgvjW2Ydm6hIkcxGFzU="
+  )
+  (download "nodejs-headers" "https://nodejs.org/dist/v26.3.0/node-v26.3.0-headers.tar.gz"
+    "sha256-/KETxdWt2L+xqjESmiSsuNSappqzwiosxWmuyIlgUm0="
+  )
+]
diff --git a/pkgs/by-name/bu/bun-unwrapped/support-nix-build-environment.patch b/pkgs/by-name/bu/bun-unwrapped/support-nix-build-environment.patch
new file mode 100644
index 000000000000..1d97d2a54266
--- /dev/null
+++ b/pkgs/by-name/bu/bun-unwrapped/support-nix-build-environment.patch
@@ -0,0 +1,102 @@
+diff --git a/scripts/build/codegen.ts b/scripts/build/codegen.ts
+index 7aa6c22..8a72591 100644
+--- a/scripts/build/codegen.ts
++++ b/scripts/build/codegen.ts
+@@ -150,7 +150,7 @@ export function registerCodegenRules(n: Ninja, cfg: Config): void {
+   n.rule("bun_install", {
+     command: hostWin
+       ? `cmd /c "cd /d $dir && ${bun} install --frozen-lockfile && ${touch} $stamp"`
+-      : `cd $dir && ${bun} install --frozen-lockfile && ${touch} $stamp`,
++      : `touch $stamp`,
+     description: "install $dir",
+     restat: true,
+     // bun install can be memory-hungry and grabs a lockfile; serialize.
+diff --git a/scripts/build/config.ts b/scripts/build/config.ts
+index 5a20204..01dd8ed 100644
+--- a/scripts/build/config.ts
++++ b/scripts/build/config.ts
+@@ -529,6 +529,8 @@ export function detectHost(): Host {
+  * so it must be requested explicitly via --abi=android.
+  */
+ export function detectLinuxAbi(): Abi {
++  const nixAbi = process.env.BUN_NIX_ABI;
++  if (nixAbi === "musl" || nixAbi === "gnu") return nixAbi;
+   return existsSync("/etc/alpine-release") ? "musl" : "gnu";
+ }
+
+diff --git a/scripts/build/flags.ts b/scripts/build/flags.ts
+index 184aa86..da96824 100644
+--- a/scripts/build/flags.ts
++++ b/scripts/build/flags.ts
+@@ -300,12 +300,12 @@ export const globalFlags: Flag[] = [
+   {
+     // Nix LLVM doesn't support zstd — but we target standard distros.
+     // Nix users can override via profile if needed.
+-    flag: ["-g3", "-gz=zstd"],
++    flag: ["-g3", "-gz=zlib"],
+     when: c => c.unix && c.debug,
+-    desc: "Full debug info, zstd-compressed",
++    desc: "Full debug info, zlib-compressed",
+   },
+   {
+-    flag: ["-g", "-gz=zstd"],
++    flag: ["-g", "-gz=zlib"],
+     when: c => c.unix && c.release && !c.lto,
+     desc: "Full debug info (types and variables) where no LTO link has to carry it: local release, asan, the non-LTO CI lanes",
+   },
+@@ -1085,14 +1085,6 @@ export const linkerFlags: Flag[] = [
+     when: c => c.darwin && c.crossTarget !== undefined && c.release,
+     desc: "macOS cross-link: fold identical address-insignificant functions",
+   },
+-  {
+-    // -ld_new selects Apple's new linker — only meaningful (and only
+-    // understood) when Apple's ld driver does the link. ld64.lld (the
+-    // cross-link path) parses it as `-l d_new` and fails.
+-    flag: "-Wl,-ld_new",
+-    when: c => c.darwin && c.crossTarget === undefined,
+-    desc: "Use new Apple linker (native darwin links only)",
+-  },
+   {
+     // Cross-link from a non-darwin host: same pattern as Android/FreeBSD —
+     // target triple + explicit linker. -isysroot is added by the deployment-
+@@ -1767,6 +1759,11 @@ export function computeFlags(cfg: Config): ComputedFlags {
+     stripflags.push(...resolveFlagValue(f.flag, cfg));
+   }
+
++  const nixRpath = process.env.BUN_NIX_RPATH;
++  if (nixRpath) {
++    ldflags.push("-Wl,--disable-new-dtags", "-Wl,-rpath," + nixRpath);
++  }
++
+   return { cflags, cxxflags, defines: defs, ldflags, stripflags };
+ }
+
+diff --git a/scripts/build/rust.ts b/scripts/build/rust.ts
+index 5b7872b..2308113 100644
+--- a/scripts/build/rust.ts
++++ b/scripts/build/rust.ts
+@@ -414,14 +414,9 @@ export function cargoBuildInvocation(cfg: Config): CargoInvocation {
+     profile.name,
+     "--locked",
+   ];
+-  if (tier3 || cfg.release || cfg.asan) {
++  if (tier3 || cfg.asan) {
+     // Rebuild std from source (cargoBuildStdArg) because:
+     // tier3:   no prebuilt `rust-std` exists.
+-    // release: prebuilt std is native code built for generic x86-64 with no
+-    //          `.llvm_addrsig`. Rebuilding with our RUSTFLAGS gets it
+-    //          `-Ctarget-cpu=` (AVX2/BMI in core::str / hashbrown), and under
+-    //          `cfg.lto` it becomes bitcode that joins the cross-language LTO
+-    //          unit + safe ICF instead of being an opaque blob in the link.
+     // asan:    prebuilt std is uninstrumented; rebuilding applies
+     //          `-Zsanitizer=address` so OOB/UAF inside Vec/String/HashMap are
+     //          visible instead of stopping at the std boundary.
+@@ -438,7 +433,7 @@ export function cargoBuildInvocation(cfg: Config): CargoInvocation {
+
+   // ─── rustflags ───
+   // CARGO_ENCODED_RUSTFLAGS: U+001F-separated so multi-arg flags survive.
+-  const rustflags: string[] = [];
++  const rustflags: string[] = ["-Aunknown-lints"];
+   // Match the C/C++ side's `-fno-pic` / `-Wl,-no-pie` (flags.ts:929,1001) on
+   // the targets where bun links as a position-dependent ET_EXEC. With the
+   // default `pic`, every Rust `&'static [T]` / `&'static str` / vtable is a
diff --git a/pkgs/by-name/bu/bun-unwrapped/update.py b/pkgs/by-name/bu/bun-unwrapped/update.py
new file mode 100755
index 000000000000..8eaefb5b37b3
--- /dev/null
+++ b/pkgs/by-name/bu/bun-unwrapped/update.py
@@ -0,0 +1,537 @@
+#!/usr/bin/env nix-shell
+#!nix-shell -i python3 -p nix-prefetch-git nixfmt python3
+"""Update Bun and all fixed build inputs used by the source package."""
+
+from __future__ import annotations
+
+import argparse
+import json
+import os
+import re
+import subprocess
+import sys
+import tempfile
+from concurrent.futures import ThreadPoolExecutor
+from dataclasses import dataclass
+from pathlib import Path
+
+PACKAGE_DIRECTORY = Path(__file__).resolve().parent
+ROOT = PACKAGE_DIRECTORY.parents[3]
+PACKAGE = PACKAGE_DIRECTORY / "package.nix"
+SOURCES = PACKAGE_DIRECTORY / "sources.nix"
+WEBKIT = PACKAGE_DIRECTORY / "webkit.nix"
+BUN_REPOSITORY = "https://github.com/oven-sh/bun.git"
+WEBKIT_REPOSITORY = "https://github.com/oven-sh/WebKit.git"
+FAKE_HASH = "sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA="
+
+BOOTSTRAP_ASSETS = {
+    "aarch64-darwin": "bun-darwin-aarch64",
+    "aarch64-linux": "bun-linux-aarch64",
+    "aarch64-linux-musl": "bun-linux-aarch64-musl",
+    "x86_64-linux": "bun-linux-x64-baseline",
+    "x86_64-linux-musl": "bun-linux-x64-musl-baseline",
+}
+
+# Bun keeps both glibc and musl optional dependencies for Linux targets.
+NODE_MODULE_TARGETS = {
+    "aarch64-darwin": ("darwin", "arm64"),
+    "aarch64-linux": ("linux", "arm64"),
+    "x86_64-linux": ("linux", "x64"),
+}
+
+
+@dataclass(frozen=True, slots=True)
+class Download:
+    name: str
+    url: str
+    hash: str = ""
+
+
+def run(
+    arguments: list[str],
+    *,
+    cwd: Path = ROOT,
+    env: dict[str, str] | None = None,
+    check: bool = True,
+) -> subprocess.CompletedProcess[str]:
+    print("+", " ".join(arguments), flush=True)
+    result = subprocess.run(
+        arguments,
+        cwd=cwd,
+        env=env,
+        check=False,
+        text=True,
+        capture_output=True,
+    )
+    if check and result.returncode != 0:
+        print(result.stdout, end="")
+        print(result.stderr, end="", file=sys.stderr)
+        result.check_returncode()
+    return result
+
+
+def replace_once(text: str, pattern: str, replacement: str, *, flags: int = 0) -> str:
+    updated, count = re.subn(pattern, replacement, text, count=1, flags=flags)
+    if count != 1:
+        raise RuntimeError(f"Expected one match for {pattern!r}, found {count}")
+    return updated
+
+
+def current_version() -> str:
+    match = re.search(r'^  version = "([^"]+)";$', PACKAGE.read_text(), re.MULTILINE)
+    if match is None:
+        raise RuntimeError("Cannot find the current Bun version")
+    return match.group(1)
+
+
+def release_tags() -> dict[str, str]:
+    result = run(
+        [
+            "git",
+            "ls-remote",
+            "--tags",
+            "--refs",
+            BUN_REPOSITORY,
+            "refs/tags/bun-v*",
+        ]
+    )
+    tags: dict[str, str] = {}
+    for line in result.stdout.splitlines():
+        revision, reference = line.split("\t", 1)
+        match = re.fullmatch(r"refs/tags/bun-v(\d+\.\d+\.\d+)", reference)
+        if match is not None:
+            tags[match.group(1)] = revision
+    if not tags:
+        raise RuntimeError("No stable Bun release tags found")
+    return tags
+
+
+def version_key(version: str) -> tuple[int, int, int]:
+    match = re.fullmatch(r"(\d+)\.(\d+)\.(\d+)", version)
+    if match is None:
+        raise ValueError(f"Unsupported Bun version: {version}")
+    return tuple(map(int, match.groups()))
+
+
+def prefetch_file(url: str, *, unpack: bool = False) -> tuple[str, Path]:
+    arguments = ["nix", "store", "prefetch-file", "--json"]
+    if unpack:
+        arguments.append("--unpack")
+    arguments.append(url)
+    payload = json.loads(run(arguments).stdout)
+    return payload["hash"], Path(payload["storePath"])
+
+
+def prefetch_download(download: Download) -> Download:
+    hash_value, _ = prefetch_file(download.url)
+    return Download(download.name, download.url, hash_value)
+
+
+def prefetch_downloads(downloads: list[Download]) -> list[Download]:
+    with ThreadPoolExecutor(max_workers=4) as executor:
+        results = list(executor.map(prefetch_download, downloads))
+    hashes = {download.name: download for download in results}
+    return [hashes[download.name] for download in downloads]
+
+
+def resolve_constant(text: str, expression: str, source: Path) -> str:
+    expression = expression.strip()
+    if expression.startswith('"'):
+        return json.loads(expression)
+    match = re.search(
+        rf"(?:export\s+)?const\s+{re.escape(expression)}(?:\s*:[^=]+)?\s*=\s*\"([^\"]+)\"",
+        text,
+    )
+    if match is None:
+        raise RuntimeError(f"Cannot resolve {expression} in {source}")
+    return match.group(1)
+
+
+def validate_llvm_version(source: Path) -> None:
+    tools = (source / "scripts" / "build" / "tools.ts").read_text()
+    match = re.search(r'export const LLVM_VERSION = "([^"]+)";', tools)
+    if match is None:
+        raise RuntimeError("Cannot find Bun's required LLVM version")
+    if not match.group(1).startswith("21.1."):
+        raise RuntimeError(
+            f"The new Bun source requires LLVM {match.group(1)}; "
+            "update llvmPackages_21 before updating the package"
+        )
+
+
+def source_downloads(source: Path) -> list[Download]:
+    dependency_directory = source / "scripts" / "build" / "deps"
+    dependencies: dict[str, Download] = {}
+
+    for path in dependency_directory.glob("*.ts"):
+        text = path.read_text()
+        if 'kind: "github-archive"' not in text:
+            continue
+        if re.search(r"enabled:\s*cfg\s*=>\s*cfg\.windows\b", text):
+            continue
+
+        symbol = re.search(r"export const (\w+): Dependency", text)
+        name = re.search(r'name:\s*"([^"]+)"', text)
+        repository = re.search(r'repo:\s*"([^"]+)"', text)
+        commit = re.search(r"commit:\s*([^,\n]+)", text)
+        if None in {symbol, name, repository, commit}:
+            raise RuntimeError(f"Cannot parse GitHub dependency in {path}")
+
+        revision = resolve_constant(text, commit.group(1), path)
+        dependencies[symbol.group(1)] = Download(
+            name.group(1),
+            f"https://github.com/{repository.group(1)}/archive/{revision}.tar.gz",
+        )
+
+    index = (dependency_directory / "index.ts").read_text()
+    block = re.search(
+        r"export const allDeps:[^=]+?=\s*\[(.*?)\];",
+        index,
+        re.DOTALL,
+    )
+    if block is None:
+        raise RuntimeError("Cannot parse scripts/build/deps/index.ts")
+    without_comments = re.sub(r"//.*", "", block.group(1))
+    order = re.findall(r"^\s*(\w+)\s*,", without_comments, re.MULTILINE)
+    downloads = [dependencies[symbol] for symbol in order if symbol in dependencies]
+
+    node_headers = (dependency_directory / "nodejs-headers.ts").read_text()
+    node_version = resolve_constant(
+        node_headers, "NODEJS_VERSION", dependency_directory
+    )
+    downloads.append(
+        Download(
+            "nodejs-headers",
+            f"https://nodejs.org/dist/v{node_version}/node-v{node_version}-headers.tar.gz",
+        )
+    )
+    return downloads
+
+
+def render_sources(downloads: list[Download]) -> str:
+    entries = []
+    for download in downloads:
+        entries.append(
+            f'''  (download "{download.name}"
+    "{download.url}"
+    "{download.hash}"
+  )'''
+        )
+    return (
+        """{ fetchurl }:
+
+# Bun's URL-keyed cache consumes the original archives. fetchFromGitHub would
+# unpack them, so keep these inputs as separate fetchurl derivations.
+let
+  download =
+    name: url: hash:
+    fetchurl {
+      inherit url hash;
+      name = "bun-${name}.tar.gz";
+    };
+in
+[
+"""
+        + "\n".join(entries)
+        + "\n]\n"
+    )
+
+
+def webkit_values(source: Path, *, force: bool) -> tuple[str, str]:
+    source_text = (source / "scripts" / "build" / "deps" / "webkit.ts").read_text()
+    revision_match = re.search(r'export const WEBKIT_VERSION = "([^"]+)";', source_text)
+    if revision_match is None:
+        raise RuntimeError("Cannot find WEBKIT_VERSION")
+    revision = revision_match.group(1)
+
+    webkit_text = WEBKIT.read_text()
+    current_revision = re.search(r'^  rev = "([^"]+)";$', webkit_text, re.MULTILINE)
+    current_hash = re.search(r'^  hash = "([^"]+)";$', webkit_text, re.MULTILINE)
+    if current_revision is None or current_hash is None:
+        raise RuntimeError("Cannot parse webkit.nix")
+    if revision == current_revision.group(1) and not force:
+        return revision, current_hash.group(1)
+
+    sparse_block = re.search(r"sparseCheckout\s*=\s*\[(.*?)\];", webkit_text, re.DOTALL)
+    if sparse_block is None:
+        raise RuntimeError("Cannot parse WebKit sparse checkout paths")
+    sparse_paths = re.findall(r'"([^"]+)"', sparse_block.group(1))
+    payload = json.loads(
+        run(
+            [
+                "nix-prefetch-git",
+                "--quiet",
+                "--url",
+                WEBKIT_REPOSITORY,
+                "--rev",
+                revision,
+                "--name",
+                "bun-webkit-source",
+                "--sparse-checkout",
+                "\n".join(sparse_paths),
+            ]
+        ).stdout
+    )
+    hash_value = payload.get("hash") or payload.get("sha256")
+    if not isinstance(hash_value, str):
+        raise TypeError("nix-prefetch-git returned no hash")
+    return revision, hash_value
+
+
+def cargo_hash(version: str, source: Path) -> str:
+    expression = f"""
+let
+  pkgs = import (builtins.toPath {json.dumps(str(ROOT))}) {{
+    system = "x86_64-linux";
+  }};
+in
+pkgs.rustPlatform.fetchCargoVendor {{
+  pname = "bun-cargo-deps";
+  version = {json.dumps(version)};
+  src = builtins.storePath {json.dumps(str(source))};
+  hash = {json.dumps(FAKE_HASH)};
+}}
+"""
+    result = run(
+        ["nix", "build", "--impure", "--no-link", "--expr", expression],
+        check=False,
+    )
+    output = result.stdout + result.stderr
+    match = re.search(r"got:\s+(sha256-[A-Za-z0-9+/=]+)", output)
+    if match is None:
+        raise RuntimeError(f"Cannot determine Cargo vendor hash:\n{output}")
+    return match.group(1)
+
+
+def bootstrap_path(version: str, asset_hash: str) -> Path:
+    asset = BOOTSTRAP_ASSETS["x86_64-linux"]
+    url = f"https://github.com/oven-sh/bun/releases/download/bun-v{version}/{asset}.zip"
+    expression = f"""
+let
+  pkgs = import (builtins.toPath {json.dumps(str(ROOT))}) {{
+    system = "x86_64-linux";
+  }};
+in
+pkgs.stdenvNoCC.mkDerivation {{
+  pname = "bun-update-bootstrap";
+  version = {json.dumps(version)};
+  src = pkgs.fetchurl {{
+    url = {json.dumps(url)};
+    hash = {json.dumps(asset_hash)};
+  }};
+  sourceRoot = {json.dumps(asset)};
+  nativeBuildInputs = [ pkgs.unzip pkgs.autoPatchelfHook ];
+  buildInputs = [ pkgs.openssl pkgs.stdenv.cc.cc.lib ];
+  installPhase = ''
+    install -Dm755 bun "$out/bin/bun"
+  '';
+}}
+"""
+    result = run(
+        [
+            "nix",
+            "build",
+            "--impure",
+            "--no-link",
+            "--print-out-paths",
+            "--expr",
+            expression,
+        ]
+    )
+    return Path(result.stdout.strip())
+
+
+def node_modules_hashes(source: Path, bootstrap: Path) -> dict[str, str]:
+    hashes: dict[str, str] = {}
+    with tempfile.TemporaryDirectory(prefix="bun-update-node-modules-") as temp:
+        temporary = Path(temp)
+
+        for platform, (operating_system, cpu) in NODE_MODULE_TARGETS.items():
+            cache = temporary / f"cache-{platform}"
+            cache.mkdir()
+            package_source = temporary / platform
+            run(["cp", "-R", "--reflink=auto", str(source), str(package_source)])
+            run(["chmod", "-R", "u+w", str(package_source)])
+
+            environment = os.environ.copy()
+            environment.update(
+                {
+                    "BUN_INSTALL_CACHE_DIR": str(cache),
+                    "HOME": str(temporary / f"home-{platform}"),
+                }
+            )
+            Path(environment["HOME"]).mkdir()
+            for directory in (".", "packages/bun-error", "src/node-fallbacks"):
+                run(
+                    [
+                        str(bootstrap / "bin" / "bun"),
+                        "install",
+                        "--frozen-lockfile",
+                        f"--os={operating_system}",
+                        f"--cpu={cpu}",
+                    ],
+                    cwd=package_source / directory,
+                    env=environment,
+                )
+
+            output = temporary / f"output-{platform}"
+            output.mkdir()
+            run(
+                [
+                    "cp",
+                    "-R",
+                    "--parents",
+                    "node_modules",
+                    "packages/bun-error/node_modules",
+                    "src/node-fallbacks/node_modules",
+                    str(output),
+                ],
+                cwd=package_source,
+            )
+            hashes[platform] = run(["nix", "hash", "path", str(output)]).stdout.strip()
+    return hashes
+
+
+def update_package(
+    version: str,
+    revision: str,
+    source_hash: str,
+    bootstrap_hashes: dict[str, str],
+    node_hashes: dict[str, str],
+    vendor_hash: str,
+) -> None:
+    text = PACKAGE.read_text()
+    text = replace_once(
+        text,
+        r'^  version = "[^"]+";$',
+        f'  version = "{version}";',
+        flags=re.MULTILINE,
+    )
+    text = replace_once(
+        text,
+        r'^  revision = "[^"]+";$',
+        f'  revision = "{revision}";',
+        flags=re.MULTILINE,
+    )
+    text = replace_once(
+        text,
+        r'(src\s*=\s*fetchFromGitHub\s*\{.*?\bhash\s*=\s*")[^"]+',
+        rf"\g<1>{source_hash}",
+        flags=re.DOTALL,
+    )
+    for platform, hash_value in bootstrap_hashes.items():
+        text = replace_once(
+            text,
+            rf'("{re.escape(platform)}"\s*=\s*\{{.*?\bhash\s*=\s*")[^"]+',
+            rf"\g<1>{hash_value}",
+            flags=re.DOTALL,
+        )
+    for platform, hash_value in node_hashes.items():
+        text = replace_once(
+            text,
+            rf'("{re.escape(platform)}"\s*=\s*")[^"]+(";)',
+            rf"\g<1>{hash_value}\g<2>",
+        )
+    text = replace_once(
+        text,
+        r'(cargoDeps\s*=\s*rustPlatform\.fetchCargoVendor\s*\{.*?\bhash\s*=\s*")[^"]+',
+        rf"\g<1>{vendor_hash}",
+        flags=re.DOTALL,
+    )
+    text = replace_once(
+        text,
+        r"# Bun [^\n]+ accepts only LLVM 21\.1\.x\.",
+        f"# Bun {version} accepts only LLVM 21.1.x.",
+    )
+    PACKAGE.write_text(text)
+
+
+def update_webkit(revision: str, hash_value: str) -> None:
+    text = WEBKIT.read_text()
+    text = replace_once(
+        text,
+        r'^  rev = "[^"]+";$',
+        f'  rev = "{revision}";',
+        flags=re.MULTILINE,
+    )
+    text = replace_once(
+        text,
+        r'^  hash = "[^"]+";$',
+        f'  hash = "{hash_value}";',
+        flags=re.MULTILINE,
+    )
+    WEBKIT.write_text(text)
+
+
+def main() -> None:
+    parser = argparse.ArgumentParser()
+    parser.add_argument("--version", help="Update to this stable Bun version")
+    parser.add_argument(
+        "--force",
+        action="store_true",
+        help="Regenerate hashes even when the requested version is current",
+    )
+    arguments = parser.parse_args()
+
+    current = current_version()
+    tags = release_tags()
+    target = arguments.version or max(tags, key=version_key)
+    if target not in tags:
+        raise RuntimeError(f"Bun release bun-v{target} does not exist")
+    if target == current and not arguments.force:
+        print(f"Bun {current} is already up to date")
+        return
+
+    source_hash, source = prefetch_file(
+        f"https://github.com/oven-sh/bun/archive/{tags[target]}.tar.gz",
+        unpack=True,
+    )
+    validate_llvm_version(source)
+    downloads = prefetch_downloads(source_downloads(source))
+
+    bootstrap_downloads = [
+        Download(
+            platform,
+            f"https://github.com/oven-sh/bun/releases/download/bun-v{target}/{asset}.zip",
+        )
+        for platform, asset in BOOTSTRAP_ASSETS.items()
+    ]
+    bootstrap_hashes = {
+        download.name: download.hash
+        for download in prefetch_downloads(bootstrap_downloads)
+    }
+
+    webkit_revision, webkit_hash = webkit_values(source, force=arguments.force)
+
+    current_vendor_hash = re.search(
+        r'cargoDeps\s*=\s*rustPlatform\.fetchCargoVendor\s*\{.*?\bhash\s*=\s*"([^"]+)"',
+        PACKAGE.read_text(),
+        re.DOTALL,
+    )
+    if current_vendor_hash is None:
+        raise RuntimeError("Cannot find the current Cargo vendor hash")
+    vendor_hash = (
+        current_vendor_hash.group(1)
+        if target == current and not arguments.force
+        else cargo_hash(target, source)
+    )
+
+    bootstrap = bootstrap_path(target, bootstrap_hashes["x86_64-linux"])
+    node_hashes = node_modules_hashes(source, bootstrap)
+
+    update_package(
+        target,
+        tags[target],
+        source_hash,
+        bootstrap_hashes,
+        node_hashes,
+        vendor_hash,
+    )
+    SOURCES.write_text(render_sources(downloads))
+    update_webkit(webkit_revision, webkit_hash)
+
+    run(["nixfmt", str(PACKAGE), str(SOURCES), str(WEBKIT)])
+
+
+if __name__ == "__main__":
+    main()
diff --git a/pkgs/by-name/bu/bun-unwrapped/webkit.nix b/pkgs/by-name/bu/bun-unwrapped/webkit.nix
new file mode 100644
index 000000000000..79030d1e54b7
--- /dev/null
+++ b/pkgs/by-name/bu/bun-unwrapped/webkit.nix
@@ -0,0 +1,25 @@
+{ fetchgit }:
+
+fetchgit {
+  name = "bun-webkit-source";
+  url = "https://github.com/oven-sh/WebKit.git";
+  rev = "0f966e81b78c84bb23213e391bc679c4ef83e56b";
+  hash = "sha256-SoW16cPTTHicOdnSpO+hWXeGNg7/3FmecILrJIcBPkU=";
+
+  # GitHub cannot generate archives for this repository. Keep only the
+  # directories needed by WebKit's JSCOnly CMake build.
+  sparseCheckout = [
+    "Configurations"
+    "Source/cmake"
+    "Source/JavaScriptCore"
+    "Source/WTF"
+    "Source/bmalloc"
+    "Source/ThirdParty/capstone"
+    "Source/ThirdParty/gmock"
+    "Source/ThirdParty/gtest"
+    "Source/ThirdParty/unifdef"
+    "Source/ThirdParty/xdgmime"
+    "Tools/Scripts"
+    "WebKitLibraries"
+  ];
+}
diff --git a/pkgs/by-name/bu/bun/package.nix b/pkgs/by-name/bu/bun/package.nix
index 398829ec7d70..a798a75ad7fc 100644
--- a/pkgs/by-name/bu/bun/package.nix
+++ b/pkgs/by-name/bu/bun/package.nix
@@ -1,126 +1,53 @@
 {
   lib,
-  stdenvNoCC,
-  fetchurl,
-  autoPatchelfHook,
-  unzip,
-  installShellFiles,
-  makeWrapper,
-  openssl,
-  writeShellScript,
-  curl,
-  jq,
-  common-updater-scripts,
-  cctools,
-  darwin,
-  rcodesign,
+  stdenv,
+  symlinkJoin,
+  makeBinaryWrapper,
+  bun-unwrapped,
 }:
 
-stdenvNoCC.mkDerivation (finalAttrs: {
-  version = "1.4.5";
+let
+  unwrapped = bun-unwrapped;
+in
+symlinkJoin {
   pname = "bun";
+  inherit (unwrapped) version; # nixpkgs-update: no auto update
 
-  src =
-    finalAttrs.passthru.sources.${stdenvNoCC.hostPlatform.system}
-      or (throw "Unsupported system: ${stdenvNoCC.hostPlatform.system}");
-
-  sourceRoot =
-    {
-      aarch64-darwin = "bun-darwin-aarch64";
-    }
-    .${stdenvNoCC.hostPlatform.system} or null;
-
+  __structuredAttrs = true;
   strictDeps = true;
-  nativeBuildInputs = [
-    unzip
-    installShellFiles
-    makeWrapper
-  ]
-  ++ lib.optionals stdenvNoCC.hostPlatform.isLinux [ autoPatchelfHook ];
-  buildInputs = [ openssl ];
 
-  dontConfigure = true;
-  dontBuild = true;
+  paths = [ unwrapped ];
 
-  installPhase = ''
-    runHook preInstall
+  nativeBuildInputs = lib.optionals stdenv.hostPlatform.isLinux [ makeBinaryWrapper ];
 
-    install -Dm 755 ./bun $out/bin/bun
-    ln -s $out/bin/bun $out/bin/bunx
+  postBuild = lib.optionalString stdenv.hostPlatform.isLinux ''
+    wrapProgram "$out/bin/bun" \
+      --prefix C_INCLUDE_PATH : "${lib.getDev stdenv.cc.libc}/include" \
+      --prefix LIBRARY_PATH : "${lib.getLib stdenv.cc.libc}/lib"
 
-    runHook postInstall
+    rm "$out/bin/bunx"
+    ln -s bun "$out/bin/bunx"
   '';
 
-  postPhases = [ "postPatchelf" ];
-  postPatchelf =
-    lib.optionalString stdenvNoCC.hostPlatform.isDarwin ''
-      '${lib.getExe' cctools "${cctools.targetPrefix}install_name_tool"}' $out/bin/bun \
-        -change /usr/lib/libicucore.A.dylib '${lib.getLib darwin.ICU}/lib/libicucore.A.dylib'
-      '${lib.getExe rcodesign}' sign --code-signature-flags linker-signed $out/bin/bun
-    ''
-    + lib.optionalString (stdenvNoCC.buildPlatform.canExecute stdenvNoCC.hostPlatform) ''
-      installShellCompletion --cmd bun \
-        --bash <(SHELL="bash" $out/bin/bun completions) \
-        --zsh <(SHELL="zsh" $out/bin/bun completions) \
-        --fish <(SHELL="fish" $out/bin/bun completions)
-    '';
-
-  passthru = {
-    sources = {
-      "aarch64-darwin" = fetchurl {
-        url = "https://github.com/oven-sh/bun/releases/download/bun-v${finalAttrs.version}/bun-darwin-aarch64.zip";
-        hash = "sha256-tda8LhPK8U5XyJZh6J79Bz/xYWW0G/5DiCYWQQYJzRA=";
-      };
-      "aarch64-linux" = fetchurl {
-        url = "https://github.com/oven-sh/bun/releases/download/bun-v${finalAttrs.version}/bun-linux-aarch64.zip";
-        hash = "sha256-GGVqO/DqVkH1eWrkITt1JVV5pwoP3tLzN5M3hVaM34Q=";
-      };
-      "x86_64-linux" = fetchurl {
-        url = "https://github.com/oven-sh/bun/releases/download/bun-v${finalAttrs.version}/bun-linux-x64-baseline.zip";
-        hash = "sha256-3LI6GKHC//EtV7zvaW27tC62f94p9DgW7LWVRZokxGM=";
-      };
-    };
-    updateScript = writeShellScript "update-bun" ''
-      set -o errexit
-      export PATH="${
-        lib.makeBinPath [
-          curl
-          jq
-          common-updater-scripts
-        ]
-      }"
-      NEW_VERSION=$(curl --silent https://api.github.com/repos/oven-sh/bun/releases/latest | jq '.tag_name | ltrimstr("bun-v")' --raw-output)
-      if [[ "${finalAttrs.version}" = "$NEW_VERSION" ]]; then
-          echo "The new version same as the old version."
-          exit 0
-      fi
-      for platform in ${lib.escapeShellArgs finalAttrs.meta.platforms}; do
-        update-source-version "bun" "$NEW_VERSION" --ignore-same-version --source-key="sources.$platform"
-      done
-    '';
+  passthru = (removeAttrs unwrapped.passthru [ "updateScript" ]) // {
+    inherit unwrapped;
   };
+
   meta = {
-    homepage = "https://bun.sh";
-    changelog = "https://bun.sh/blog/bun-v${finalAttrs.version}";
-    description = "Incredibly fast JavaScript runtime, bundler, transpiler and package manager – all in one";
-    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
-    longDescription = ''
-      All in one fast & easy-to-use tool. Instead of 1,000 node_modules for development, you only need bun.
-    '';
-    license = with lib.licenses; [
-      mit # bun core
-      lgpl21Only # javascriptcore and webkit
-    ];
-    mainProgram = "bun";
-    maintainers = with lib.maintainers; [
-      DAlperin
-      jk
-      thilobillerbeck
-      cdmistman
-    ];
-    platforms = builtins.attrNames finalAttrs.passthru.sources;
-    # Broken for Musl at 2024-01-13, tracking issue:
-    # https://github.com/NixOS/nixpkgs/issues/280716
-    broken = stdenvNoCC.hostPlatform.isMusl;
+    inherit (unwrapped.meta)
+      changelog
+      description
+      homepage
+      license
+      mainProgram
+      maintainers
+      platforms
+      ;
+
+    # The wrapper is cheap to build locally and should not be a Hydra job.
+    hydraPlatforms = [ ];
+
+    # Prefer the wrapper when both packages are installed in the same profile.
+    priority = (unwrapped.meta.priority or lib.meta.defaultPriority) - 1;
   };
-})
+}
