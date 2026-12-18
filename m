From: =?utf-8?q?=C3=A9clairevoyant?= <848000+eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/spoolman: modernise
Date: Fri, 18 Dec 2026 15:33:25 +0000
Message-ID: <604260.patch.ba1f1dd61124@nixpkgs.nixlore.dev>
In-Reply-To: <604260@nixpkgs.nixlore.dev>
References: <604260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604260/commits/ba1f1dd61124090a50cea5a84bac8be5ac5e901b
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/misc/spoolman.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/misc/spoolman.nix b/nixos/modules/services/misc/spoolman.nix
index 4e6bd8b166b2..76138bc180a9 100644
--- a/nixos/modules/services/misc/spoolman.nix
+++ b/nixos/modules/services/misc/spoolman.nix
@@ -14,7 +14,7 @@ in
     enable = lib.mkEnableOption "Spoolman, a filament spool inventory management system";
 
     environment = lib.mkOption {
-      type = lib.types.attrs;
+      type = with lib.types; attrsOf str;
       default = { };
       example = {
         SPOOLMAN_DB_TYPE = "sqlite";
@@ -67,7 +67,7 @@ in
       serviceConfig = lib.mkMerge [
         {
           DynamicUser = true;
-          ExecStart = "${pkgs.spoolman}/bin/spoolman --host ${cfg.listen} --port ${toString cfg.port}";
+          ExecStart = "${lib.getExe pkgs.spoolman} --host ${cfg.listen} --port ${toString cfg.port}";
           StateDirectory = "spoolman";
         }
       ];
