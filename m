From: =?utf-8?q?=C4=B0lkecan_Bozdo=C4=9Fan?= <ilkecan@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] nixos/opengamepadui: use services.displayManager.waylandSessions
Date: Sun, 27 Dec 2026 20:12:46 +0000
Message-ID: <608200.patch.37c2c98c5a36@nixpkgs.nixlore.dev>
In-Reply-To: <608200@nixpkgs.nixlore.dev>
References: <608200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608200/commits/37c2c98c5a36d00afc90e748e93941dfd727f883
X-GitHub-Login: ilkecan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This can change which session autologin starts if
`services.displayManager.defaultSession` is unset.
---
 nixos/modules/programs/opengamepadui.nix | 19 ++++---------------
 1 file changed, 4 insertions(+), 15 deletions(-)

diff --git a/nixos/modules/programs/opengamepadui.nix b/nixos/modules/programs/opengamepadui.nix
index f1b862f6278e..d1c90b08ec26 100644
--- a/nixos/modules/programs/opengamepadui.nix
+++ b/nixos/modules/programs/opengamepadui.nix
@@ -96,18 +96,6 @@ let
       # When the client exits, kill gamescope nicely
       kill $gamescope_pid
     '';
-
-  gamescopeSessionFile =
-    (pkgs.writeTextDir "share/wayland-sessions/opengamepadui.desktop" ''
-      [Desktop Entry]
-      Name=opengamepadui
-      Comment=OpenGamepadUI Session
-      Exec=${opengamepadui-gamescope}/bin/opengamepadui-gamescope
-      Type=Application
-    '').overrideAttrs
-      (_: {
-        passthru.providedSessions = [ "opengamepadui" ];
-      });
 in
 {
   options.programs.opengamepadui = {
@@ -216,9 +204,10 @@ in
     programs.opengamepadui.extraPackages = cfg.fontPackages;
 
     programs.gamescope.enable = true;
-    services.displayManager.sessionPackages = lib.mkIf cfg.gamescopeSession.enable [
-      gamescopeSessionFile
-    ];
+    services.displayManager.waylandSessions.opengamepadui = lib.mkIf cfg.gamescopeSession.enable {
+      Comment = "OpenGamepadUI Session";
+      Exec = lib.getExe opengamepadui-gamescope;
+    };
 
     programs.opengamepadui.gamescopeSession.env = {
       # Fix intel color corruption
