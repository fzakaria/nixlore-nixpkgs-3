From: "FireBall82" <romennegrik82@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] ytm-rs: init at 0-unstable-2026-12-07
Date: Mon, 07 Dec 2026 17:05:10 +0000
Message-ID: <598827.patch.2530a0d10183@nixpkgs.nixlore.dev>
In-Reply-To: <598827@nixpkgs.nixlore.dev>
References: <598827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598827/commits/2530a0d1018387c8155b60d18b6336c0736074b7
X-GitHub-Login: FireBall82
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/yt/ytm-rs/package.nix | 109 +++++++++++++++++++++++++++++
 1 file changed, 109 insertions(+)
 create mode 100644 pkgs/by-name/yt/ytm-rs/package.nix

diff --git a/pkgs/by-name/yt/ytm-rs/package.nix b/pkgs/by-name/yt/ytm-rs/package.nix
new file mode 100644
index 000000000000..5c0ad7269dd0
--- /dev/null
+++ b/pkgs/by-name/yt/ytm-rs/package.nix
@@ -0,0 +1,109 @@
+{
+  lib,
+  stdenv,
+  rustPlatform,
+  fetchFromGitHub,
+  pkg-config,
+  wrapGAppsHook3,
+  nasm,
+  alsa-lib,
+  dbus,
+  fontconfig,
+  glib-networking,
+  gsettings-desktop-schemas,
+  gst_all_1,
+  gtk3,
+  libayatana-appindicator,
+  libGL,
+  libx11,
+  libxkbcommon,
+  libxcursor,
+  libxi,
+  libxrandr,
+  openssl,
+  pulseaudio,
+  vulkan-loader,
+  wayland,
+  webkitgtk_4_1,
+}:
+
+rustPlatform.buildRustPackage {
+  pname = "ytm-rs";
+  version = "0-unstable-2026-12-07";
+
+  src = fetchFromGitHub {
+    owner = "grapedjuice";
+    repo = "ytm-rs";
+    rev = "f47e4a1d5ee70cdfa5e91bb404c1620e144046ff";
+    hash = "sha256-xjryWr6I3Gxy7ysEt5n7zUMVSsnVoOHP8L9WMhLnyBo=";
+  };
+
+  cargoHash = "sha256-gMI5DzBuePhrn2qId4BjTP6ZszMNn4XvFGHnTfrWm2I=";
+
+  __structuredAttrs = true;
+
+  nativeBuildInputs = [
+    pkg-config
+    wrapGAppsHook3
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isx86_64 [
+    nasm
+  ];
+
+  buildInputs = [
+    alsa-lib
+    dbus
+    fontconfig
+    glib-networking
+    gsettings-desktop-schemas
+    gst_all_1.gst-plugins-base
+    gst_all_1.gst-plugins-good
+    gtk3
+    libayatana-appindicator
+    libGL
+    libx11
+    libxkbcommon
+    libxcursor
+    libxi
+    libxrandr
+    openssl
+    vulkan-loader
+    wayland
+    webkitgtk_4_1
+  ];
+
+  preFixup = ''
+    gappsWrapperArgs+=(
+      --prefix LD_LIBRARY_PATH : "${
+        lib.makeLibraryPath [
+          libayatana-appindicator
+          libGL
+          libx11
+          libxkbcommon
+          libxcursor
+          libxi
+          libxrandr
+          vulkan-loader
+          wayland
+        ]
+      }"
+      --suffix PATH : "${lib.makeBinPath [ pulseaudio ]}"
+    )
+  '';
+
+  env.OPENSSL_NO_VENDOR = "1";
+
+  postInstall = ''
+    install -Dm644 linux/ytm-rs.desktop $out/share/applications/ytm-rs.desktop
+    install -Dm644 assets/icon/icon.png $out/share/icons/hicolor/256x256/apps/ytm-rs.png
+  '';
+
+  meta = {
+    description = "Native YouTube Music client";
+    homepage = "https://github.com/grapedjuice/ytm-rs";
+    license = lib.licenses.gpl3Only;
+    maintainers = with lib.maintainers; [ FireBall82 ];
+    mainProgram = "ytm-rs";
+    platforms = lib.platforms.linux;
+  };
+}
