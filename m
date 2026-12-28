From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] librepaper: init at 0.0.106
Date: Mon, 28 Dec 2026 22:16:45 +0000
Message-ID: <608691.patch.98d0681de1c3@nixpkgs.nixlore.dev>
In-Reply-To: <608691@nixpkgs.nixlore.dev>
References: <608691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608691/commits/98d0681de1c3af0013942ac33cc0c4bfae1d65f6
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/librepaper/package.nix | 339 +++++++++++++++++++++++++
 1 file changed, 339 insertions(+)
 create mode 100644 pkgs/by-name/li/librepaper/package.nix

diff --git a/pkgs/by-name/li/librepaper/package.nix b/pkgs/by-name/li/librepaper/package.nix
new file mode 100644
index 000000000000..ee6f87988b06
--- /dev/null
+++ b/pkgs/by-name/li/librepaper/package.nix
@@ -0,0 +1,339 @@
+{
+  lib,
+  stdenv,
+  rustPlatform,
+  fetchFromGitHub,
+  fetchurl,
+  bun,
+  nodejs,
+  pkg-config,
+  cargo-tauri,
+  wrapGAppsHook3,
+  makeBinaryWrapper,
+  writableTmpDirAsHomeHook,
+  zstd,
+  aws-lc,
+  sqlite,
+  gtk3,
+  webkitgtk_4_1,
+  libsoup_3,
+  glib-networking,
+  libayatana-appindicator,
+  versionCheckHook,
+  nix-update-script,
+}:
+
+let
+  pname = "librepaper";
+  version = "0.0.106";
+
+  src = fetchFromGitHub {
+    owner = "LibrePaper";
+    repo = "librepaper";
+    tag = "v${version}";
+    hash = "sha256-qQ1/xPeo55jBkU8Nl2AgFGPpCbfSFhZZ5rtEo0gwa38=";
+  };
+
+  # Pinned browser build inputs from assets.lock and web/loro-codemirror.lock.
+  loroCodemirror = fetchFromGitHub {
+    owner = "vincentarelbundock";
+    repo = "loro-codemirror";
+    rev = "12c2d7bb0ccb7b0500346fec8944c316f4f59cc4";
+    hash = "sha256-eQLaM5h1WeOtg2wwdwsKLXVfjiOcpjvPEjFgmt3y3eU=";
+  };
+
+  quartoJs = fetchurl {
+    url = "https://github.com/LibrePaper/wasm-upstream/releases/download/v1.4.0/quarto.js";
+    hash = "sha256-dLBK3o9NPn1ya5uzXmMClu1LCNsMk6V9h5xEUQ6GYq0=";
+  };
+
+  quartoWasm = fetchurl {
+    url = "https://github.com/LibrePaper/wasm-upstream/releases/download/v1.4.0/quarto.wasm";
+    hash = "sha256-+VPBzFytteP2qiQNprk3XwRUaoSPDMrmlB5LJ99jcic=";
+  };
+
+  latexmlGlue = fetchurl {
+    url = "https://github.com/LibrePaper/wasm-latex/releases/download/latexml-2026.12.22/latexml-glue.json";
+    hash = "sha256-91kVjq2iL+h1LyH0L78n6Z2x6J4SeQJjKSsI+ZepEaI=";
+  };
+
+  latexmlWasm = fetchurl {
+    url = "https://github.com/LibrePaper/wasm-latex/releases/download/latexml-2026.12.22/latexml.wasm";
+    hash = "sha256-RF1ZXzBi1HB3Nw+jZ7xwCEPH4vDtjWS6xV3HB1xid4I=";
+  };
+
+  bunDeps = stdenv.mkDerivation {
+    pname = "${pname}-bun-deps";
+    inherit version src;
+
+    __structuredAttrs = true;
+    strictDeps = true;
+
+    impureEnvVars = lib.fetchers.proxyImpureEnvVars ++ [
+      "GIT_PROXY_COMMAND"
+      "SOCKS_SERVER"
+    ];
+
+    nativeBuildInputs = [
+      bun
+      writableTmpDirAsHomeHook
+      zstd
+    ];
+
+    dontConfigure = true;
+    dontFixup = true;
+
+    buildPhase = ''
+      runHook preBuild
+
+      export BUN_INSTALL_CACHE_DIR=$(mktemp -d)/bun-cache
+      pushd web
+      bun pm fetch --os='*' --cpu='*' --libc='*'
+      popd
+
+      find "$BUN_INSTALL_CACHE_DIR" -mindepth 2 -maxdepth 3 -type l -delete
+      find "$BUN_INSTALL_CACHE_DIR" -mindepth 1 -maxdepth 2 -type d -empty -delete
+
+      runHook postBuild
+    '';
+
+    installPhase = ''
+      runHook preInstall
+
+      mkdir -p $out
+      LC_ALL=C tar \
+        --sort=name \
+        --mtime="@$SOURCE_DATE_EPOCH" \
+        --owner=0 --group=0 --numeric-owner \
+        --pax-option=exthdr.name=%d/PaxHeaders/%f,delete=atime,delete=ctime \
+        --zstd -cf $out/bun-cache.tar.zst \
+        -C "$BUN_INSTALL_CACHE_DIR" .
+
+      runHook postInstall
+    '';
+
+    outputHash = "sha256-HNG8LIqphz9vf8CstIGb2V5omiVao86sv7Rc5I9ErUE=";
+    outputHashMode = "recursive";
+  };
+
+  web = stdenv.mkDerivation {
+    pname = "${pname}-web";
+    inherit version src;
+
+    __structuredAttrs = true;
+    strictDeps = true;
+
+    nativeBuildInputs = [
+      bun
+      nodejs
+      writableTmpDirAsHomeHook
+      zstd
+    ];
+
+    # Keep the compiled Bun bridge binary's appended bytecode trailer intact.
+    dontStrip = true;
+
+    configurePhase = ''
+      runHook preConfigure
+
+      mkdir -p web/vendor/loro-codemirror web/glue web/wasm
+      cp ${loroCodemirror}/src/{index.ts,sync.ts,undo.ts,awareness.ts,ephemeral.ts,utils.ts} \
+         ${loroCodemirror}/LICENSE \
+         web/vendor/loro-codemirror/
+      cp ${quartoJs} web/glue/quarto.js
+      cp ${quartoWasm} web/wasm/quarto.wasm
+      cp ${latexmlGlue} web/glue/latexml-glue.json
+      cp ${latexmlWasm} web/wasm/latexml.wasm
+
+      export BUN_INSTALL_CACHE_DIR="$(mktemp -d)"
+      tar --zstd --no-same-owner \
+        -xf "${bunDeps}/bun-cache.tar.zst" \
+        -C "$BUN_INSTALL_CACHE_DIR"
+
+      pushd web
+      bun install --offline --frozen-lockfile --ignore-scripts
+      patchShebangs node_modules
+      popd
+
+      runHook postConfigure
+    '';
+
+    buildPhase = ''
+      runHook preBuild
+
+      pushd web
+      bun run build
+      cp ../README.md dist/README.md
+      bun editors/build-bridge.mjs ${stdenv.hostPlatform.rust.rustcTarget} "$PWD/librepaper-bridge"
+      popd
+
+      runHook postBuild
+    '';
+
+    installPhase = ''
+      runHook preInstall
+
+      mkdir -p $out
+      cp -r web/dist $out/dist
+      install -Dm755 web/librepaper-bridge $out/librepaper-bridge
+
+      runHook postInstall
+    '';
+  };
+
+  cli = rustPlatform.buildRustPackage {
+    pname = "${pname}-cli";
+    inherit version src;
+
+    __structuredAttrs = true;
+
+    cargoHash = "sha256-ldqiUNqfOAriWv39CNmuQ0wvj28Tv99y+uKqik3OfOM=";
+
+    postPatch = ''
+      substituteInPlace .cargo/config.toml \
+        --replace-fail '"-C", "link-arg=-fuse-ld=mold"' ""
+      substituteInPlace crates/librepaper/build.rs \
+        --replace-fail \
+          'let status = Command::new("bun")' \
+          'if let Ok(prebuilt) = env::var("LIBREPAPER_PREBUILT_BRIDGE") { std::fs::copy(&prebuilt, &output).expect("copy prebuilt bridge"); println!("cargo:rustc-cfg=librepaper_bridge_embedded"); return; } let status = Command::new("bun")'
+    '';
+
+    preBuild = ''
+      cp -r ${web}/dist web/dist
+    '';
+
+    env = {
+      LIBREPAPER_VERSION = "v${version}";
+      LIBREPAPER_BUILD_BRIDGE = "1";
+      LIBREPAPER_PREBUILT_BRIDGE = "${web}/librepaper-bridge";
+    };
+
+    cargoBuildFlags = [
+      "-p"
+      "librepaper"
+      "--bin"
+      "librepaper"
+    ];
+
+    # Integration tests require PostgreSQL, browser harnesses, or the full workspace.
+    doCheck = false;
+
+    nativeBuildInputs = [
+      pkg-config
+    ];
+
+    buildInputs = [
+      aws-lc
+      sqlite
+      zstd
+    ];
+  };
+in
+rustPlatform.buildRustPackage (finalAttrs: {
+  inherit pname version src;
+
+  __structuredAttrs = true;
+
+  cargoRoot = "desktop";
+  buildAndTestSubdir = finalAttrs.cargoRoot;
+
+  cargoHash = "sha256-ua9n3P6vglZ4ZN91ma1mWY7yd8T8dlz6rT1MUGqgzs8=";
+
+  postPatch = ''
+    substituteInPlace .cargo/config.toml \
+      --replace-fail '"-C", "link-arg=-fuse-ld=mold"' ""
+  '';
+
+  preBuild = ''
+    mkdir -p desktop/binaries
+    cp ${lib.getExe' cli "librepaper"} desktop/binaries/librepaper-${stdenv.hostPlatform.rust.rustcTarget}
+  '';
+
+  nativeBuildInputs = [
+    cargo-tauri.hook
+    pkg-config
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isLinux [
+    wrapGAppsHook3
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isDarwin [
+    makeBinaryWrapper
+  ];
+
+  buildInputs = [
+    aws-lc
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isLinux [
+    gtk3
+    webkitgtk_4_1
+    libsoup_3
+    glib-networking
+    libayatana-appindicator
+  ];
+
+  # Only wrap librepaper-desktop with GTK/WebKitGTK environment variables,
+  # leaving the bundled librepaper CLI binary unwrapped.
+  dontWrapGApps = stdenv.hostPlatform.isLinux;
+
+  preFixup = lib.optionalString stdenv.hostPlatform.isLinux ''
+    gappsWrapperArgs+=(
+      --prefix LD_LIBRARY_PATH : "${lib.makeLibraryPath [ libayatana-appindicator ]}"
+    )
+  '';
+
+  postFixup =
+    lib.optionalString stdenv.hostPlatform.isLinux ''
+      wrapGApp "$out/bin/librepaper-desktop"
+    ''
+    + lib.optionalString stdenv.hostPlatform.isDarwin ''
+      makeWrapper "$out/Applications/LibrePaper.app/Contents/MacOS/librepaper-desktop" "$out/bin/librepaper-desktop"
+      ln -s "$out/Applications/LibrePaper.app/Contents/MacOS/librepaper" "$out/bin/librepaper"
+    '';
+
+  nativeInstallCheckInputs = [
+    versionCheckHook
+    writableTmpDirAsHomeHook
+  ];
+  doInstallCheck = true;
+  versionCheckProgram = "${placeholder "out"}/bin/librepaper";
+  versionCheckProgramArg = "--version";
+
+  postInstallCheck = ''
+    response="$(printf '%s\n' '{"id":1,"method":"status"}' | "$out/bin/librepaper" bridge)"
+    case "$response" in
+      *'"result":{"state":"offline"}'*) ;;
+      *)
+        echo "embedded bridge smoke test failed: $response" >&2
+        exit 1
+        ;;
+    esac
+  '';
+
+  passthru = {
+    inherit bunDeps web cli;
+    updateScript = nix-update-script {
+      extraArgs = [
+        "--subpackage"
+        "bunDeps"
+        "--subpackage"
+        "cli"
+      ];
+    };
+  };
+
+  meta = {
+    description = "Free collaborative writing, editing, and commenting platform";
+    longDescription = ''
+      LibrePaper is a collaborative editor for LaTeX, Typst, Quarto, Markdown
+      and HTML projects. This package includes both the LibrePaper desktop
+      application (librepaper-desktop) and the librepaper command-line tool
+      and server.
+    '';
+    homepage = "https://librepaper.org";
+    changelog = "https://github.com/LibrePaper/librepaper/blob/${src.tag}/CHANGELOG.md";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ drupol ];
+    platforms = lib.platforms.linux ++ lib.platforms.darwin;
+    mainProgram = "librepaper-desktop";
+  };
+})
