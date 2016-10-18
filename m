From: "tg(x)" <*@tg-x.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] add config.services.xserver.windowManager.sway
Date: Tue, 18 Oct 2016 20:18:10 +0000
Message-ID: <19663.patch.623ea38b9a85@nixpkgs.nixlore.dev>
In-Reply-To: <19663@nixpkgs.nixlore.dev>
References: <19663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19663/commits/623ea38b9a85423d04e6cfde4e284717a4b7f93f
X-GitHub-Login: tg-x
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../services/x11/window-managers/default.nix  |  1 +
 .../services/x11/window-managers/sway.nix     | 63 +++++++++++++++++++
 2 files changed, 64 insertions(+)
 create mode 100644 nixos/modules/services/x11/window-managers/sway.nix

diff --git a/nixos/modules/services/x11/window-managers/default.nix b/nixos/modules/services/x11/window-managers/default.nix
index f005decfa33c..c0b32c014560 100644
--- a/nixos/modules/services/x11/window-managers/default.nix
+++ b/nixos/modules/services/x11/window-managers/default.nix
@@ -26,6 +26,7 @@ in
     ./sawfish.nix
     ./stumpwm.nix
     ./spectrwm.nix
+    ./sway.nix
     ./twm.nix
     ./windowmaker.nix
     ./wmii.nix
diff --git a/nixos/modules/services/x11/window-managers/sway.nix b/nixos/modules/services/x11/window-managers/sway.nix
new file mode 100644
index 000000000000..a3962f49848b
--- /dev/null
+++ b/nixos/modules/services/x11/window-managers/sway.nix
@@ -0,0 +1,63 @@
+{ config, lib, pkgs, ... }:
+
+with lib;
+
+let
+  wmCfg = config.services.xserver.windowManager;
+
+  swayOption = name: {
+    enable = mkEnableOption name;
+    configFile = mkOption {
+      default = null;
+      type = types.nullOr types.path;
+      description = ''
+        Path to the sway configuration file.
+        If left at the default value, $HOME/.config/sway/config will be used.
+      '';
+    };
+    enableDebug = mkOption {
+      default = false;
+      type = types.bool;
+      description = ''
+        Enable full logging, including debug information.
+      '';
+    };
+    extraSessionCommands = mkOption {
+      default = "";
+      type = types.lines;
+      description = ''
+        Shell commands executed just before sway is started.
+      '';
+    };
+  };
+
+  swayConfig = name: pkg: cfg: {
+    services.xserver.windowManager.session = [{
+      inherit name;
+      start = ''
+        ${cfg.extraSessionCommands}
+
+        ${pkg}/bin/sway \
+          ${optionalString (cfg.configFile != null)
+            "-c \"${cfg.configFile}\""
+          } \
+          ${optionalString (cfg.enableDebug)
+            "-d"
+          } &
+        waitPID=$!
+      '';
+    }];
+    environment.systemPackages = [ pkg ];
+  };
+
+in
+
+{
+  options.services.xserver.windowManager = {
+    sway = swayOption "sway";
+  };
+
+  config = mkMerge [
+    (mkIf wmCfg.sway.enable (swayConfig "sway" pkgs.sway wmCfg.sway))
+  ];
+}
