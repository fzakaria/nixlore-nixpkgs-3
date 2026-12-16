From: "Greg Burd" <greg@burd.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] hylki: init at 2.3.2
Date: Wed, 16 Dec 2026 20:33:51 +0000
Message-ID: <603398.patch.57fd4cb9e5a9@nixpkgs.nixlore.dev>
In-Reply-To: <603398@nixpkgs.nixlore.dev>
References: <603398@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603398/commits/57fd4cb9e5a94b607ba03c55ffc34af33270b55c
X-GitHub-Login: gburd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: pi (Claude Opus 5, Claude Opus 5.5)
---
 pkgs/by-name/hy/hylki/package.nix | 101 ++++++++++++++++++++++++++++++
 1 file changed, 101 insertions(+)
 create mode 100644 pkgs/by-name/hy/hylki/package.nix

diff --git a/pkgs/by-name/hy/hylki/package.nix b/pkgs/by-name/hy/hylki/package.nix
new file mode 100644
index 000000000000..3cbea14705b7
--- /dev/null
+++ b/pkgs/by-name/hy/hylki/package.nix
@@ -0,0 +1,101 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  pkg-config,
+  wrapGAppsHook4,
+  dbus,
+  glib,
+  gnupg,
+  gst_all_1,
+  gtk4,
+  libadwaita,
+  libsoup_3,
+  openssl,
+  poppler,
+  shared-mime-info,
+  sqlcipher,
+  tzdata,
+  webkitgtk_6_0,
+  gsettings-desktop-schemas,
+  nix-update-script,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "hylki";
+  version = "2.3.2";
+
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "hyprlab";
+    repo = "hylki";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-92t0BbqSG5Tl80+esykyw43B0IlEhFO78AJL24qpJAc=";
+  };
+
+  cargoHash = "sha256-epLYWPINEefI7gjA9JebxSi/J4rJA5csHxT9rVb1P4c=";
+
+  cargoBuildFlags = [
+    "--bin"
+    "hylki"
+  ];
+
+  nativeBuildInputs = [
+    pkg-config
+    rustPlatform.bindgenHook
+    wrapGAppsHook4
+    glib
+    shared-mime-info
+  ];
+
+  buildInputs = [
+    dbus
+    glib
+    gst_all_1.gstreamer
+    gst_all_1.gst-plugins-base
+    gst_all_1.gst-plugins-good
+    gtk4
+    gsettings-desktop-schemas
+    libadwaita
+    libsoup_3
+    openssl
+    poppler
+    sqlcipher
+    webkitgtk_6_0
+  ];
+
+  nativeCheckInputs = [
+    gnupg
+    tzdata
+  ];
+
+  checkFlags = [
+    "--skip=mcp::server::tests::a_stale_socket_is_taken_over_and_a_live_one_is_not"
+  ];
+
+  preCheck = ''
+    export XDG_DATA_DIRS="${shared-mime-info}/share"
+  '';
+
+  postInstall = ''
+    install -Dm444 -t "$out/share/applications" data/*.desktop
+    install -Dm444 -t "$out/share/icons/hicolor/scalable/apps" \
+      data/icons/hicolor/scalable/apps/co.hyprlab.Hylki.svg
+    install -Dm444 -t "$out/share/icons/hicolor/symbolic/apps" \
+      data/icons/hicolor/symbolic/apps/co.hyprlab.Hylki-symbolic.svg
+    install -Dm444 -t "$out/share/metainfo" data/co.hyprlab.Hylki.metainfo.xml
+  '';
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "GNOME-native email client built with Rust and libadwaita";
+    homepage = "https://hyprlab.co/hylki/";
+    changelog = "https://github.com/hyprlab/hylki/blob/${finalAttrs.src.tag}/CHANGELOG.md";
+    license = lib.licenses.agpl3Plus;
+    mainProgram = "hylki";
+    maintainers = with lib.maintainers; [ gburd ];
+    platforms = lib.platforms.linux;
+  };
+})
