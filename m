From: =?utf-8?q?=C4=B0lkecan_Bozdo=C4=9Fan?= <ilkecan@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] nixos/dwl: use services.displayManager.waylandSessions
Date: Sun, 27 Dec 2026 20:12:47 +0000
Message-ID: <608200.patch.f1bb591dec47@nixpkgs.nixlore.dev>
In-Reply-To: <608200@nixpkgs.nixlore.dev>
References: <608200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608200/commits/f1bb591dec47fb095b7239cf27f6ecbef943c100
X-GitHub-Login: ilkecan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This can change which session autologin starts if
`services.displayManager.defaultSession` is unset.
---
 nixos/modules/programs/wayland/dwl.nix | 28 +++++---------------------
 1 file changed, 5 insertions(+), 23 deletions(-)

diff --git a/nixos/modules/programs/wayland/dwl.nix b/nixos/modules/programs/wayland/dwl.nix
index c2dc646a1f2c..c02f6e1e9c85 100644
--- a/nixos/modules/programs/wayland/dwl.nix
+++ b/nixos/modules/programs/wayland/dwl.nix
@@ -69,29 +69,11 @@ in
       mode = "0755"; # Make it executable
     };
 
-    # Create desktop entry for display managers
-    services.displayManager.sessionPackages =
-      let
-        dwlDesktopFile = pkgs.writeTextFile {
-          name = "dwl-desktop-entry";
-          destination = "/share/wayland-sessions/dwl.desktop";
-          text = ''
-            [Desktop Entry]
-            Name=dwl
-            Comment=Dynamic window manager for Wayland
-            Exec=/etc/xdg/dwl-session
-            Type=Application
-            DesktopNames=dwl
-          '';
-        };
-
-        dwlSession = pkgs.symlinkJoin {
-          name = "dwl-session";
-          paths = [ dwlDesktopFile ];
-          passthru.providedSessions = [ "dwl" ];
-        };
-      in
-      [ dwlSession ];
+    services.displayManager.waylandSessions.dwl = {
+      Comment = "Dynamic window manager for Wayland";
+      Exec = "/etc/xdg/dwl-session";
+      DesktopNames = [ "dwl" ];
+    };
 
     # Configure XDG portal for dwl (minimal configuration)
     xdg.portal.config.dwl.default = lib.mkDefault [
