From: "Sefa Eyeoglu" <contact@scrumplex.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/pounce: init
Date: Tue, 29 Dec 2026 12:05:25 +0000
Message-ID: <608903.patch.e025f95445ea@nixpkgs.nixlore.dev>
In-Reply-To: <608903@nixpkgs.nixlore.dev>
References: <608903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608903/commits/e025f95445ead76d386700626e3d6d74b26e1a83
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Sefa Eyeoglu <contact@scrumplex.net>
---
 nixos/modules/module-list.nix                |  1 +
 nixos/modules/services/networking/pounce.nix | 84 ++++++++++++++++++++
 2 files changed, 85 insertions(+)
 create mode 100644 nixos/modules/services/networking/pounce.nix

diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 5dfde97958cf..d0f64baa4648 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -1440,6 +1440,7 @@
   ./services/networking/portmaster.nix
   ./services/networking/porxie.nix
   ./services/networking/powerdns.nix
+  ./services/networking/pounce.nix
   ./services/networking/pppd.nix
   ./services/networking/pptpd.nix
   ./services/networking/privoxy.nix
diff --git a/nixos/modules/services/networking/pounce.nix b/nixos/modules/services/networking/pounce.nix
new file mode 100644
index 000000000000..1e381bf17f92
--- /dev/null
+++ b/nixos/modules/services/networking/pounce.nix
@@ -0,0 +1,84 @@
+{
+  config,
+  lib,
+  pkgs,
+  ...
+}:
+let
+  inherit (lib)
+    getExe
+    mapAttrs'
+    mkEnableOption
+    mkIf
+    mkOption
+    mkPackageOption
+    nameValuePair
+    types
+    ;
+
+  format = pkgs.formats.keyValue { };
+
+  instanceSettingsModule = types.submodule {
+    freeformType = format.type;
+    options = {
+      host = mkOption {
+        type = types.str;
+      };
+
+      port = mkOption {
+        type = types.port;
+        default = 6697;
+      };
+
+      nick = mkOption {
+        type = types.str;
+      };
+    };
+  };
+
+  instanceModule = types.submodule {
+    options = {
+      name = mkOption {
+        type = types.str;
+      };
+      settings = mkOption {
+        type = instanceSettingsModule;
+      };
+    };
+  };
+
+  cfg = config.services.pounce;
+in
+{
+  options.services.pounce = {
+    enable = mkEnableOption "pounce, IRC bouncer";
+
+    package = mkPackageOption pkgs "pounce" { };
+
+    instances = mkOption {
+      type = types.attrsOf instanceModule;
+      default = { };
+    };
+  };
+
+  config = mkIf cfg.enable {
+    assertions = [
+      {
+        assertion = cfg.instances != { };
+        message = "pounce: Instances must be configured in services.pounce.instances";
+      }
+    ];
+
+    systemd.services = mapAttrs' (
+      name: cfg':
+      nameValuePair "pounce-${name}" {
+        description = "Pounce, IRC bouncer; ${name}";
+        after = [ "networking.target" ];
+        wantedBy = [ "multi-user.target" ];
+        serviceConfig = {
+          ExecStart = "${getExe cfg.package} ${format.generate "pounce-${name}.conf" cfg'.settings}";
+        };
+      }
+    );
+  };
+}
