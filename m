From: "Keenan Weaver" <keenanweaver@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] exodium: init at 0.17.2
Date: Thu, 31 Dec 2026 20:44:52 +0000
Message-ID: <609948.patch.3d2f7771ad76@nixpkgs.nixlore.dev>
In-Reply-To: <609948@nixpkgs.nixlore.dev>
References: <609948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609948/commits/3d2f7771ad76351e5d2abecf7a8f45bae886b5cb
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ex/exodium/package.nix | 121 ++++++++++++++++++++++++++++
 1 file changed, 121 insertions(+)
 create mode 100644 pkgs/by-name/ex/exodium/package.nix

diff --git a/pkgs/by-name/ex/exodium/package.nix b/pkgs/by-name/ex/exodium/package.nix
new file mode 100644
index 000000000000..e9c6984b2cb1
--- /dev/null
+++ b/pkgs/by-name/ex/exodium/package.nix
@@ -0,0 +1,121 @@
+{
+  lib,
+  fetchFromGitHub,
+  _86box,
+  alsa-lib,
+  bzip2,
+  cargo-tauri,
+  dosbox-staging,
+  dosbox-x,
+  fetchPnpmDeps,
+  glib-networking,
+  gst_all_1,
+  jq,
+  moreutils,
+  nix-update-script,
+  nodejs,
+  openssl,
+  pkg-config,
+  pnpmConfigHook,
+  pnpm_11,
+  rustPlatform,
+  sqlite,
+  webkitgtk_4_1,
+  which,
+  wrapGAppsHook3,
+  xdg-utils,
+  xz,
+  zstd,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "exodium";
+  version = "0.17.2";
+
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "tvollstaedt";
+    repo = "exodium";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-egIk1J3sAjDNbS37Uye7AU3CkPmHj1TjCMsJ593BB/E=";
+  };
+
+  postPatch = ''
+    jq '
+      .bundle.createUpdaterArtifacts = false |
+      .plugins.updater.endpoints = [ ] |
+      del(.bundle.externalBin) |
+      .bundle.resources |= with_entries(select(.key | startswith("resources/dosbox-") | not))
+    ' src-tauri/tauri.conf.json | sponge src-tauri/tauri.conf.json
+  '';
+
+  nativeBuildInputs = [
+    cargo-tauri.hook
+    jq
+    moreutils
+    nodejs
+    pkg-config
+    pnpmConfigHook
+    pnpm_11
+    wrapGAppsHook3
+  ];
+
+  buildInputs = [
+    alsa-lib
+    bzip2
+    glib-networking
+    gst_all_1.gst-libav
+    gst_all_1.gst-plugins-base
+    gst_all_1.gst-plugins-good
+    openssl
+    sqlite
+    webkitgtk_4_1
+    xz
+    zstd
+  ];
+
+  cargoHash = "sha256-8vqFdapxWOqUU97xG8w9Tq1xectNS1Ni/dHU4wecf0I=";
+
+  postCheck = ''
+    pnpm run typecheck
+    pnpm run test
+  '';
+
+  preFixup = ''
+    gappsWrapperArgs+=(
+      --suffix PATH : ${
+        lib.makeBinPath [
+          _86box
+          dosbox-staging
+          dosbox-x
+          gst_all_1.gstreamer
+          which
+          xdg-utils
+        ]
+      }
+    )
+  '';
+
+  buildAndTestSubdir = finalAttrs.cargoRoot;
+  cargoRoot = "src-tauri";
+
+  pnpmDeps = fetchPnpmDeps {
+    inherit (finalAttrs) pname version src;
+    fetcherVersion = 5;
+    hash = "sha256-Xjk7OYHJnYCqpkbzPDyGDeGLNwAWaqojb0wa9nSWHvs=";
+    pnpm = pnpm_11;
+  };
+
+  passthru.updateScript = nix-update-script { extraArgs = [ "--version-regex=v(.*)" ]; };
+
+  meta = {
+    description = "Launcher for the eXoDOS retro game collections";
+    homepage = "https://github.com/tvollstaedt/exodium";
+    changelog = "https://github.com/tvollstaedt/exodium/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ keenanweaver ];
+    platforms = lib.platforms.linux;
+    mainProgram = "exodium";
+  };
+})
