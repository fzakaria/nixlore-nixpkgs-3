From: "hoptodesk" <contact@hoptodesk.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] hoptodesk: init at 1.46.99
Date: Sat, 28 Feb 2026 09:38:06 +0000
Message-ID: <495142.patch.57684a80e61c@nixpkgs.nixlore.dev>
In-Reply-To: <495142@nixpkgs.nixlore.dev>
References: <495142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495142/commits/57684a80e61c72a9550c38baee803cec6b8f6094
X-GitHub-Login: hoptodesk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/by-name/ho/hoptodesk/package.nix | 140 ++++++++++++++++++++++++++
 1 file changed, 140 insertions(+)
 create mode 100644 pkgs/by-name/ho/hoptodesk/package.nix

diff --git a/pkgs/by-name/ho/hoptodesk/package.nix b/pkgs/by-name/ho/hoptodesk/package.nix
new file mode 100644
index 000000000000..083940effbda
--- /dev/null
+++ b/pkgs/by-name/ho/hoptodesk/package.nix
@@ -0,0 +1,140 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+  autoPatchelfHook,
+  dpkg,
+  copyDesktopItems,
+  makeDesktopItem,
+  wrapGAppsHook3,
+  alsa-lib,
+  curl,
+  gst_all_1,
+  gtk3,
+  linux-pam,
+  libayatana-appindicator,
+  libglvnd,
+  libpulseaudio,
+  libva,
+  libvdpau,
+  libxcb,
+  libxfixes,
+  libxkbcommon,
+  libxrandr,
+  libxscrnsaver,
+  pipewire,
+  systemd,
+  xdotool,
+  wayland,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "hoptodesk";
+  version = "1.46.99";
+  __structuredAttrs = true;
+  strictDeps = true;
+  src = fetchurl {
+    url = "https://dl.hoptodesk.com/releases/${finalAttrs.version}/hoptodesk.deb";
+    hash = "sha256-m+bbbXkbN0RiV52E+SVCEOg4dlBTGZvI1FZ1xmuARbw=";
+  };
+
+  nativeBuildInputs = [
+    autoPatchelfHook
+    copyDesktopItems
+    dpkg
+    wrapGAppsHook3
+  ];
+
+  buildInputs = [
+    alsa-lib
+    curl
+    gst_all_1.gst-plugins-base
+    gst_all_1.gstreamer
+    gtk3
+    linux-pam
+    libpulseaudio
+    libva
+    libvdpau
+    libxcb
+    libxfixes
+    (lib.getLib stdenv.cc.cc)
+    systemd
+    pipewire
+    xdotool
+    libxrandr
+  ];
+
+  runtimeDependencies = [
+    libayatana-appindicator
+    libglvnd
+    libxkbcommon
+    libxscrnsaver
+    wayland
+    xdotool
+  ];
+
+  dontConfigure = true;
+  dontBuild = true;
+  dontWrapGApps = true;
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/bin $out/lib $out/share
+
+    # Install binary
+    install -Dm755 usr/bin/hoptodesk $out/lib/hoptodesk/hoptodesk
+
+    # Install icons
+    install -Dm644 usr/share/icons/hicolor/128x128/128x128.png \
+      $out/share/icons/hicolor/128x128/apps/hoptodesk.png
+    install -Dm644 usr/share/icons/hicolor/32x32/32x32.png \
+      $out/share/icons/hicolor/32x32/apps/hoptodesk.png
+
+    # Install systemd service
+    install -Dm644 usr/share/hoptodesk/files/systemd/hoptodesk.service \
+      $out/lib/systemd/system/hoptodesk.service
+    substituteInPlace $out/lib/systemd/system/hoptodesk.service \
+      --replace-quiet "/usr/bin/hoptodesk" "$out/bin/hoptodesk"
+
+    runHook postInstall
+  '';
+
+  postFixup = ''
+    makeWrapper $out/lib/hoptodesk/hoptodesk $out/bin/hoptodesk \
+      "''${gappsWrapperArgs[@]}"
+  '';
+
+  desktopItems = [
+    (makeDesktopItem {
+      name = "hoptodesk";
+      desktopName = "HopToDesk";
+      genericName = "Remote Desktop Software";
+      comment = "Remote Desktop Software";
+      exec = "hoptodesk %u";
+      icon = "hoptodesk";
+      terminal = false;
+      type = "Application";
+      startupNotify = true;
+      categories = [
+        "Network"
+        "RemoteAccess"
+        "GTK"
+      ];
+      keywords = [ "internet" ];
+      mimeTypes = [ "x-scheme-handler/hoptodesk" ];
+    })
+  ];
+
+  meta = {
+    description = "Free, end-to-end encrypted remote desktop for all platforms";
+    homepage = "https://www.hoptodesk.com";
+    license = lib.licenses.agpl3Only;
+    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
+    maintainers = with lib.maintainers; [
+      hoptodesk
+    ];
+    platforms = [ "x86_64-linux" ];
+    mainProgram = "hoptodesk";
+  };
+})
