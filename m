From: "Sachin Sankar" <mail.sachinsankar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] limusic: init at 1.5.0
Date: Tue, 15 Dec 2026 17:12:21 +0000
Message-ID: <602861.patch.a795474225c9@nixpkgs.nixlore.dev>
In-Reply-To: <602861@nixpkgs.nixlore.dev>
References: <602861@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602861/commits/a795474225c9c8945abbb9420b942c691a8fc7c9
X-GitHub-Login: sachin-sankar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/limusic/package.nix | 129 ++++++++++++++++++++++++++++
 1 file changed, 129 insertions(+)
 create mode 100644 pkgs/by-name/li/limusic/package.nix

diff --git a/pkgs/by-name/li/limusic/package.nix b/pkgs/by-name/li/limusic/package.nix
new file mode 100644
index 000000000000..63dd7125b4b9
--- /dev/null
+++ b/pkgs/by-name/li/limusic/package.nix
@@ -0,0 +1,129 @@
+{
+  lib,
+  stdenv,
+  rustPlatform,
+  fetchFromGitHub,
+  fetchurl,
+  fetchPnpmDeps,
+  pnpmConfigHook,
+  pnpm,
+  nodejs,
+  cargo-tauri,
+  pkg-config,
+  wrapGAppsHook4,
+  glib-networking,
+  librsvg,
+  mpv-unwrapped,
+  openssl,
+  sqlite,
+  webkitgtk_4_1,
+  nix-update-script,
+  libayatana-appindicator,
+}:
+
+let
+  # lindera-ipadic's build script downloads this at build time, which the
+  # sandbox forbids, so it is fetched here and copied in by postPatch.
+  ipadic = fetchurl {
+    name = "mecab-ipadic-2.7.0-20070801.tar.gz";
+    url = "https://github.com/lindera-morphology/mecab-ipadic/archive/refs/tags/2.7.0-20070801.tar.gz";
+    hash = "sha256-CZ5G6A1V58DWkGeDr/cTdI4a6Q9Gxe+W7BU7vwm/VVA=";
+  };
+
+  # deno_core's v8 crate downloads a prebuilt static library at build time.
+  librusty_v8 = fetchurl {
+    name = "librusty_v8-130.0.7";
+    url = "https://github.com/denoland/rusty_v8/releases/download/v130.0.7/librusty_v8_release_${stdenv.hostPlatform.rust.rustcTarget}.a.gz";
+    hash =
+      {
+        x86_64-linux = "sha256-pkdsuU6bAkcIHEZUJOt5PXdzK424CEgTLXjLtQ80t10=";
+        aarch64-linux = "sha256-vu/ns1q+53FZ98tVCWZmsHYwwRBH1fOnTdBlhjcpkVo=";
+      }
+      .${stdenv.hostPlatform.system};
+  };
+in
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "limusic";
+  version = "1.5.0";
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "SimoHypers";
+    repo = "limusic";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-JXLVDMdPg0joisjhmv9CRclWCvV7K0AMq1Soc/PQxZQ=";
+  };
+
+  cargoHash = "sha256-cERfMh18Cfvd1XomtkdPXlpcyDGik2PB8z7LI97LlEc=";
+
+  pnpmRoot = "ui";
+  pnpmDeps = fetchPnpmDeps {
+    inherit (finalAttrs) pname version src;
+    sourceRoot = "${finalAttrs.src.name}/ui";
+    pnpm = pnpm;
+    fetcherVersion = 5;
+    hash = "sha256-v8olAxZFEjMxUL33KfbFLjjO/uxcxHdLCIALDqRyjXs=";
+  };
+
+  buildAndTestSubdir = "src-tauri";
+
+  postPatch = ''
+    substituteInPlace "$cargoDepsCopy/source-registry-0/lindera-ipadic-0.30.0/build.rs" \
+    --replace-fail \
+      'if !source_path_for_build.exists() {' \
+      'if !source_path_for_build.exists() { std::fs::copy("${ipadic}", &source_path_for_build)?; } if !source_path_for_build.exists() {'
+  '';
+
+  nativeBuildInputs = [
+    cargo-tauri.hook
+    nodejs
+    pkg-config
+    pnpm
+    pnpmConfigHook
+    wrapGAppsHook4
+  ];
+
+  buildInputs = [
+    glib-networking
+    librsvg
+    mpv-unwrapped
+    openssl
+    sqlite
+    webkitgtk_4_1
+    libayatana-appindicator
+  ];
+
+  env = {
+    OPENSSL_NO_VENDOR = 1;
+    RUSTY_V8_ARCHIVE = librusty_v8;
+  };
+
+  preBuild = ''
+    pnpm --dir "$NIX_BUILD_TOP/source/ui" build
+  '';
+
+  tauriBuildFlags = [
+    "--config"
+    ''{"bundle":{"createUpdaterArtifacts":false},"build":{"beforeBuildCommand":"true"}}''
+  ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Native desktop YouTube Music client";
+    homepage = "https://github.com/SimoHypers/limusic";
+    changelog = "https://github.com/SimoHypers/limusic/releases/v${finalAttrs.version}";
+    license = lib.licenses.gpl3Plus;
+    sourceProvenance = with lib.sourceTypes; [
+      fromSource
+      # librusty_v8
+      binaryNativeCode
+    ];
+    maintainers = with lib.maintainers; [ sachin-sankar ];
+    mainProgram = "limusic-app";
+    platforms = [
+      "x86_64-linux"
+      "aarch64-linux"
+    ];
+  };
+})
