From: "ndowens" <ndowens04@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] Sway: module
Date: Tue, 21 Feb 2017 21:44:06 +0000
Message-ID: <23059.patch.93929b4cb91d@nixpkgs.nixlore.dev>
In-Reply-To: <23059@nixpkgs.nixlore.dev>
References: <23059@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23059/commits/93929b4cb91dccfa596099c21a56827472f3c5be
X-GitHub-Login: ndowens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sway module: Removed misplaced char.

Sway mod: fixed identation a little more

Sway: add setcap
---
 nixos/modules/module-list.nix                 |  1 +
 .../services/x11/window-managers/sway.nix     | 43 +++++++++++++++++++
 2 files changed, 44 insertions(+)
 create mode 100644 nixos/modules/services/x11/window-managers/sway.nix

diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 6dc82f604333..ecebdab1d3e6 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -582,6 +582,7 @@
   ./services/x11/window-managers/bspwm.nix
   ./services/x11/window-managers/metacity.nix
   ./services/x11/window-managers/none.nix
+  ./services/x11/window-managers/sway.nix
   ./services/x11/window-managers/twm.nix
   ./services/x11/window-managers/windowlab.nix
   ./services/x11/window-managers/wmii.nix
diff --git a/nixos/modules/services/x11/window-managers/sway.nix b/nixos/modules/services/x11/window-managers/sway.nix
new file mode 100644
index 000000000000..0139465a565d
--- /dev/null
+++ b/nixos/modules/services/x11/window-managers/sway.nix
@@ -0,0 +1,43 @@
+{ config, lib, pkgs, ...}:
+
+with lib;
+
+let
+  cfg = config.services.xserver.windowManager.sway;
+in
+
+{
+  ### Interface
+options = {
+  services.xserver.windowManager.sway = {
+  enable = mkEnableOption "Sway window manager";
+
+  configFile = mkOption {
+    default = null;
+    type = with types; nullOr path;
+    description =
+      ''
+      Location of the Sway configuration file.
+      '';
+    };
+  };
+};
+
+### Implementation
+
+config = mkIf cfg.enable {
+  services.xserver.windowManager.session = [{
+    name = "sway";
+    start =
+    ''
+    ${pkgs.sway}/bin/sway ${optionalString (cfg.configFile != null)
+      "-c \"${cfg.configFile}\""
+        } & waitPID=$!
+    '';
+
+     }];
+      
+       environment.systemPackages = [ pkgs.sway ];
+       setcap cap_sys_ptrace=eip ${pkgs.sway}/bin/sway;
+  };
+}
