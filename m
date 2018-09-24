From: "Andrew Dunham" <andrew@du.nham.ca>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/xsecurelock: add module for xsecurelock
Date: Mon, 24 Sep 2018 06:30:40 +0000
Message-ID: <47263.patch.27eec9386fbf@nixpkgs.nixlore.dev>
In-Reply-To: <47263@nixpkgs.nixlore.dev>
References: <47263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47263/commits/27eec9386fbf370ae16e6b98cf5e80a5ef737b6f
X-GitHub-Login: andrew-d
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/module-list.nix              |  1 +
 nixos/modules/services/x11/xsecurelock.nix | 86 ++++++++++++++++++++++
 2 files changed, 87 insertions(+)
 create mode 100644 nixos/modules/services/x11/xsecurelock.nix

diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 1a8f522a969d..6966b307f279 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -752,6 +752,7 @@
   ./services/x11/xautolock.nix
   ./services/x11/xbanish.nix
   ./services/x11/xfs.nix
+  ./services/x11/xsecurelock.nix
   ./services/x11/xserver.nix
   ./system/activation/activation-script.nix
   ./system/activation/top-level.nix
diff --git a/nixos/modules/services/x11/xsecurelock.nix b/nixos/modules/services/x11/xsecurelock.nix
new file mode 100644
index 000000000000..bceaa34239e3
--- /dev/null
+++ b/nixos/modules/services/x11/xsecurelock.nix
@@ -0,0 +1,86 @@
+{ config, lib, pkgs, ... }:
+
+with lib;
+
+let
+  cfg = config.services.xserver.xsecurelock;
+
+  # Script for the image screensaver.
+  imageSaver = pkgs.writeScriptBin "saver_image" ''
+    #!${pkgs.bash}/bin/sh
+    
+    # Fall back to blanking the screen with the built-in module if we don't
+    # have an image file.
+    if [[ -z "$XSECURELOCK_IMAGE_FILE" ]]; then
+      exec ./saver_blank
+    fi
+    
+    # Otherwise, we draw the image onto the specified window.
+    exec ${pkgs.xloadimage}/bin/xloadimage \
+      -fullscreen \
+      -windowid "$XSCREENSAVER_WINDOW" \
+      "$XSECURELOCK_IMAGE_FILE"
+  '';
+
+in {
+
+  options = {
+    services.xserver.xsecurelock = {
+      enable = mkEnableOption "xsecurelock";
+
+      imageSaver = mkOption {
+        type = types.bool;
+        default = true;
+        description = ''
+          If enabled, create a screen saver module for xsecurelock that will
+          display an image file.
+        '';
+      };
+
+      extraModules = mkOption  {
+        type = with types; listOf path;
+        default = [];
+
+        description = ''
+          Extra modules to make available to xautolock. Module files must start
+          with "auth_" or "saver_" in order for xautolock to run them, though
+          files with other names may be referenced.
+        '';
+
+        example = literalExample ''
+          services.xserver.xsecurelock.extraModules =
+            let
+              pkg = lib.writeScriptBin "saver_example" '''
+                echo "Do something here; falling back to built-in..."
+                exec ./saver_blank 
+              ''';
+            in
+              [ "''${pkg}/bin/saver_example" ];
+        '';
+      };
+
+      package = mkOption {
+        type = types.package;
+        default = pkgs.xsecurelock;
+
+        description = ''
+          The xsecurelock package to use.
+
+          This may be helpful if you wish to customize the package in ways
+          other than adding additional modules.
+        '';
+      };
+    };
+  };
+
+  config = mkIf cfg.enable {
+
+    environment.systemPackages = [
+      (cfg.package.override {
+        extraModules = cfg.extraModules
+          ++ optional cfg.imageSaver "${imageSaver}/bin/saver_image";
+      })
+    ];
+
+  };
+}
