From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/retroarch: modernize
Date: Wed, 30 Dec 2026 07:50:27 +0000
Message-ID: <609328.patch.3db165891c2d@nixpkgs.nixlore.dev>
In-Reply-To: <609328@nixpkgs.nixlore.dev>
References: <609328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609328/commits/3db165891c2dec53cf97538b0d00e24165a46374
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-6)
---
 .../x11/desktop-managers/retroarch.nix        | 21 +++++++++----------
 1 file changed, 10 insertions(+), 11 deletions(-)

diff --git a/nixos/modules/services/x11/desktop-managers/retroarch.nix b/nixos/modules/services/x11/desktop-managers/retroarch.nix
index 674e60d4b9ab..dd0b2804aff5 100644
--- a/nixos/modules/services/x11/desktop-managers/retroarch.nix
+++ b/nixos/modules/services/x11/desktop-managers/retroarch.nix
@@ -5,22 +5,19 @@
   ...
 }:
 
-with lib;
-
 let
   cfg = config.services.xserver.desktopManager.retroarch;
-
 in
 {
   options.services.xserver.desktopManager.retroarch = {
-    enable = mkEnableOption "RetroArch";
+    enable = lib.mkEnableOption "RetroArch";
 
-    package = mkPackageOption pkgs "retroarch" {
+    package = lib.mkPackageOption pkgs "retroarch" {
       example = "retroarch-full";
     };
 
-    extraArgs = mkOption {
-      type = types.listOf types.str;
+    extraArgs = lib.mkOption {
+      type = lib.types.listOf lib.types.str;
       default = [ ];
       example = [
         "--verbose"
@@ -30,12 +27,12 @@ in
     };
   };
 
-  config = mkIf cfg.enable {
+  config = lib.mkIf cfg.enable {
     services.xserver.desktopManager.session = [
       {
         name = "RetroArch";
         start = ''
-          ${cfg.package}/bin/retroarch -f ${escapeShellArgs cfg.extraArgs} &
+          ${lib.getExe cfg.package} -f ${lib.escapeShellArgs cfg.extraArgs} &
           waitPID=$!
         '';
       }
@@ -44,6 +41,8 @@ in
     environment.systemPackages = [ cfg.package ];
   };
 
-  meta.maintainers = with maintainers; [ j0hax ];
-  meta.teams = [ teams.libretro ];
+  meta = {
+    maintainers = with lib.maintainers; [ j0hax ];
+    teams = [ lib.teams.libretro ];
+  };
 }
