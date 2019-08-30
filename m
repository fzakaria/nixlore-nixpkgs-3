From: "misuzu" <bakalolka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/displayManager: allow overriding a list of variables imported to user systemd session (stolen from home-manager), added XDG_SESSION_ID to default list of variables.
Date: Fri, 30 Aug 2019 07:58:30 +0000
Message-ID: <67751.patch.b8869ef51c08@nixpkgs.nixlore.dev>
In-Reply-To: <67751@nixpkgs.nixlore.dev>
References: <67751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67751/commits/b8869ef51c0892c6fa484d9f2c2f821158b18402
X-GitHub-Login: misuzu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../services/x11/display-managers/default.nix | 34 ++++++++++++++-----
 1 file changed, 26 insertions(+), 8 deletions(-)

diff --git a/nixos/modules/services/x11/display-managers/default.nix b/nixos/modules/services/x11/display-managers/default.nix
index 0e87e6adbab8..b94fffb200a0 100644
--- a/nixos/modules/services/x11/display-managers/default.nix
+++ b/nixos/modules/services/x11/display-managers/default.nix
@@ -71,13 +71,6 @@ let
         fi
       ''}
 
-      # Tell systemd about our $DISPLAY and $XAUTHORITY.
-      # This is needed by the ssh-agent unit.
-      #
-      # Also tell systemd about the dbus session bus address.
-      # This is required by user units using the session bus.
-      ${config.systemd.package}/bin/systemctl --user import-environment DISPLAY XAUTHORITY DBUS_SESSION_BUS_ADDRESS
-
       # Load X defaults. This should probably be safe on wayland too.
       ${xorg.xrdb}/bin/xrdb -merge ${xresourcesXft}
       if test -e ~/.Xresources; then
@@ -104,6 +97,13 @@ let
           source ~/.xprofile
       fi
 
+      # Tell systemd about Xserver environment variables listed in displayManager.importedVariables.
+      # Make sure that cfg.displayManager.sessionCommands is executed before this.
+      ${optionalString (cfg.displayManager.importedVariables != []) (
+        "${config.systemd.package}/bin/systemctl --user import-environment "
+          + toString (unique cfg.displayManager.importedVariables)
+      )}
+
       # Start systemd user services for graphical sessions
       ${config.systemd.package}/bin/systemctl --user start graphical-session.target
 
@@ -196,7 +196,6 @@ let
         fi
       '') cfg.displayManager.extraSessionFilePackages}
 
-      
       ${concatMapStrings (pkg: ''
         if test -d ${pkg}/share/wayland-sessions; then
           mkdir -p "$out/share/wayland-sessions"
@@ -310,6 +309,16 @@ in
         };
       };
 
+      importedVariables = mkOption {
+        type = types.listOf (types.strMatching "[a-zA-Z_][a-zA-Z0-9_]*");
+        example = [ "SLIM_THEMESDIR" ];
+        visible = false;
+        description = ''
+          Environment variables to import into the user systemd
+          session. This will be available for use by graphical services.
+        '';
+      };
+
       job = {
 
         preStart = mkOption {
@@ -360,6 +369,15 @@ in
 
   config = {
     services.xserver.displayManager.xserverBin = "${xorg.xorgserver.out}/bin/X";
+    services.xserver.displayManager.importedVariables = [
+      # This is required by user units using the session bus.
+      "DBUS_SESSION_BUS_ADDRESS"
+      # This is needed by the ssh-agent unit.
+      "DISPLAY"
+      "XAUTHORITY"
+      # This is required to run loginctl lock-session within user units.
+      "XDG_SESSION_ID"
+    ];
 
     systemd.user.targets.graphical-session = {
       unitConfig = {
