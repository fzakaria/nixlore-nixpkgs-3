From: "Roger Mason" <rmason@mun.ca>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/7] Module for fvwm window manager
Date: Wed, 15 Jan 2014 19:54:07 +0000
Message-ID: <1532.patch.f2b673e86dad@nixpkgs.nixlore.dev>
In-Reply-To: <1532@nixpkgs.nixlore.dev>
References: <1532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1532/commits/f2b673e86dad16c2aa6309ecc73df9bce262f4d2
X-GitHub-Login: sprock
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../services/x11/window-managers/fvwm.nix     | 43 +++++++++++++++++++
 1 file changed, 43 insertions(+)
 create mode 100644 nixos/modules/services/x11/window-managers/fvwm.nix

diff --git a/nixos/modules/services/x11/window-managers/fvwm.nix b/nixos/modules/services/x11/window-managers/fvwm.nix
new file mode 100644
index 000000000000..777bc7897a2b
--- /dev/null
+++ b/nixos/modules/services/x11/window-managers/fvwm.nix
@@ -0,0 +1,43 @@
+{ pkgs, config, ... }:
+
+with pkgs.lib;
+
+let
+  cfg = config.services.xserver.windowManager.fvwm;
+in
+
+{
+  options = {
+    services.xserver.windowManager.fvwm = {
+      enable = mkOption {
+        default = false;
+        example = true;
+        description = "Enable the fvwm window manager.";
+      };
+
+      configFile = mkOption {
+        default = null;
+        type = types.nullOr types.path;
+        description = ''
+          Path to the fvwm configuration file.
+          If left at the default value, $HOME/.fvwm/config will be used.
+        '';
+      };
+    };
+  };
+
+  config = mkIf cfg.enable {
+    services.xserver.windowManager = {
+      session = [{
+        name = "fvwm";
+        start = ''
+          ${pkgs.fvwm}/bin/fvwm ${optionalString (cfg.configFile != null)
+            "-c \"${cfg.configFile}\""
+          } &
+          waitPID=$!
+        '';
+      }];
+    };
+    environment.systemPackages = [ pkgs.fvwm ];
+  };
+}
