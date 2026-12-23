From: "Konrad Fronsdal" <konrad@fronsdal.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/kanshi: add config option
Date: Wed, 23 Dec 2026 13:54:31 +0000
Message-ID: <606412.patch.489947cff4aa@nixpkgs.nixlore.dev>
In-Reply-To: <606412@nixpkgs.nixlore.dev>
References: <606412@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606412/commits/489947cff4aa89c8aabf8b160d7fd1e635544138
X-GitHub-Login: KonradFronsdal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/programs/wayland/kanshi.nix | 18 ++++++++++++++++--
 1 file changed, 16 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/programs/wayland/kanshi.nix b/nixos/modules/programs/wayland/kanshi.nix
index 3ad20dfcb7f6..6769233cf353 100644
--- a/nixos/modules/programs/wayland/kanshi.nix
+++ b/nixos/modules/programs/wayland/kanshi.nix
@@ -1,7 +1,8 @@
 {
-  config,
   pkgs,
   lib,
+  config,
+  utils,
   ...
 }:
 
@@ -11,7 +12,18 @@ in
 {
   options.services.kanshi = {
     enable = lib.mkEnableOption "kanshi, a Wayland daemon that automatically configures outputs";
+
     package = lib.mkPackageOption pkgs "kanshi" { };
+
+    config = lib.mkOption {
+      type = lib.types.nullOr lib.types.path;
+      description = ''
+        Specify a config file to use.
+      '';
+      default = null;
+      example = "/etc/xdg/kanshi/config";
+    };
+
     systemd.target = lib.mkOption {
       type = lib.types.str;
       description = ''
@@ -35,7 +47,9 @@ in
 
       serviceConfig = {
         Type = "simple";
-        ExecStart = "${lib.getExe cfg.package}";
+        ExecStart =
+          "${lib.getExe cfg.package}"
+          + lib.optionalString (cfg.config != null) " --config=${utils.escapeSystemdExecArg cfg.config}";
         Restart = "always";
       };
 
