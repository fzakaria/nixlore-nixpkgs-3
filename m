From: "Andrew Zah" <zah@andrewzah.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] psysonic: init at 1.57.0
Date: Sat, 19 Dec 2026 00:46:57 +0000
Message-ID: <604463.patch.f992dc91ba78@nixpkgs.nixlore.dev>
In-Reply-To: <604463@nixpkgs.nixlore.dev>
References: <604463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604463/commits/f992dc91ba78f4cf985bdfa9c98e32af737fb01f
X-GitHub-Login: andrewzah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ps/psysonic/package.nix | 126 +++++++++++++++++++++++++++
 1 file changed, 126 insertions(+)
 create mode 100644 pkgs/by-name/ps/psysonic/package.nix

diff --git a/pkgs/by-name/ps/psysonic/package.nix b/pkgs/by-name/ps/psysonic/package.nix
new file mode 100644
index 000000000000..cc491e4a927b
--- /dev/null
+++ b/pkgs/by-name/ps/psysonic/package.nix
@@ -0,0 +1,126 @@
+{
+  lib,
+  fetchFromGitHub,
+  fetchNpmDeps,
+  rustPlatform,
+  npmHooks,
+  nix-update-script,
+  alsa-lib,
+  aws-lc,
+  cacert,
+  cargo-tauri,
+  cmake,
+  desktop-file-utils,
+  dbus,
+  glib-networking,
+  gst_all_1,
+  gtk3,
+  libayatana-appindicator,
+  librsvg,
+  nodejs,
+  pkg-config,
+  sqlite,
+  webkitgtk_4_1,
+  wrapGAppsHook3,
+  zstd,
+}:
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "psysonic";
+  version = "1.57.0";
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "Psysonic";
+    repo = "psysonic";
+    tag = "app-v${finalAttrs.version}";
+    hash = "sha256-gRgRxfLx3ENHLTqK6w+qPaWigm1IGasSWgb05ZMeFNM=";
+  };
+
+  cargoHash = "sha256-YuwQpb2cOQ4IB9tIdJcPDpki15oRLS3k99JxPTzxrHY=";
+  cargoRoot = "src-tauri";
+  buildAndTestSubdir = finalAttrs.cargoRoot;
+
+  npmDeps = fetchNpmDeps {
+    name = "${finalAttrs.pname}-${finalAttrs.version}-npm-deps";
+    inherit (finalAttrs) src;
+    hash = "sha256-pt3tCBXaNeQSYXWI+Bmqk/VfyDdXbwbSmKBZoV4gBCk=";
+  };
+
+  postPatch = ''
+    # libappindicator-sys loads AppIndicator with dlopen, so the dependency
+    # cannot be discovered and patched automatically.
+    substituteInPlace $cargoDepsCopy/*/libappindicator-sys-*/src/lib.rs \
+      --replace-fail \
+        "libayatana-appindicator3.so.1" \
+        "${libayatana-appindicator}/lib/libayatana-appindicator3.so.1"
+  '';
+
+  nativeCheckInputs = [ cacert ];
+  nativeBuildInputs = [
+    cargo-tauri.hook
+    cmake
+    desktop-file-utils
+    nodejs
+    npmHooks.npmConfigHook
+    pkg-config
+    wrapGAppsHook3
+  ];
+
+  dontUseCmakeConfigure = true;
+
+  buildInputs = [
+    alsa-lib
+    aws-lc
+    dbus
+    glib-networking
+    gst_all_1.gstreamer
+    gst_all_1.gst-plugins-base
+    gst_all_1.gst-plugins-good
+    gst_all_1.gst-plugins-bad
+    gtk3
+    libayatana-appindicator
+    librsvg
+    sqlite
+    webkitgtk_4_1
+    zstd
+  ];
+
+  env = {
+    VITE_LASTFM_API_KEY = "";
+    VITE_LASTFM_API_SECRET = "";
+  };
+
+  doInstallCheck = true;
+  installCheckPhase = ''
+    runHook preInstallCheck
+
+    grep -qaF \
+      '${libayatana-appindicator}/lib/libayatana-appindicator3.so.1' \
+      $out/bin/.psysonic-wrapped
+
+    runHook postInstallCheck
+  '';
+
+  postInstall = ''
+    desktop-file-validate "$out/share/applications/Psysonic.desktop"
+  '';
+
+  passthru.updateScript = nix-update-script {
+    extraArgs = [
+      "--version-regex"
+      "app-v(.*)"
+    ];
+  };
+
+  meta = {
+    description = "Desktop music player for Subsonic-compatible servers";
+    homepage = "https://github.com/Psysonic/psysonic";
+    changelog = "https://github.com/Psysonic/psysonic/blob/app-v${finalAttrs.version}/CHANGELOG.md";
+    license = lib.licenses.gpl3Only;
+    mainProgram = "psysonic";
+    platforms = lib.platforms.linux;
+    maintainers = with lib.maintainers; [ andrewzah ];
+  };
+})
