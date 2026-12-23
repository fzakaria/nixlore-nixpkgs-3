From: "yankedi" <85004029+yankedi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] arachne: init at 0.4.0
Date: Wed, 23 Dec 2026 13:07:15 +0000
Message-ID: <606404.patch.f1810e8ff7d9@nixpkgs.nixlore.dev>
In-Reply-To: <606404@nixpkgs.nixlore.dev>
References: <606404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606404/commits/f1810e8ff7d9bca6ad789a818172ddc989fcc33d
X-GitHub-Login: yankedi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Antigravity (Gemini 4 Neon)
---
 pkgs/by-name/ar/arachne/package.nix | 347 ++++++++++++++++++++++++++++
 1 file changed, 347 insertions(+)
 create mode 100644 pkgs/by-name/ar/arachne/package.nix

diff --git a/pkgs/by-name/ar/arachne/package.nix b/pkgs/by-name/ar/arachne/package.nix
new file mode 100644
index 000000000000..aaf12db8a778
--- /dev/null
+++ b/pkgs/by-name/ar/arachne/package.nix
@@ -0,0 +1,347 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  rustPlatform,
+  rustc,
+  cargo,
+  fetchNpmDeps,
+  npmHooks,
+  nodejs_24,
+  electron_45,
+  wasm-bindgen-cli_0_2_130,
+  pkg-config,
+  makeWrapper,
+  desktop-file-utils,
+  freetype,
+  zlib,
+  libGL,
+  vulkan-loader,
+  pciutils,
+  playwright-driver,
+  openimagedenoise,
+  versionCheckHook,
+  withOidn ? true,
+}:
+
+let
+  chromeDir =
+    {
+      x86_64-linux = "chrome-headless-shell-linux64";
+      aarch64-linux = "chrome-headless-shell-linux-arm64";
+    }
+    .${stdenv.hostPlatform.system} or (throw "Unsupported system: ${stdenv.hostPlatform.system}");
+
+  playwrightHeadlessShell = "${playwright-driver.components.chromium-headless-shell}/${chromeDir}/chrome-headless-shell";
+in
+stdenv.mkDerivation (finalAttrs: {
+  pname = "arachne";
+  version = "0.4.0";
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "AvroraCL";
+    repo = "arachne";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-Vd6930UABJwLg1vxSIS2HlO7Ma7/uV+KiPIFf04Wp3w=";
+  };
+
+  cargoDeps = rustPlatform.fetchCargoVendor {
+    pname = "${finalAttrs.pname}-native-paint";
+    inherit (finalAttrs) version src;
+    sourceRoot = "${finalAttrs.src.name}/workbench/console/native-paint";
+    hash = "sha256-3dnpYMGX3e6A2RxfRaWUerA3BF/b0fXJYagkQC7t12A=";
+  };
+  cargoRoot = "workbench/console/native-paint";
+
+  env.ocrCargoDeps = rustPlatform.fetchCargoVendor {
+    pname = "${finalAttrs.pname}-ocr-wasm";
+    inherit (finalAttrs) version src;
+    sourceRoot = "${finalAttrs.src.name}/workbench/console/native-paint/ocr-wasm";
+    hash = "sha256-gDtAdBofd6Q/QVS0cVf+B1KhVtjZfF/6xuGTtW3kQ90=";
+  };
+
+  npmDeps = fetchNpmDeps {
+    inherit (finalAttrs) pname version src;
+    sourceRoot = "${finalAttrs.src.name}/workbench/console";
+    hash = "sha256-6A+SJkd9Tdjp2crTdher9XEZdUEAFGieWwFUkE/YlQI=";
+  };
+  npmRoot = "workbench/console";
+  npmFlags = [ "--ignore-scripts" ];
+
+  nativeBuildInputs = [
+    rustPlatform.cargoSetupHook
+    rustc
+    rustc.llvmPackages.lld
+    cargo
+    wasm-bindgen-cli_0_2_130
+    npmHooks.npmConfigHook
+    nodejs_24
+    pkg-config
+    makeWrapper
+    desktop-file-utils
+  ];
+
+  buildInputs = [
+    freetype
+    zlib
+  ];
+
+  postPatch = ''
+    # Unvendor bundled FreeType/libpng source tarballs and link system freetype
+    # without modifying Cargo.lock.
+    rm workbench/console/native-paint/vendor/freetype-sys/freetype-*.tar.xz
+    rm workbench/console/native-paint/vendor/freetype-sys/libpng-*.tar.xz
+    cat > workbench/console/native-paint/vendor/freetype-sys/build.rs <<'EOF'
+    fn main() {
+        println!("cargo:rustc-link-lib=freetype");
+    }
+    EOF
+
+    # Remove prebuilt WebAssembly artifacts so all kernels are rebuilt from source.
+    rm -f \
+      workbench/console/public/chromove-dds.wasm \
+      workbench/console/public/image-move-kernel.wasm \
+      workbench/console/public/neural-render.wasm \
+      workbench/console/public/project-transaction-kernel.wasm \
+      workbench/console/public/serial-ocr.wasm \
+      workbench/console/public/serial-ocr-loader.mjs \
+      workbench/console/public/stroke-kernel.wasm \
+      workbench/console/public/update-policy.wasm \
+      workbench/console/public/uv-selection-kernel.wasm
+
+    # Prepare vendored crates for the standalone ocr-wasm workspace.
+    (
+      cd workbench/console/native-paint/ocr-wasm
+      cargoRoot="" cargoDeps=$ocrCargoDeps cargoSetupPostUnpackHook
+      cargoRoot="" cargoDeps=$ocrCargoDeps cargoSetupPostPatchHook
+    )
+  '';
+
+  buildPhase = ''
+    runHook preBuild
+
+    pushd workbench/console/native-paint
+
+    cargo build --offline --frozen --release -p arachne_paint -p arachne-cli --lib --bins
+    cp target/release/libarachne_paint.so target/release/arachne-paint-tools target/release/arachne ../
+
+    for spec in \
+      "arachne_neural_render:neural-render.wasm" \
+      "arachne_update_policy:update-policy.wasm" \
+      "chromove_dds:chromove-dds.wasm" \
+      "arachne_stroke_codec:stroke-kernel.wasm" \
+      "arachne_project_transaction:project-transaction-kernel.wasm" \
+      "arachne_uv_selection:uv-selection-kernel.wasm"
+    do
+      pkg="''${spec%%:*}"
+      outname="''${spec#*:}"
+      cargo rustc --offline --frozen --release --package "$pkg" --target wasm32-unknown-unknown -- -C strip=symbols
+      install -Dm644 "target/wasm32-unknown-unknown/release/$pkg.wasm" "../public/$outname"
+    done
+
+    rustc move_preview.rs \
+      --crate-name arachne_move_preview \
+      --target wasm32-unknown-unknown \
+      --crate-type cdylib \
+      --edition 2021 \
+      -C opt-level=3 \
+      -C panic=abort \
+      -C strip=symbols \
+      -C link-arg=-zstack-size=65536 \
+      -C link-arg=--export=__heap_base \
+      -o ../public/image-move-kernel.wasm
+    chmod 0644 ../public/image-move-kernel.wasm
+
+    pushd ocr-wasm
+    cargo build --offline --frozen --release --target wasm32-unknown-unknown
+    wasm-bindgen --target web --no-typescript --out-dir target/pkg --out-name serial \
+      target/wasm32-unknown-unknown/release/arachne_serial_ocr.wasm
+    install -Dm644 target/pkg/serial_bg.wasm ../../public/serial-ocr.wasm
+    install -Dm644 target/pkg/serial.js ../../public/serial-ocr-loader.mjs
+    popd
+
+    popd
+
+    runHook postBuild
+  '';
+
+  doCheck = true;
+  checkPhase = ''
+    runHook preCheck
+
+    pushd workbench/console/native-paint
+    cargo test --offline --frozen --release -p arachne_paint --lib material_mask
+    popd
+
+    runHook postCheck
+  '';
+
+  installPhase = ''
+    runHook preInstall
+
+    local resources="$out/lib/arachne/resources"
+    local app="$resources/app"
+    local workspace="$resources/workspace"
+    local target="$workspace/workbench/console"
+    mkdir -p "$app" "$target/node_modules" "$resources/runtime/node/bin" "$resources/runtime/browser"
+
+    cp workspace-paths.json LICENSE THIRD_PARTY.md "$workspace/"
+    cp -r workbench/console/release-support/licenses "$resources/licenses"
+
+    cp workbench/console/*.mjs workbench/console/package.json workbench/console/package-lock.json "$target/"
+    cp -r workbench/console/public "$target/public"
+    install -Dm755 workbench/console/arachne "$target/arachne"
+    install -Dm755 workbench/console/arachne-paint-tools "$target/arachne-paint-tools"
+    install -Dm755 workbench/console/libarachne_paint.so "$target/libarachne_paint.so"
+
+    for dep in manifold-3d oidn-webgpu three three-gpu-pathtracer three-mesh-bvh xatlas-web; do
+      cp -r --no-preserve=mode "workbench/console/node_modules/$dep" "$target/node_modules/$dep"
+    done
+    cp -r --no-preserve=mode "${playwright-driver}" "$target/node_modules/playwright-core"
+
+    (
+      cd workbench/console
+      node --input-type=module -e '
+        import { bundleWorkbench } from "./scripts/bundle-workbench.mjs";
+        import { stagePackages } from "./extension-package.mjs";
+        const target = process.argv[1];
+        await bundleWorkbench(process.cwd(), target);
+        await stagePackages(process.cwd(), target);
+      ' "$target"
+    )
+
+    local demo_inputs
+    demo_inputs="$("$target/arachne-paint-tools" stage-release-demo "$PWD/workbench/console" "$workspace" "1970-01-01T00:00:00.000Z")"
+    node --input-type=module -e '
+      import fs from "node:fs";
+      import crypto from "node:crypto";
+      const [dest, version, platform, electronVer, nodeVer, browserVer, inputsJson] = process.argv.slice(1);
+      const h = crypto.createHash("sha256").update(`arachne:''${version}:''${platform}`).digest();
+      h[6] = (h[6] & 0x0f) | 0x50;
+      h[8] = (h[8] & 0x3f) | 0x80;
+      const hex = h.subarray(0, 16).toString("hex");
+      const buildId = `''${hex.slice(0,8)}-''${hex.slice(8,12)}-''${hex.slice(12,16)}-''${hex.slice(16,20)}-''${hex.slice(20,32)}`;
+      const info = {
+        version,
+        packageVersion: version,
+        buildId,
+        sourceCommit: "v" + version,
+        sourceDirty: false,
+        platform,
+        electron: electronVer,
+        node: "v" + nodeVer,
+        browser: browserVer,
+        created: "1970-01-01T00:00:00.000Z",
+        inputs: JSON.parse(inputsJson),
+        updateKey: null,
+      };
+      fs.writeFileSync(dest, JSON.stringify(info) + "\n");
+    ' "$resources/build-info.json" \
+      "${finalAttrs.version}" \
+      "linux-${if stdenv.hostPlatform.isAarch64 then "arm64" else "x64"}" \
+      "${electron_45.version}" \
+      "${nodejs_24.version}" \
+      "${playwright-driver.browsersJSON."chromium-headless-shell".browserVersion}" \
+      "$demo_inputs"
+
+    for f in main.mjs preload.cjs project-file.mjs window-state.mjs download-target.mjs close-check.mjs native-service.mjs; do
+      cp "workbench/console/release-support/windows/$f" "$app/$f"
+    done
+    cp workbench/console/release-support/windows/app.json "$app/package.json"
+    cp workbench/console/release-support/windows/arachne-desktop.png "$app/arachne.png"
+    printf '{}\n' > "$app/menu-icons.json"
+
+    # plugins/runtime.mjs checks these paths with lstatSync().isFile(), so they
+    # must be regular wrapper files rather than symlinks.
+    makeWrapper "${lib.getExe nodejs_24}" "$resources/runtime/node/bin/node"
+    makeWrapper "${playwrightHeadlessShell}" "$resources/runtime/browser/chrome-headless-shell" \
+      --prefix LD_LIBRARY_PATH : "${
+        lib.makeLibraryPath [
+          libGL
+          vulkan-loader
+          pciutils
+        ]
+      }"
+
+    ${lib.optionalString withOidn ''
+      mkdir -p "$target/oidn/lib"
+      ln -s "${openimagedenoise}/lib/libOpenImageDenoise.so" "$target/oidn/lib/libOpenImageDenoise.so"
+    ''}
+
+    # Keep the arachne ELF inside resources/workspace/workbench/console so
+    # /proc/self/exe resolves adjacent native tools and workspace-paths.json.
+    makeWrapper "$target/arachne" "$out/bin/arachne"${lib.optionalString withOidn ''
+      \
+           --set-default ARACHNE_OIDN_LIBRARY "${openimagedenoise}/lib/libOpenImageDenoise.so"''}
+
+    makeWrapper "${lib.getExe electron_45}" "$out/bin/arachne-desktop" \
+      --add-flags "$app" \
+      --add-flags "\''${NIXOS_OZONE_WL:+\''${WAYLAND_DISPLAY:+--ozone-platform-hint=auto --enable-features=WaylandWindowDecorations --enable-wayland-ime=true}}"${lib.optionalString withOidn ''
+        \
+             --set-default ARACHNE_OIDN_LIBRARY "${openimagedenoise}/lib/libOpenImageDenoise.so"''}
+
+    install -Dm644 workbench/console/release-support/linux/com.arachne.Workbench.desktop \
+      "$out/share/applications/com.arachne.Workbench.desktop"
+    desktop-file-validate "$out/share/applications/com.arachne.Workbench.desktop"
+    install -Dm644 workbench/console/release-support/linux/com.arachne.Workbench.xml \
+      "$out/share/mime/packages/com.arachne.Workbench.xml"
+    install -Dm644 workbench/console/release-support/windows/arachne-desktop.png \
+      "$out/share/icons/hicolor/512x512/apps/com.arachne.Workbench.png"
+
+    runHook postInstall
+  '';
+
+  doInstallCheck = true;
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  versionCheckProgram = "${placeholder "out"}/bin/arachne";
+
+  installCheckPhase = ''
+    runHook preInstallCheck
+
+    local resources="$out/lib/arachne/resources"
+    local console="$resources/workspace/workbench/console"
+    local node_bin="$resources/runtime/node/bin/node"
+    local browser_bin="$resources/runtime/browser/chrome-headless-shell"
+
+    test -f "$node_bin" && test ! -L "$node_bin"
+    test -f "$browser_bin" && test ! -L "$browser_bin"
+
+    "$console/arachne-paint-tools" check-runtime \
+      "$console/libarachne_paint.so" \
+      "$browser_bin" \
+      "$node_bin"
+
+    local tmp_home
+    tmp_home="$(mktemp -d)"
+    HOME="$tmp_home" XDG_DATA_HOME="$tmp_home/data" "$out/bin/arachne" project list --json >/dev/null
+    rm -rf "$tmp_home"
+
+    runHook postInstallCheck
+  '';
+
+  meta = {
+    description = "AI-native, open, and extensible digital content creation (DCC) platform";
+    longDescription = ''
+      Arachne is an AI-native, open, and extensible digital content creation
+      (DCC) platform built around a shared editable project representation for
+      artists and AI agents. Its desktop workbench and native Rust CLI operate
+      on the same project data, parallel Rust compute engine, and WebAssembly
+      kernels, supporting mesh modeling, UV editing, multi-texture-set layered
+      PBR and UDIM painting, 2D drawing, keyframe and rigged animation, native
+      path-traced rendering with OIDN denoising, revision-checked CLI edits
+      with JSON receipts, and extensible plugins.
+    '';
+    homepage = "https://github.com/AvroraCL/arachne";
+    changelog = "https://github.com/AvroraCL/arachne/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.gpl3Only;
+    maintainers = with lib.maintainers; [ yankedi ];
+    platforms = [
+      "x86_64-linux"
+      "aarch64-linux"
+    ];
+    mainProgram = "arachne-desktop";
+  };
+})
