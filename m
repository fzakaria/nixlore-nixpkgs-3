From: "Etienne Robert" <etiennerobert33@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/xdg/portal: add package option
Date: Fri, 18 Dec 2026 14:36:01 +0000
Message-ID: <604236.patch.6dfe4eae4bd3@nixpkgs.nixlore.dev>
In-Reply-To: <604236@nixpkgs.nixlore.dev>
References: <604236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604236/commits/6dfe4eae4bd354ca24df159cbcf493214e1d9488
X-GitHub-Login: etrobert
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-5)
---
 nixos/modules/config/xdg/portal.nix | 5 ++++-
 nixos/modules/programs/zoom-us.nix  | 2 +-
 2 files changed, 5 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/config/xdg/portal.nix b/nixos/modules/config/xdg/portal.nix
index fba32aba67dd..a2dd5fb8a359 100644
--- a/nixos/modules/config/xdg/portal.nix
+++ b/nixos/modules/config/xdg/portal.nix
@@ -10,6 +10,7 @@ let
     mkEnableOption
     mkIf
     mkOption
+    mkPackageOption
     mkRenamedOptionModule
     mkRemovedOptionModule
     teams
@@ -42,6 +43,8 @@ in
         default = false;
       };
 
+    package = mkPackageOption pkgs "xdg-desktop-portal" { };
+
     extraPortals = mkOption {
       type = types.listOf types.package;
       default = [ ];
@@ -114,7 +117,7 @@ in
     let
       cfg = config.xdg.portal;
       packages = [
-        pkgs.xdg-desktop-portal
+        cfg.package
         pkgs.xdg-utils
       ]
       ++ cfg.extraPortals;
diff --git a/nixos/modules/programs/zoom-us.nix b/nixos/modules/programs/zoom-us.nix
index 3ecae9f6ecd3..c674c184f0a2 100644
--- a/nixos/modules/programs/zoom-us.nix
+++ b/nixos/modules/programs/zoom-us.nix
@@ -30,7 +30,7 @@
           prev.targetPkgs or (
             pkgs:
             lib.optionals config.xdg.portal.enable (
-              [ pkgs.xdg-desktop-portal ] ++ config.xdg.portal.extraPortals
+              [ config.xdg.portal.package ] ++ config.xdg.portal.extraPortals
             )
           );
       })
