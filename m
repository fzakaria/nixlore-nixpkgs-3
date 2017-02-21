From: "ndowens" <ndowens04@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Added category for wayland; indention fixes
Date: Tue, 21 Feb 2017 21:44:07 +0000
Message-ID: <23059.patch.50ea43bffcb7@nixpkgs.nixlore.dev>
In-Reply-To: <23059@nixpkgs.nixlore.dev>
References: <23059@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23059/commits/50ea43bffcb770e4c34c2671f000c573d2334de0
X-GitHub-Login: ndowens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Removed sway from window manager category
---
 nixos/modules/module-list.nix                 |  2 +-
 .../services/wayland/window-managers/sway.nix | 43 +++++++++++++++++++
 .../services/x11/window-managers/sway.nix     | 43 -------------------
 3 files changed, 44 insertions(+), 44 deletions(-)
 create mode 100644 nixos/modules/services/wayland/window-managers/sway.nix
 delete mode 100644 nixos/modules/services/x11/window-managers/sway.nix

diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index ecebdab1d3e6..5f0dd6b75c42 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -531,6 +531,7 @@
   ./services/ttys/agetty.nix
   ./services/ttys/gpm.nix
   ./services/ttys/kmscon.nix
+  ./services/wayland/window-managers/sway.nix
   ./services/web-apps/atlassian/confluence.nix
   ./services/web-apps/atlassian/crowd.nix
   ./services/web-apps/atlassian/jira.nix
@@ -582,7 +583,6 @@
   ./services/x11/window-managers/bspwm.nix
   ./services/x11/window-managers/metacity.nix
   ./services/x11/window-managers/none.nix
-  ./services/x11/window-managers/sway.nix
   ./services/x11/window-managers/twm.nix
   ./services/x11/window-managers/windowlab.nix
   ./services/x11/window-managers/wmii.nix
diff --git a/nixos/modules/services/wayland/window-managers/sway.nix b/nixos/modules/services/wayland/window-managers/sway.nix
new file mode 100644
index 000000000000..d17d0e417f5e
--- /dev/null
+++ b/nixos/modules/services/wayland/window-managers/sway.nix
@@ -0,0 +1,43 @@
+{ config, lib, pkgs, ...}:
+
+with lib;
+
+let
+  cfg = config.services.wayland.windowManager.sway;
+in
+
+{
+  ### Interface
+  options =  services.wayland.windowManager.sway  { 
+    enable = mkEnableOption "Sway window manager";
+
+    configFile = mkOption {
+      default = null;
+      type = with types; nullOr path;
+      description =
+      ''
+      Location of the Sway configuration file.
+      '';
+        };
+      };
+    
+
+    ### Implementation
+
+    config = mkIf cfg.enable {
+      services.wayland.windowManager.session = [{
+        name = "sway";
+        start =
+        ''
+        ${pkgs.sway}/bin/sway ${optionalString (cfg.configFile != null)
+        "-c \"${cfg.configFile}\""
+      } & waitPID=$!
+      '';
+
+    }];
+
+    environment.systemPackages = [ pkgs.sway ];
+
+  };
+}
+
diff --git a/nixos/modules/services/x11/window-managers/sway.nix b/nixos/modules/services/x11/window-managers/sway.nix
deleted file mode 100644
index 0139465a565d..000000000000
--- a/nixos/modules/services/x11/window-managers/sway.nix
+++ /dev/null
@@ -1,43 +0,0 @@
-{ config, lib, pkgs, ...}:
-
-with lib;
-
-let
-  cfg = config.services.xserver.windowManager.sway;
-in
-
-{
-  ### Interface
-options = {
-  services.xserver.windowManager.sway = {
-  enable = mkEnableOption "Sway window manager";
-
-  configFile = mkOption {
-    default = null;
-    type = with types; nullOr path;
-    description =
-      ''
-      Location of the Sway configuration file.
-      '';
-    };
-  };
-};
-
-### Implementation
-
-config = mkIf cfg.enable {
-  services.xserver.windowManager.session = [{
-    name = "sway";
-    start =
-    ''
-    ${pkgs.sway}/bin/sway ${optionalString (cfg.configFile != null)
-      "-c \"${cfg.configFile}\""
-        } & waitPID=$!
-    '';
-
-     }];
-      
-       environment.systemPackages = [ pkgs.sway ];
-       setcap cap_sys_ptrace=eip ${pkgs.sway}/bin/sway;
-  };
-}
