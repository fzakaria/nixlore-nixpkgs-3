From: =?utf-8?q?=C4=B0lkecan_Bozdo=C4=9Fan?= <ilkecan@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] nixos/steam: use services.displayManager.sessions
Date: Sun, 27 Dec 2026 20:12:45 +0000
Message-ID: <608200.patch.75acdaa38095@nixpkgs.nixlore.dev>
In-Reply-To: <608200@nixpkgs.nixlore.dev>
References: <608200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608200/commits/75acdaa380958ea70eef537a959ee26047c3c481
X-GitHub-Login: ilkecan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This can change which session autologin starts if
`services.displayManager.defaultSession` is unset.
---
 nixos/modules/programs/steam.nix | 20 +++++---------------
 1 file changed, 5 insertions(+), 15 deletions(-)

diff --git a/nixos/modules/programs/steam.nix b/nixos/modules/programs/steam.nix
index f5872ffaee4a..a9f07abe463a 100644
--- a/nixos/modules/programs/steam.nix
+++ b/nixos/modules/programs/steam.nix
@@ -21,18 +21,6 @@ let
       ${builtins.concatStringsSep "\n" exports}
       gamescope --steam ${toString cfg.gamescopeSession.args} -- steam ${toString cfg.gamescopeSession.steamArgs}
     '';
-
-  gamescopeSessionFile =
-    (pkgs.writeTextDir "share/wayland-sessions/steam.desktop" ''
-      [Desktop Entry]
-      Name=Steam
-      Comment=A digital distribution platform
-      Exec=${steam-gamescope}/bin/steam-gamescope
-      Type=Application
-    '').overrideAttrs
-      (_: {
-        passthru.providedSessions = [ "steam" ];
-      });
 in
 {
   options.programs.steam = {
@@ -212,9 +200,11 @@ in
     programs.steam.extraPackages = cfg.fontPackages;
 
     programs.gamescope.enable = lib.mkDefault cfg.gamescopeSession.enable;
-    services.displayManager.sessionPackages = lib.mkIf cfg.gamescopeSession.enable [
-      gamescopeSessionFile
-    ];
+    services.displayManager.sessions.steam = lib.mkIf cfg.gamescopeSession.enable {
+      name = "Steam";
+      comment = "A digital distribution platform";
+      command = lib.getExe steam-gamescope;
+    };
 
     # enable 32bit pulseaudio/pipewire support if needed
     services.pulseaudio.support32Bit = config.services.pulseaudio.enable;
