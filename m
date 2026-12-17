From: "Evan Porter" <evanwporter@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] nixos/dwl: import `wayland-session.nix`
Date: Thu, 17 Dec 2026 03:10:36 +0000
Message-ID: <603494.patch.03708ef45502@nixpkgs.nixlore.dev>
In-Reply-To: <603494@nixpkgs.nixlore.dev>
References: <603494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603494/commits/03708ef4550218e2ddcc89f26407a9d1d0a877f1
X-GitHub-Login: evanwporter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261217031036.JUQf2P0moC8XPvune74ADwzI2nu1PtbLQU2ghfP_KK0@z>

messes up the blame :(
---
 nixos/modules/programs/wayland/dwl.nix | 103 +++++++++++++------------
 1 file changed, 54 insertions(+), 49 deletions(-)

diff --git a/nixos/modules/programs/wayland/dwl.nix b/nixos/modules/programs/wayland/dwl.nix
index c2dc646a1f2c..ff01de22fc4b 100644
--- a/nixos/modules/programs/wayland/dwl.nix
+++ b/nixos/modules/programs/wayland/dwl.nix
@@ -43,62 +43,67 @@ in
     };
   };
 
-  config = lib.mkIf cfg.enable {
-    environment.systemPackages = [ cfg.package ];
+  config = lib.mkIf cfg.enable (
+    lib.mkMerge [
+      {
+        environment.systemPackages = [ cfg.package ];
 
-    # Create systemd target for dwl session
-    systemd.user.targets.dwl-session = {
-      description = "dwl compositor session";
-      documentation = [ "man:systemd.special(7)" ];
-      bindsTo = [ "graphical-session.target" ];
-      wants = [ "graphical-session-pre.target" ];
-      after = [ "graphical-session-pre.target" ];
-    };
-
-    # Create wrapper script for dwl
-    environment.etc."xdg/dwl-session" = {
-      text = ''
-        #!${pkgs.runtimeShell}
-        # Import environment variables
-        ${cfg.extraSessionCommands}
-        # Start dwl, then set up the systemd user environment once dwl
-        # has actually set WAYLAND_DISPLAY (see dwl(1) -s), instead of
-        # importing it before dwl exists.
-        exec ${lib.getExe cfg.package} -s "systemctl --user import-environment DISPLAY WAYLAND_DISPLAY XDG_CURRENT_DESKTOP; systemctl --user start dwl-session.target"
-      '';
-      mode = "0755"; # Make it executable
-    };
+        # Create systemd target for dwl session
+        systemd.user.targets.dwl-session = {
+          description = "dwl compositor session";
+          documentation = [ "man:systemd.special(7)" ];
+          bindsTo = [ "graphical-session.target" ];
+          wants = [ "graphical-session-pre.target" ];
+          after = [ "graphical-session-pre.target" ];
+        };
 
-    # Create desktop entry for display managers
-    services.displayManager.sessionPackages =
-      let
-        dwlDesktopFile = pkgs.writeTextFile {
-          name = "dwl-desktop-entry";
-          destination = "/share/wayland-sessions/dwl.desktop";
+        # Create wrapper script for dwl
+        environment.etc."xdg/dwl-session" = {
           text = ''
-            [Desktop Entry]
-            Name=dwl
-            Comment=Dynamic window manager for Wayland
-            Exec=/etc/xdg/dwl-session
-            Type=Application
-            DesktopNames=dwl
+            #!${pkgs.runtimeShell}
+            # Import environment variables
+            ${cfg.extraSessionCommands}
+            # Start dwl, then set up the systemd user environment once dwl
+            # has actually set WAYLAND_DISPLAY (see dwl(1) -s), instead of
+            # importing it before dwl exists.
+            exec ${lib.getExe cfg.package} -s "systemctl --user import-environment DISPLAY WAYLAND_DISPLAY XDG_CURRENT_DESKTOP; systemctl --user start dwl-session.target"
           '';
+          mode = "0755"; # Make it executable
         };
 
-        dwlSession = pkgs.symlinkJoin {
-          name = "dwl-session";
-          paths = [ dwlDesktopFile ];
-          passthru.providedSessions = [ "dwl" ];
-        };
-      in
-      [ dwlSession ];
+        # Create desktop entry for display managers
+        services.displayManager.sessionPackages =
+          let
+            dwlDesktopFile = pkgs.writeTextFile {
+              name = "dwl-desktop-entry";
+              destination = "/share/wayland-sessions/dwl.desktop";
+              text = ''
+                [Desktop Entry]
+                Name=dwl
+                Comment=Dynamic window manager for Wayland
+                Exec=/etc/xdg/dwl-session
+                Type=Application
+                DesktopNames=dwl
+              '';
+            };
 
-    # Configure XDG portal for dwl (minimal configuration)
-    xdg.portal.config.dwl.default = lib.mkDefault [
-      "wlr"
-      "gtk"
-    ];
-  };
+            dwlSession = pkgs.symlinkJoin {
+              name = "dwl-session";
+              paths = [ dwlDesktopFile ];
+              passthru.providedSessions = [ "dwl" ];
+            };
+          in
+          [ dwlSession ];
+
+        # Configure XDG portal for dwl
+        xdg.portal.config.dwl.default = lib.mkDefault [
+          "wlr"
+          "gtk"
+        ];
+      }
+      (import ./wayland-session.nix { inherit lib pkgs; })
+    ]
+  );
 
   meta.maintainers = with lib.maintainers; [ gurjaka ];
 }
