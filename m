From: =?utf-8?q?J=C3=B6rg_Thalheim?= <joerg@thalheim.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] add high-dpi module
Date: Wed, 13 May 2020 09:41:27 +0000
Message-ID: <87730.patch.6b793af3d8ef@nixpkgs.nixlore.dev>
In-Reply-To: <87730@nixpkgs.nixlore.dev>
References: <87730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87730/commits/6b793af3d8efbf4c4fb0bf847a4e841bc9a2af48
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/hardware/video/high-dpi.nix | 24 +++++++++++++++++++++++
 nixos/modules/module-list.nix             |  1 +
 2 files changed, 25 insertions(+)
 create mode 100644 nixos/modules/hardware/video/high-dpi.nix

diff --git a/nixos/modules/hardware/video/high-dpi.nix b/nixos/modules/hardware/video/high-dpi.nix
new file mode 100644
index 000000000000..72ad18885b8a
--- /dev/null
+++ b/nixos/modules/hardware/video/high-dpi.nix
@@ -0,0 +1,24 @@
+{ lib, pkgs, config, ...}:
+with lib;
+
+{
+  options = {
+    hardware.video.high-dpi.enable = mkEnableOption "Font/DPI configuration optimized for High-DPI displays";
+  };
+  config = mkIf config.hardware.video.high-dpi.enable {
+    console.font = mkDefault
+      "${pkgs.terminus_font}/share/consolefonts/ter-u28n.psf.gz";
+
+    # Needed when typing in passwords for full disk encryption
+    console.earlySetup = mkDefault true;
+    boot.loader.systemd-boot.consoleMode = mkDefault "max";
+
+    services.xserver.dpi = mkDefault 196;
+    fonts.fontconfig.dpi = mkDefault 196;
+    environment.variables = mkDefault {
+      GDK_SCALE = "2";
+      GDK_DPI_SCALE = "0.5";
+      _JAVA_OPTIONS = "-Dsun.java2d.uiScale=2";
+    };
+  };
+}
diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 5adbc26522cf..6e3fa851b282 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -72,6 +72,7 @@
   ./hardware/video/capture/mwprocapture.nix
   ./hardware/video/bumblebee.nix
   ./hardware/video/displaylink.nix
+  ./hardware/video/high-dpi.nix
   ./hardware/video/nvidia.nix
   ./hardware/video/uvcvideo/default.nix
   ./hardware/video/webcam/facetimehd.nix
