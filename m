From: "L.Kamadadze" <lasha@kamadadze.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 031/100] sable-desktop: init at 26.12.3
Date: Sat, 21 Nov 2026 12:31:51 +0000
Message-ID: <591265.patch.bb18ce6d9523@nixpkgs.nixlore.dev>
In-Reply-To: <591265@nixpkgs.nixlore.dev>
References: <591265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591265/commits/bb18ce6d9523ac1b09766a6730737a59fdf7d1c2
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Bart Oostveen <bart@bartoostveen.nl>
Co-authored-by: lunar-seal <lunar-seal@ff15.eu>
Assisted-by: Claude Code (Claude Opus 5.5)
---
 pkgs/by-name/sa/sable-desktop/package.nix | 127 ++++++++++++++++++++++
 1 file changed, 127 insertions(+)
 create mode 100644 pkgs/by-name/sa/sable-desktop/package.nix

diff --git a/pkgs/by-name/sa/sable-desktop/package.nix b/pkgs/by-name/sa/sable-desktop/package.nix
new file mode 100644
index 000000000000..0b0f22c23124
--- /dev/null
+++ b/pkgs/by-name/sa/sable-desktop/package.nix
@@ -0,0 +1,127 @@
+{
+  lib,
+  stdenv,
+  autoPatchelfHook,
+  aws-lc,
+  cargo,
+  electron_45,
+  libpulseaudio,
+  makeBinaryWrapper,
+  nodejs-slim,
+  openssl,
+  pipewire,
+  pkg-config,
+  pnpm_12,
+  pnpmConfigHook,
+  rustPlatform,
+  rustc,
+  sable-next-unwrapped,
+  sqlcipher,
+}:
+
+let
+  electron = electron_45;
+in
+stdenv.mkDerivation (finalAttrs: {
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  pname = "sable-desktop";
+  inherit (sable-next-unwrapped)
+    version
+    src
+    pnpmDeps
+    cargoDeps
+    ;
+
+  nativeBuildInputs = [
+    autoPatchelfHook
+    makeBinaryWrapper
+    nodejs-slim
+    pkg-config
+    pnpm_12
+    pnpmConfigHook
+    rustPlatform.bindgenHook
+    rustPlatform.cargoSetupHook
+    cargo
+    rustc
+  ];
+
+  buildInputs = [
+    aws-lc
+    libpulseaudio
+    openssl
+    pipewire
+    sqlcipher
+  ];
+
+  env = {
+    ELECTRON_SKIP_BINARY_DOWNLOAD = "1";
+    SABLE_BUILD_FLAVOR = "stable";
+    VERSION = finalAttrs.version;
+  };
+
+  postPatch = ''
+    # store paths in the autostart entry break after an update and garbage collection
+    substituteInPlace electron/src/linux-schemes.ts \
+      --replace-fail "process.execPath, resolve(app.getAppPath())" "'sable'"
+  '';
+
+  buildPhase = ''
+    runHook preBuild
+
+    cp -r --no-preserve=mode ${sable-next-unwrapped} dist
+    cp -r ${electron.dist} electron-dist
+    chmod -R u+w electron-dist
+    pnpm --dir electron package --linux --dir \
+      -c.electronDist="$PWD/electron-dist" \
+      -c.electronVersion=${electron.version} \
+      -c.extraMetadata.autoUpdate=false
+
+    runHook postBuild
+  '';
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/share/sable
+    cp -r electron/release/linux*-unpacked/resources/. $out/share/sable
+    rm $out/share/sable/{app-update.yml,default_app.asar}
+    echo nix > $out/share/sable/package-type
+
+    makeBinaryWrapper ${lib.getExe electron} $out/bin/sable \
+      --add-flags $out/share/sable/app.asar \
+      --set-default ELECTRON_FORCE_IS_PACKAGED 1
+
+    install -Dm644 packaging/flatpak/moe.sable.client.desktop -t $out/share/applications
+    install -Dm644 packaging/flatpak/moe.sable.client.metainfo.xml -t $out/share/metainfo
+    for size in 32 64 128 256; do
+      install -Dm644 packaging/flatpak/icons/''${size}x''${size}.png \
+        $out/share/icons/hicolor/''${size}x''${size}/apps/moe.sable.client.png
+    done
+
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "Matrix desktop client with a Rust core and a Svelte interface";
+    inherit (sable-next-unwrapped.meta) homepage changelog license;
+    maintainers = with lib.maintainers; [
+      bartoostveen
+      fugi
+      lashakamadadze
+      matthiasbeyer
+      toasteruwu
+    ];
+    sourceProvenance = with lib.sourceTypes; [
+      fromSource
+      # venmic ships as a prebuilt node module
+      binaryNativeCode
+    ];
+    mainProgram = "sable";
+    platforms = [
+      "x86_64-linux"
+      "aarch64-linux"
+    ];
+  };
+})
