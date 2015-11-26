From: "Robert Glossop" <robgssp@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xserver service: add xinitrc window manager
Date: Thu, 26 Nov 2015 03:21:16 +0000
Message-ID: <11273.patch.d0d9d81172f5@nixpkgs.nixlore.dev>
In-Reply-To: <11273@nixpkgs.nixlore.dev>
References: <11273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11273/commits/d0d9d81172f5a985e4b8a9777590514e0c1e28b1
X-GitHub-Login: robgssp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../services/x11/window-managers/default.nix  |  1 +
 .../services/x11/window-managers/xinitrc.nix  | 30 +++++++++++++++++++
 2 files changed, 31 insertions(+)
 create mode 100644 nixos/modules/services/x11/window-managers/xinitrc.nix

diff --git a/nixos/modules/services/x11/window-managers/default.nix b/nixos/modules/services/x11/window-managers/default.nix
index 31f42f5ffb9f..98713d12e7e0 100644
--- a/nixos/modules/services/x11/window-managers/default.nix
+++ b/nixos/modules/services/x11/window-managers/default.nix
@@ -26,6 +26,7 @@ in
     ./windowmaker.nix
     ./wmii.nix
     ./xmonad.nix
+    ./xinitrc.nix
     ./qtile.nix
     ./none.nix ];
 
diff --git a/nixos/modules/services/x11/window-managers/xinitrc.nix b/nixos/modules/services/x11/window-managers/xinitrc.nix
new file mode 100644
index 000000000000..b300a3142536
--- /dev/null
+++ b/nixos/modules/services/x11/window-managers/xinitrc.nix
@@ -0,0 +1,30 @@
+{ config, lib, pkgs, ... }:
+
+with lib;
+
+let
+  cfg = config.services.xserver.windowManager.xinitrc;
+in
+
+{
+  options = {
+    services.xserver.windowManager.xinitrc = {
+      enable = mkOption {
+        type = types.bool;
+        default = false;
+        example = true;
+        description = "Run the users's .xinitrc";
+      };
+    };
+  };
+
+  config = mkIf cfg.enable {
+    services.xserver.windowManager.session = singleton {
+      name = "xinitrc";
+      start = ''
+        $HOME/.xinitrc &
+        waitPID=$!
+      '';
+    };
+  };
+}
