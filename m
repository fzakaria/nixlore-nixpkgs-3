From: "Izuna Seikatsu" <izuna.seikatsu@ccbluex.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/7] liquidlauncher-unwrapped: init at 0.7.0
Date: Thu, 01 Oct 2026 16:19:09 +0000
Message-ID: <569083.patch.d37fe8ca8031@nixpkgs.nixlore.dev>
In-Reply-To: <569083@nixpkgs.nixlore.dev>
References: <569083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569083/commits/d37fe8ca8031a0a4e2fe8d011edfa68e00d666f1
X-GitHub-Login: 1zun4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261001161909.77LYVJ1KYEEAAc_MHfCJwbtb2MgmI8MUYpd6Lk2ZLuE@z>

Assisted-by: Claude Code (claude-opus-5-5)
---
 .../li/liquidlauncher-unwrapped/package.nix   | 114 ++++++++++++++++++
 1 file changed, 114 insertions(+)
 create mode 100644 pkgs/by-name/li/liquidlauncher-unwrapped/package.nix

diff --git a/pkgs/by-name/li/liquidlauncher-unwrapped/package.nix b/pkgs/by-name/li/liquidlauncher-unwrapped/package.nix
new file mode 100644
index 000000000000..209667d16d42
--- /dev/null
+++ b/pkgs/by-name/li/liquidlauncher-unwrapped/package.nix
@@ -0,0 +1,114 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  rustPlatform,
+  cargo-tauri,
+  bun,
+  nodejs,
+  pkg-config,
+  wrapGAppsHook3,
+  writableTmpDirAsHomeHook,
+  glib-networking,
+  openssl,
+  webkitgtk_4_1,
+  nix-update-script,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "liquidlauncher-unwrapped";
+  version = "0.7.0";
+
+  src = fetchFromGitHub {
+    owner = "CCBlueX";
+    repo = "LiquidLauncher";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-XNTXZuUYoDnfN0NrAjRyCPstA5/vZYWNc9jlfuaVl/Y=";
+  };
+
+  node_modules = stdenv.mkDerivation {
+    pname = "${finalAttrs.pname}-node_modules";
+    inherit (finalAttrs) src version;
+
+    nativeBuildInputs = [
+      bun
+      writableTmpDirAsHomeHook
+    ];
+
+    dontConfigure = true;
+    dontFixup = true;
+
+    buildPhase = ''
+      runHook preBuild
+
+      bun install \
+        --cpu="*" \
+        --frozen-lockfile \
+        --ignore-scripts \
+        --no-progress \
+        --os="*"
+
+      runHook postBuild
+    '';
+
+    installPhase = ''
+      runHook preInstall
+
+      mkdir -p $out
+      cp -r node_modules $out/node_modules
+
+      runHook postInstall
+    '';
+
+    outputHash = "sha256-jjB2Sc5i6JLO2rtyoefrz3rd/zukO+2xlCi3p6cDFVc=";
+    outputHashAlgo = "sha256";
+    outputHashMode = "recursive";
+  };
+
+  cargoRoot = "src-tauri";
+  buildAndTestSubdir = finalAttrs.cargoRoot;
+  cargoHash = "sha256-cw7KMBtwF6/s9oTVG9LajbWjJrYHQ3j2akdUOm6pix0=";
+
+  postPatch = ''
+    cp -r ${finalAttrs.node_modules}/node_modules .
+    chmod -R +w node_modules
+    patchShebangs --build node_modules
+  '';
+
+  # Updater artifacts need upstream's signing key
+  tauriBuildFlags = [
+    "--config"
+    ''{"bundle":{"createUpdaterArtifacts":false}}''
+  ];
+
+  nativeBuildInputs = [
+    bun
+    cargo-tauri.hook
+    nodejs
+    pkg-config
+    wrapGAppsHook3
+  ];
+
+  buildInputs = [
+    glib-networking
+    openssl
+    webkitgtk_4_1
+  ];
+
+  passthru.updateScript = nix-update-script {
+    extraArgs = [
+      "--subpackage"
+      "node_modules"
+    ];
+  };
+
+  meta = {
+    description = "Custom Minecraft launcher for LiquidBounce";
+    homepage = "https://liquidbounce.net";
+    changelog = "https://github.com/CCBlueX/LiquidLauncher/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.gpl3Plus;
+    maintainers = with lib.maintainers; [ _1zun4 ];
+    mainProgram = "liquidlauncher";
+    platforms = [ "x86_64-linux" ];
+  };
+})
