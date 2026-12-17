From: "eljamm" <fedi.jamoussi@protonmail.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] novywave: init at 0.2.1
Date: Thu, 17 Dec 2026 07:25:54 +0000
Message-ID: <603536.patch.107c76c255c5@nixpkgs.nixlore.dev>
In-Reply-To: <603536@nixpkgs.nixlore.dev>
References: <603536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603536/commits/107c76c255c55fa941d435dd06dfb5341a21c88b
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-By: `DeepSeek V4.1 Flash 1214`
---
 pkgs/by-name/no/novywave/index.html  |  15 +++
 pkgs/by-name/no/novywave/package.nix | 163 +++++++++++++++++++++++++++
 2 files changed, 178 insertions(+)
 create mode 100644 pkgs/by-name/no/novywave/index.html
 create mode 100644 pkgs/by-name/no/novywave/package.nix

diff --git a/pkgs/by-name/no/novywave/index.html b/pkgs/by-name/no/novywave/index.html
new file mode 100644
index 000000000000..8baf3f280d87
--- /dev/null
+++ b/pkgs/by-name/no/novywave/index.html
@@ -0,0 +1,15 @@
+<!doctype html>
+<html>
+  <head>
+    <meta charset="utf-8" />
+    <meta name="viewport" content="width=device-width, initial-scale=1" />
+    <title>NovyWave</title>
+  </head>
+  <body>
+    <section id="app"></section>
+    <script type="module">
+      import init from "/_api/pkg/frontend_@FRONTEND_BUILD_ID@.js";
+      init({ module_or_path: '/_api/pkg/frontend_bg_@FRONTEND_BUILD_ID@.wasm' });
+    </script>
+  </body>
+</html>
diff --git a/pkgs/by-name/no/novywave/package.nix b/pkgs/by-name/no/novywave/package.nix
new file mode 100644
index 000000000000..e6a050bfcde4
--- /dev/null
+++ b/pkgs/by-name/no/novywave/package.nix
@@ -0,0 +1,163 @@
+{
+  lib,
+  stdenv,
+  rustPlatform,
+  fetchFromGitHub,
+  replaceVars,
+  nix-update-script,
+
+  # build-time
+  binaryen,
+  cargo-tauri,
+  lld,
+  pkg-config,
+  wasm-bindgen-cli_0_2_100,
+  wrapGAppsHook3,
+
+  # run-time
+  atk,
+  cairo,
+  gdk-pixbuf,
+  glib,
+  gtk3,
+  libsoup_3,
+  openssl,
+  pango,
+  webkitgtk_4_1,
+  zstd,
+}:
+
+# NOTE: This project uses the MoonZoon Rust full-stack framework which isn't
+# available in Nixpkgs, yet. Currently, it's easier to replicate what it's
+# doing in the build than try to package it given that it requires lot of
+# patching to work with Nix.
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "novy-wave";
+  version = "0.2.1";
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  src = fetchFromGitHub {
+    owner = "NovyWave";
+    repo = "NovyWave";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-tFSOEeRHkEfgiYfkAv6+ElHFn5vmJdq+d8Rzb+dqDGQ=";
+  };
+
+  cargoHash = "sha256-8TT+UMX1SklMf39GAjYb0oTh0hMXj/wbIv5CoS9oR5g=";
+
+  patchPhase = ''
+    # disable to skip private key requirement
+    substituteInPlace src-tauri/tauri.conf.json \
+      --replace-fail \
+        '"createUpdaterArtifacts": true,' \
+        '"createUpdaterArtifacts": false,'
+
+    substituteInPlace src-chrome/src/main.rs \
+      --replace-fail '#!/usr/bin/env bash' '#!${stdenv.shell}'
+  '';
+
+  nativeBuildInputs = [
+    binaryen # provides wasm-opt for optimization
+    cargo-tauri.hook
+    lld
+    pkg-config
+    wasm-bindgen-cli_0_2_100 # match with upstream's version, if possible
+    wrapGAppsHook3
+  ];
+
+  buildInputs = [
+    atk
+    cairo
+    gdk-pixbuf
+    glib
+    gtk3
+    libsoup_3
+    openssl
+    pango
+    webkitgtk_4_1 # required by tauri
+    zstd
+  ];
+
+  env = {
+    ZSTD_SYS_USE_PKG_CONFIG = true;
+    NOVYWAVE_PLATFORM = "TAURI";
+    FRONTEND_BUILD_ID = "1";
+    # Follow what upstream sets, see:
+    # - https://github.com/NovyWave/NovyWave/blob/c8d16adfe9/Makefile.toml#L507
+    # - https://github.com/MoonZoon/MoonZoon/blob/19c6cf6b4d/crates/mzoon/src/set_env_vars.rs
+    CACHE_BUSTING = "true";
+    FRONTEND_DIST = "true";
+    COMPRESSED_PKG = "false";
+  };
+
+  preBuild = ''
+    # Build the WASM frontend, mirroring MoonZoon
+    # https://github.com/MoonZoon/MoonZoon/blob/19c6cf6b4d/crates/mzoon/src/build_frontend.rs#L203-L206
+    CARGO_PROFILE_RELEASE_OPT_LEVEL=z \
+    CARGO_PROFILE_RELEASE_CODEGEN_UNITS=1 \
+    CARGO_PROFILE_RELEASE_LTO=true \
+      cargo build --offline --release --bin frontend --target wasm32-unknown-unknown
+
+    # https://github.com/MoonZoon/MoonZoon/blob/19c6cf6b4d/crates/mzoon/src/wasm_bindgen.rs#L73
+    wasm-bindgen --target web --no-typescript --weak-refs \
+      --out-dir frontend/pkg \
+      target/wasm32-unknown-unknown/release/frontend.wasm
+
+    # https://github.com/MoonZoon/MoonZoon/blob/19c6cf6b4d/crates/mzoon/src/wasm_opt.rs#L64
+    wasm-opt -Oz --enable-reference-types \
+      frontend/pkg/frontend_bg.wasm \
+      --output frontend/pkg/frontend_bg.wasm
+
+    # Build the embedded backend binary
+    mkdir -p backend/private
+    cargo build --offline --release --bin backend
+    printf '%s' "$FRONTEND_BUILD_ID" > backend/private/build_id
+
+    if [ -d frontend/pkg/snippets ]; then
+      mv frontend/pkg/snippets "frontend/pkg/snippets_''${FRONTEND_BUILD_ID}"
+      substituteInPlace frontend/pkg/frontend.js \
+        --replace-fail \
+          "from './snippets/" \
+          "from './snippets_''${FRONTEND_BUILD_ID}/"
+    fi
+
+    mv frontend/pkg/frontend.js "frontend/pkg/frontend_''${FRONTEND_BUILD_ID}.js"
+    mv frontend/pkg/frontend_bg.wasm "frontend/pkg/frontend_bg_''${FRONTEND_BUILD_ID}.wasm"
+    printf '%s' "$FRONTEND_BUILD_ID" > frontend/pkg/build_id
+
+    # Assemble the frontend resources
+    rm -rf frontend_dist/_api _api
+    mkdir -p frontend_dist/_api
+    cp -r frontend/pkg frontend_dist/_api/pkg
+    cp -r public frontend_dist/_api/public
+    cp -r frontend_dist/_api _api
+
+    # - https://github.com/MoonZoon/MoonZoon/blob/19c6cf6b4d/crates/moon/src/frontend.rs#L71-L174
+    # - https://github.com/MoonZoon/MoonZoon/blob/19c6cf6b4d/crates/mzoon/src/frontend_dist.rs#L49-L56
+    cp --no-preserve=mode \
+      ${replaceVars ./index.html { inherit (finalAttrs.env) FRONTEND_BUILD_ID; }} \
+      frontend_dist/index.html
+  '';
+
+  checkFlags = lib.optionals (!stdenv.hostPlatform.isWasm) [
+    "--skip=selected_variables::tests::regrouping_enforces_single_group_membership"
+    "--skip=selected_variables::tests::removing_variable_drops_small_groups"
+  ];
+
+  passthru = {
+    updateScript = nix-update-script { };
+  };
+
+  meta = {
+    description = "Waveform viewer for VCD, FST, and GHW files";
+    homepage = "https://github.com/NovyWave/NovyWave";
+    changelog = "https://github.com/NovyWave/NovyWave/blob/${finalAttrs.src.rev}/CHANGELOG.md";
+    mainProgram = "novywave";
+    license = lib.licenses.mit;
+    platforms = lib.platforms.all;
+    maintainers = with lib.maintainers; [ eljamm ];
+    teams = with lib.teams; [ ngi ];
+  };
+})
