From: "Konrad Fronsdal" <konrad@fronsdal.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/kanshi: add config option
Date: Wed, 23 Dec 2026 13:54:31 +0000
Message-ID: <606412.patch.d99dacb50c64@nixpkgs.nixlore.dev>
In-Reply-To: <606412@nixpkgs.nixlore.dev>
References: <606412@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606412/commits/d99dacb50c646cf7873807c1208d26b824af5818
X-GitHub-Login: KonradFronsdal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/programs/wayland/kanshi.nix | 25 ++++++++++++++++++-----
 1 file changed, 20 insertions(+), 5 deletions(-)

diff --git a/nixos/modules/programs/wayland/kanshi.nix b/nixos/modules/programs/wayland/kanshi.nix
index 3ad20dfcb7f6..c29f4f08cbfc 100644
--- a/nixos/modules/programs/wayland/kanshi.nix
+++ b/nixos/modules/programs/wayland/kanshi.nix
@@ -1,21 +1,34 @@
 {
   config,
-  pkgs,
   lib,
+  pkgs,
+  utils,
   ...
 }:
-
 let
   cfg = config.services.kanshi;
 in
 {
   options.services.kanshi = {
-    enable = lib.mkEnableOption "kanshi, a Wayland daemon that automatically configures outputs";
+    enable = lib.mkEnableOption ''
+      Enable kanshi, a Wayland daemon that automatically configures outputs.
+    '';
+
     package = lib.mkPackageOption pkgs "kanshi" { };
+
+    config = lib.mkOption {
+      type = lib.types.nullOr lib.types.path;
+      description = ''
+        Specify a config file to use.
+      '';
+      default = null;
+      example = "/etc/kanshi/config";
+    };
+
     systemd.target = lib.mkOption {
       type = lib.types.str;
       description = ''
-        The systemd target that will automatically start the Kanshi service.
+        The systemd target that will automatically start the kanshi service.
       '';
       default = "graphical-session.target";
     };
@@ -35,7 +48,9 @@ in
 
       serviceConfig = {
         Type = "simple";
-        ExecStart = "${lib.getExe cfg.package}";
+        ExecStart =
+          "${lib.getExe cfg.package}"
+          + lib.optionalString (cfg.config != null) " --config=${utils.escapeSystemdExecArg cfg.config}";
         Restart = "always";
       };
 
