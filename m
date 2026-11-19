From: "phanirithvij" <phanirithvij2000@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] open-brush: init at 2.34.0
Date: Thu, 19 Nov 2026 09:17:32 +0000
Message-ID: <590295.patch.039249bea733@nixpkgs.nixlore.dev>
In-Reply-To: <590295@nixpkgs.nixlore.dev>
References: <590295@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590295/commits/039249bea7338893db63e40f026dd7c9ea3a845b
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261119091732.x6gNsKMQa-8gljsom9MHoaAfIIOW7qY5Dp0oCL-wm6U@z>

Signed-off-by: phanirithvij <phanirithvij2000@gmail.com>
---
 pkgs/by-name/op/open-brush/package.nix | 128 +++++++++++++++++++++++++
 1 file changed, 128 insertions(+)
 create mode 100644 pkgs/by-name/op/open-brush/package.nix

diff --git a/pkgs/by-name/op/open-brush/package.nix b/pkgs/by-name/op/open-brush/package.nix
new file mode 100644
index 000000000000..63ccd14711bb
--- /dev/null
+++ b/pkgs/by-name/op/open-brush/package.nix
@@ -0,0 +1,128 @@
+{
+  lib,
+  stdenv,
+  fetchzip,
+  autoPatchelfHook,
+  copyDesktopItems,
+  makeDesktopItem,
+  makeWrapper,
+  alsa-lib,
+  dbus,
+  libGL,
+  libpulseaudio,
+  libx11,
+  libxcursor,
+  libxext,
+  libxi,
+  libxinerama,
+  libxkbcommon,
+  libxrandr,
+  libxscrnsaver,
+  libxxf86vm,
+  nix-update-script,
+  udev,
+  vulkan-loader,
+  wayland,
+  zlib,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "open-brush";
+  version = "2.34.0";
+
+  # source build is not worth it for unity based projects
+  src = fetchzip {
+    url = "https://github.com/icosa-foundation/open-brush/releases/download/${finalAttrs.version}/OpenBrush_Linux_${finalAttrs.version}.zip";
+    hash = "sha256-CXKsOOaCZItDn1Q3TGTyvZZuFTCFXN0Bqpci1nN9JnY=";
+  };
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  nativeBuildInputs = [
+    autoPatchelfHook
+    copyDesktopItems
+    makeWrapper
+  ];
+
+  runtimeDependencies = [
+    alsa-lib
+    dbus
+    libGL
+    libpulseaudio
+    libx11
+    libxcursor
+    libxext
+    libxi
+    libxinerama
+    libxkbcommon
+    libxrandr
+    libxscrnsaver
+    libxxf86vm
+    udev
+    vulkan-loader
+    wayland
+  ];
+
+  buildInputs = finalAttrs.runtimeDependencies ++ [
+    stdenv.cc.cc.lib
+    zlib
+  ];
+
+  appendRunpaths = [
+    (lib.makeLibraryPath finalAttrs.runtimeDependencies)
+  ];
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p "$out/opt/open-brush"
+    cp -r * "$out/opt/open-brush/"
+    chmod +x "$out/opt/open-brush/OpenBrush"
+
+    mkdir -p "$out/bin"
+    makeWrapper "$out/opt/open-brush/OpenBrush" "$out/bin/open-brush" \
+      --prefix LD_LIBRARY_PATH : "${lib.makeLibraryPath finalAttrs.runtimeDependencies}"
+
+    mkdir -p "$out/share/icons/hicolor/128x128/apps"
+    ln -s "$out/opt/open-brush/OpenBrush_Data/Resources/UnityPlayer.png" "$out/share/icons/hicolor/128x128/apps/open-brush.png"
+    ln -s "$out/bin/open-brush" "$out/bin/OpenBrush"
+
+    runHook postInstall
+  '';
+
+  desktopItems = [
+    (makeDesktopItem {
+      name = "open-brush";
+      desktopName = "Open Brush";
+      comment = finalAttrs.meta.description;
+      icon = "open-brush";
+      exec = "open-brush";
+      categories = [
+        "Graphics"
+        "3DGraphics"
+      ];
+      actions = {
+        "Monoscopic" = {
+          name = "Desktop (Monoscopic) Mode";
+          exec = "open-brush --EnableMonoscopicMode";
+        };
+      };
+    })
+  ];
+
+  # Has many pre-releases we should only package latest release
+  # https://github.com/icosa-foundation/open-brush/releases/latest
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Open source evolution of Tilt Brush for 3D painting in VR";
+    homepage = "https://openbrush.app";
+    changelog = "https://github.com/icosa-foundation/open-brush/releases/tag/${finalAttrs.version}";
+    license = lib.licenses.asl20;
+    teams = with lib.teams; [ ngi ];
+    mainProgram = "open-brush";
+    platforms = [ "x86_64-linux" ];
+    sourceProvenance = [ lib.sourceTypes.binaryNativeCode ];
+  };
+})
