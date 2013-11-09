From: "David Virgilio" <drvirgilio@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] add herbstluftwm enable option
Date: Sat, 09 Nov 2013 01:49:19 +0000
Message-ID: <1193.patch.253368562bdc@nixpkgs.nixlore.dev>
In-Reply-To: <1193@nixpkgs.nixlore.dev>
References: <1193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1193/commits/253368562bdc15f6f4cebf894d4ea4f9c0c8483a
X-GitHub-Login: drvirgilio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../services/x11/window-managers/default.nix  |  1 +
 .../x11/window-managers/herbstluftwm.nix      | 28 +++++++++++++++++++
 2 files changed, 29 insertions(+)
 create mode 100644 nixos/modules/services/x11/window-managers/herbstluftwm.nix

diff --git a/nixos/modules/services/x11/window-managers/default.nix b/nixos/modules/services/x11/window-managers/default.nix
index 93e3b6ddf4c4..4d52e398b477 100644
--- a/nixos/modules/services/x11/window-managers/default.nix
+++ b/nixos/modules/services/x11/window-managers/default.nix
@@ -17,6 +17,7 @@ in
       ./xmonad.nix
       ./i3.nix
       ./xbmc.nix
+      ./herbstluftwm.nix
     ];
 
   options = {
diff --git a/nixos/modules/services/x11/window-managers/herbstluftwm.nix b/nixos/modules/services/x11/window-managers/herbstluftwm.nix
new file mode 100644
index 000000000000..b1eac9c47210
--- /dev/null
+++ b/nixos/modules/services/x11/window-managers/herbstluftwm.nix
@@ -0,0 +1,28 @@
+{ config, pkgs, ... }:
+
+with pkgs.lib;
+
+let
+  cfg = config.services.xserver.windowManager.herbstluftwm;
+in
+
+{
+  options = {
+    services.xserver.windowManager.herbstluftwm.enable = mkOption {
+      default = false;
+      example = true;
+      description = "Enable the herbstluftwm window manager";
+    };
+  };
+
+  config = mkIf cfg.enable {
+    services.xserver.windowManager.session = singleton {
+      name = "herbstluftwm";
+      start = "
+        ${pkgs.herbstluftwm}/bin/herbstluftwm
+      ";
+    };
+    environment.systemPackages = [pkgs.herbstluftwm];
+  };
+}
+
