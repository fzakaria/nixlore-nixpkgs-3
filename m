From: "ndowens" <ndowens04@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Swaywm: module
Date: Mon, 20 Feb 2017 23:41:38 +0000
Message-ID: <23030.patch.38b00a84dd71@nixpkgs.nixlore.dev>
In-Reply-To: <23030@nixpkgs.nixlore.dev>
References: <23030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23030/commits/38b00a84dd7190ce6f56e4bdc2a4371112fcd188
X-GitHub-Login: ndowens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/module-list.nix                 |  2 +
 .../services/x11/window-managers/sway.nix     | 39 +++++++++++++++++++
 2 files changed, 41 insertions(+)
 create mode 100644 nixos/modules/services/x11/window-managers/sway.nix

diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 5cd60e1b9d78..75d19257bb76 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -542,6 +542,7 @@
   ./services/web-servers/apache-httpd/default.nix
   ./services/web-servers/caddy.nix
   ./services/web-servers/fcgiwrap.nix
+  ./services/web-servers/hiawatha.nix
   ./services/web-servers/jboss/default.nix
   ./services/web-servers/lighttpd/cgit.nix
   ./services/web-servers/lighttpd/default.nix
@@ -580,6 +581,7 @@
   ./services/x11/window-managers/bspwm.nix
   ./services/x11/window-managers/metacity.nix
   ./services/x11/window-managers/none.nix
+  ./services/x11/window-managers/sway.nix
   ./services/x11/window-managers/twm.nix
   ./services/x11/window-managers/windowlab.nix
   ./services/x11/window-managers/wmii.nix
diff --git a/nixos/modules/services/x11/window-managers/sway.nix b/nixos/modules/services/x11/window-managers/sway.nix
new file mode 100644
index 000000000000..17676087f953
--- /dev/null
+++ b/nixos/modules/services/x11/window-managers/sway.nix
@@ -0,0 +1,39 @@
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
+  options = {
+  services.xserver.windowManager.sway = {
+  enable = mkEnableOption "Sway window manager";
+
+  configFile = mkOption {
+    default = null;
+    type = with types; nullOr path;
+    description = ''
+                  Location of the Sway configuration file.
+		  '';
+      };
+  };
+};
+### Implementation
+
+config = mkIf cfg.enable {
+  services.xserver.windowManager.session = [{
+    name = "sway";
+    start = ''
+            ${pkgs.sway}/bin/sway ${optionalString (cfg.configFile != null)
+	      "-c \"${cfg.configFile}\""
+	      } &
+	      waitPID=$!
+	     '';
+	     }];
+	     environment.systemPackages = [ pkgs.sway ];
+	};
+
+	}
