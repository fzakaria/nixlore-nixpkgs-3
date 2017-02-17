From: "ndowens" <ndowens04@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] sway module: Fix identation
Date: Fri, 17 Feb 2017 20:07:27 +0000
Message-ID: <22916.patch.4ef07e538fe0@nixpkgs.nixlore.dev>
In-Reply-To: <22916@nixpkgs.nixlore.dev>
References: <22916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22916/commits/4ef07e538fe083ee4d3bb76d8fe512cc440341a8
X-GitHub-Login: ndowens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/module-list.nix                 |  2 +-
 .../services/x11/window-managers/sway.nix     | 45 +++++++++++++++++++
 2 files changed, 46 insertions(+), 1 deletion(-)
 create mode 100644 nixos/modules/services/x11/window-managers/sway.nix

diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index f796dd706a1f..e4785fb9eabd 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -543,7 +543,6 @@
   ./services/web-servers/apache-httpd/default.nix
   ./services/web-servers/caddy.nix
   ./services/web-servers/fcgiwrap.nix
-  ./services/web-servers/hiawatha.nix
   ./services/web-servers/jboss/default.nix
   ./services/web-servers/lighttpd/cgit.nix
   ./services/web-servers/lighttpd/default.nix
@@ -582,6 +581,7 @@
   ./services/x11/window-managers/bspwm.nix
   ./services/x11/window-managers/metacity.nix
   ./services/x11/window-managers/none.nix
+  ./services/x11/window-managers/sway.nix
   ./services/x11/window-managers/twm.nix
   ./services/x11/window-managers/windowlab.nix
   ./services/x11/window-managers/wmii.nix
diff --git a/nixos/modules/services/x11/window-managers/sway.nix b/nixos/modules/services/x11/window-managers/sway.nix
new file mode 100644
index 000000000000..13243723020d
--- /dev/null
+++ b/nixos/modules/services/x11/window-managers/sway.nix
@@ -0,0 +1,45 @@
+\{ config, lib, pkgs, ...}:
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
+      };
+
+    };
+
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
+  };
+
+}
