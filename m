From: "Alexander Ried" <ried@mytum.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] systemd.nspawn: remove units option
Date: Mon, 05 Sep 2016 13:00:25 +0000
Message-ID: <18320.patch.abbfd424cd8f@nixpkgs.nixlore.dev>
In-Reply-To: <18320@nixpkgs.nixlore.dev>
References: <18320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18320/commits/abbfd424cd8f8130f8dbed266cbc75ae24bcb93a
X-GitHub-Login: groxxda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/system/boot/systemd-nspawn.nix | 27 ++++++--------------
 1 file changed, 8 insertions(+), 19 deletions(-)

diff --git a/nixos/modules/system/boot/systemd-nspawn.nix b/nixos/modules/system/boot/systemd-nspawn.nix
index a2c50e55b918..758c94f93464 100644
--- a/nixos/modules/system/boot/systemd-nspawn.nix
+++ b/nixos/modules/system/boot/systemd-nspawn.nix
@@ -106,29 +106,18 @@ in {
       description = "Definition of systemd-nspawn configurations.";
     };
 
-    systemd.nspawn.units = mkOption {
-      description = "Definition of systemd-nspawn units.";
-      default = {};
-      type = types.attrsOf types.optionSet;
-      options = { name, config, ... }:
-        { options = concreteUnitOptions;
-          config = {
-            unit = mkDefault (makeUnit name config);
-          };
-        };
-    };
-
   };
 
-  config = mkIf config.systemd.nspawn.enable {
-    systemd.nspawn.units = mapAttrs' (n: v: nameValuePair "${n}.nspawn" (instanceToUnit n v)) cfg.instances;
+  config =
+    let
+      units = mapAttrs' (n: v: nameValuePair "${n}.nspawn" (instanceToUnit n v)) cfg.instances;
+    in mkIf config.systemd.nspawn.enale {
 
-    environment.etc."systemd/nspawn".source =
-      generateUnits "nspawn" cfg.units [] [];
+      environment.etc."systemd/nspawn".source = generateUnits "nspawn" units [] [];
 
-    systemd.services."systemd-nspawn@" = {
-      wantedBy = [ "machine.target" ];
-    };
+      systemd.services."systemd-nspawn@" = {
+        wantedBy = [ "machine.target" ];
+      };
   };
 
 }
