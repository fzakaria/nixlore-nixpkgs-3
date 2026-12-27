From: "Konrad Fronsdal" <konrad@fronsdal.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/dwl: refactor dwl module and add new option
Date: Sun, 27 Dec 2026 15:51:57 +0000
Message-ID: <608108.patch.38fa33b38c13@nixpkgs.nixlore.dev>
In-Reply-To: <608108@nixpkgs.nixlore.dev>
References: <608108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608108/commits/38fa33b38c131dea051d77bc9eaa7b72ab65f40d
X-GitHub-Login: KonradFronsdal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Added a new startupCommand option.
---
 nixos/modules/programs/wayland/dwl.nix | 78 +++++++++++++++-----------
 1 file changed, 44 insertions(+), 34 deletions(-)

diff --git a/nixos/modules/programs/wayland/dwl.nix b/nixos/modules/programs/wayland/dwl.nix
index c2dc646a1f2c..5739d6792912 100644
--- a/nixos/modules/programs/wayland/dwl.nix
+++ b/nixos/modules/programs/wayland/dwl.nix
@@ -10,13 +10,14 @@ in
 {
   options.programs.dwl = {
     enable = lib.mkEnableOption ''
-      Dwl is a compact, hackable compositor for Wayland based on wlroots.
-      You can manually launch Dwl by executing "exec dwl" on a TTY.
+      Enable dwl, a compact, hackable compositor for Wayland based on
+      wlroots. To use this module launch dwl through `wayland-sessions`
+      and optionally enable `xdg.portal` to use its portal configuration.
     '';
 
     package = lib.mkPackageOption pkgs "dwl" {
       example = ''
-        # Lets apply bar patch from:
+        # Lets apply the bar patch from:
         # https://codeberg.org/dwl/dwl-patches/src/branch/main/patches/bar
         (pkgs.dwl.override {
           configH = ./dwl-config.h;
@@ -28,19 +29,31 @@ in
               pkgs.fcft
             ];
           patches = oldAttrs.patches or [] ++ [
-            ./bar-0.7.patch
+            ./bar-0.9.patch
           ];
         });
       '';
     };
 
     extraSessionCommands = lib.mkOption {
-      default = "";
+      default = ''
+        # Set desktop environment.
+        export XDG_CURRENT_DESKTOP=dwl
+      '';
       type = lib.types.lines;
       description = ''
         Shell commands executed just before dwl is started.
       '';
     };
+
+    startupCommand = lib.mkOption {
+      default = "${pkgs.systemd}/bin/systemctl --user import-environment DISPLAY WAYLAND_DISPLAY XDG_CURRENT_DESKTOP; ${pkgs.systemd}/bin/systemctl --user start dwl-session.target";
+      defaultText = lib.literalExpression ''"''${pkgs.systemd}/bin/systemctl --user import-environment DISPLAY WAYLAND_DISPLAY XDG_CURRENT_DESKTOP; ''${pkgs.systemd}/bin/systemctl --user start dwl-session.target"'';
+      type = lib.types.nullOr lib.types.str;
+      description = ''
+        Specify the startup command passed to `dwl -s`.
+      '';
+    };
   };
 
   config = lib.mkIf cfg.enable {
@@ -55,41 +68,38 @@ in
       after = [ "graphical-session-pre.target" ];
     };
 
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
-
     # Create desktop entry for display managers
     services.displayManager.sessionPackages =
       let
-        dwlDesktopFile = pkgs.writeTextFile {
-          name = "dwl-desktop-entry";
-          destination = "/share/wayland-sessions/dwl.desktop";
-          text = ''
+        dwlStartCommand = lib.escapeShellArgs (
+          [
+            (lib.getExe cfg.package)
+          ]
+          ++ lib.optionals (cfg.startupCommand != null) [
+            "-s"
+            cfg.startupCommand
+          ]
+        );
+
+        dwlWrapper = pkgs.writeShellScript "dwl-wrapper" ''
+          # Extra session commands
+          ${cfg.extraSessionCommands}
+          # Start dwl (See dwl(1) -s for setting up the user
+          # environment once dwl has actually set WAYLAND_DISPLAY).
+          exec ${dwlStartCommand}
+        '';
+
+        dwlSession =
+          (pkgs.writeTextDir "/share/wayland-sessions/dwl.desktop" ''
             [Desktop Entry]
             Name=dwl
-            Comment=Dynamic window manager for Wayland
-            Exec=/etc/xdg/dwl-session
+            Comment=dwm for Wayland
+            Exec=${dwlWrapper}
             Type=Application
-            DesktopNames=dwl
-          '';
-        };
-
-        dwlSession = pkgs.symlinkJoin {
-          name = "dwl-session";
-          paths = [ dwlDesktopFile ];
-          passthru.providedSessions = [ "dwl" ];
-        };
+          '').overrideAttrs
+            (_: {
+              passthru.providedSessions = [ "dwl" ];
+            });
       in
       [ dwlSession ];
 
