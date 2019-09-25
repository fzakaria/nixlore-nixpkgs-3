From: "Evils" <evils.devils@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/8] fancontrol: more cleanup
Date: Wed, 25 Sep 2019 03:09:19 +0000
Message-ID: <69398.patch.baa642e8b374@nixpkgs.nixlore.dev>
In-Reply-To: <69398@nixpkgs.nixlore.dev>
References: <69398@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69398/commits/baa642e8b3742b6b1b38f6fee61acc290ee8191b
X-GitHub-Login: evils
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/hardware/fancontrol.nix | 8 +-------
 1 file changed, 1 insertion(+), 7 deletions(-)

diff --git a/nixos/modules/services/hardware/fancontrol.nix b/nixos/modules/services/hardware/fancontrol.nix
index 1376f7eaebd6..fe4ab1e4226e 100644
--- a/nixos/modules/services/hardware/fancontrol.nix
+++ b/nixos/modules/services/hardware/fancontrol.nix
@@ -8,12 +8,7 @@ let
 in {
 
   options.hardware.fancontrol = {
-    enable = mkOption {
-      type = types.bool;
-      default = false;
-      example = true;
-      description = "Whether to enable fancontrol (requires a configuration file, see pwmconfig)";
-    };
+    enable = mkEnableOption "Whether to enable fancontrol (requires a configuration file, see pwmconfig)";
 
     configFile = mkOption {
       type = types.str;
@@ -29,7 +24,6 @@ in {
       wantedBy = [ "multi-user.target" ];
       serviceConfig = {
         Type = "simple";
-        User = "root";
         ExecStart = "${pkgs.lm_sensors}/bin/fancontrol ${cfg.configFile}";
       };
     };
