From: =?utf-8?q?=C4=B0lkecan_Bozdo=C4=9Fan?= <ilkecan@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] nixos/displayManager: add sessions option
Date: Sun, 27 Dec 2026 20:12:44 +0000
Message-ID: <608200.patch.b8bbccd479a1@nixpkgs.nixlore.dev>
In-Reply-To: <608200@nixpkgs.nixlore.dev>
References: <608200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608200/commits/b8bbccd479a183988a5fa3cb0753ced79fbe3fd0
X-GitHub-Login: ilkecan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adding a Wayland session with a custom command required a package that
contains a desktop entry and sets `passthru.providedSessions`. The new
option generates that package from a command and a few optional fields.
It also supports X11 sessions.

Closes: #454644
---
 .../manual/release-notes/rl-2705.section.md   |   2 +
 .../services/display-managers/default.nix     | 189 ++++++++++++++----
 nixos/tests/all-tests.nix                     |   1 +
 nixos/tests/display-manager-sessions.nix      |  59 ++++++
 4 files changed, 214 insertions(+), 37 deletions(-)
 create mode 100644 nixos/tests/display-manager-sessions.nix

diff --git a/nixos/doc/manual/release-notes/rl-2705.section.md b/nixos/doc/manual/release-notes/rl-2705.section.md
index 2cc28dc13ace..d223f3a5a9f6 100644
--- a/nixos/doc/manual/release-notes/rl-2705.section.md
+++ b/nixos/doc/manual/release-notes/rl-2705.section.md
@@ -132,6 +132,8 @@
 
 - `services.hister` was renamed to `services.nogon`, existing data at `/var/lib/hister` should continue working till nixos 27.11.
 
+- [](#opt-services.displayManager.sessions) adds login sessions from a name and a command, without a package that provides the session file.
+
 - GARM can be configured declaratively with [services.garm.provision](#opt-services.garm.provision.enable), which applies its admin user, credentials, repositories, pools and scale sets with [garm-reconcile](https://github.com/katexochen/garm-reconcile).
 
 - The new option {option}`boot.loader.limine.installDeviceTree` passes the devicetree blob set by {option}`hardware.deviceTree.name` to Linux, like {option}`boot.loader.systemd-boot.installDeviceTree`.
diff --git a/nixos/modules/services/display-managers/default.nix b/nixos/modules/services/display-managers/default.nix
index 20261704b488..ba5b876a2ae0 100644
--- a/nixos/modules/services/display-managers/default.nix
+++ b/nixos/modules/services/display-managers/default.nix
@@ -40,6 +40,33 @@ let
           fi
         '') cfg.sessionPackages}
       '';
+
+  mkSessionPackage =
+    id: session:
+    let
+      directory = if session.type == "x11" then "xsessions" else "wayland-sessions";
+    in
+    pkgs.writeTextFile {
+      name = "${id}-session";
+      destination = "/share/${directory}/${id}.desktop";
+      text = ''
+        [Desktop Entry]
+        Type=Application
+        Name=${session.name}
+        Exec=${session.command}
+      ''
+      + lib.optionalString (session.comment != null) ''
+        Comment=${session.comment}
+      ''
+      + lib.optionalString (session.desktopNames != [ ]) ''
+        DesktopNames=${lib.concatStringsSep ";" session.desktopNames}
+      '';
+      passthru.providedSessions = [ id ];
+    };
+
+  duplicateSessions = lib.filter (id: lib.count (name: name == id) cfg.sessionData.sessionNames > 1) (
+    lib.attrNames cfg.sessions
+  );
 in
 {
   options = {
@@ -117,6 +144,81 @@ in
         '';
       };
 
+      sessions = lib.mkOption {
+        type = lib.types.attrsOf (
+          lib.types.submodule (
+            { name, ... }:
+            {
+              options = {
+                name = lib.mkOption {
+                  type = lib.types.singleLineStr;
+                  default = name;
+                  defaultText = lib.literalMD "the attribute name";
+                  example = "Firefox kiosk";
+                  description = "Name of the session shown by the display manager.";
+                };
+
+                comment = lib.mkOption {
+                  type = lib.types.nullOr lib.types.singleLineStr;
+                  default = null;
+                  example = "Web browser in full-screen mode";
+                  description = "Short description of the session.";
+                };
+
+                command = lib.mkOption {
+                  type = lib.types.singleLineStr;
+                  example = "cage -- firefox --kiosk";
+                  description = ''
+                    Command that starts the session, written to the `Exec` key of the session file.
+
+                    Some display managers run the command in a shell, while others only split it into arguments.
+                    To use shell syntax, set this option to the path of a script.
+                  '';
+                };
+
+                desktopNames = lib.mkOption {
+                  type = lib.types.listOf lib.types.singleLineStr;
+                  default = [ ];
+                  example = [
+                    "GNOME-Flashback"
+                    "GNOME"
+                  ];
+                  description = ''
+                    Names that identify the desktop environment.
+                    Most display managers set {env}`XDG_CURRENT_DESKTOP` from this list.
+                    Programs such as `xdg-desktop-portal` use the variable to select their configuration.
+
+                    Some compositors, such as Hyprland, set the variable themselves if it is unset.
+                  '';
+                };
+
+                type = lib.mkOption {
+                  type = lib.types.enum [
+                    "wayland"
+                    "x11"
+                  ];
+                  default = "wayland";
+                  description = "Whether the session runs on Wayland or X11.";
+                };
+              };
+            }
+          )
+        );
+        default = { };
+        example = {
+          kiosk = {
+            name = "Firefox kiosk";
+            command = "cage -- firefox --kiosk";
+          };
+        };
+        description = ''
+          Sessions to offer in the display manager.
+          The attribute name identifies the session in options such as {option}`${opts.defaultSession}`.
+
+          To add a session file that a package already provides, use {option}`${opts.sessionPackages}`.
+        '';
+      };
+
       sessionData = lib.mkOption {
         description = "Data exported for display managers’ convenience";
         internal = true;
@@ -184,41 +286,54 @@ in
     )
   ];
 
-  config = lib.mkIf cfg.enable {
-    assertions = [
-      {
-        assertion = cfg.autoLogin.enable -> cfg.autoLogin.user != null;
-        message = ''
-          `${opts.autoLogin}.enable` requires `${opts.autoLogin}.user` to be set
-        '';
-      }
-      {
-        assertion = cfg.defaultSession == null || lib.elem cfg.defaultSession cfg.sessionData.sessionNames;
-        message = ''
-          Default graphical session, ${toPretty cfg.defaultSession}, not found. Definitions:${lib.options.showDefs opts.defaultSession.definitionsWithLocations}.
-          Valid names for `${opts.defaultSession}` are:
-              ${lib.concatMapStringsSep "\n    " toPretty cfg.sessionData.sessionNames}
-        '';
-      }
-    ];
-
-    # Make xsessions and wayland sessions available in XDG_DATA_DIRS
-    # as some programs have behavior that depends on them being present
-    environment.sessionVariables.XDG_DATA_DIRS = lib.mkIf (cfg.sessionPackages != [ ]) [
-      "${cfg.sessionData.desktops}/share"
-    ];
-
-    services.displayManager.sessionData = {
-      desktops = installedSessions;
-      sessionNames = lib.concatMap (p: p.providedSessions) cfg.sessionPackages;
-      # We do not want to force users to set defaultSession when they have only single DE.
-      autologinSession =
-        if cfg.defaultSession != null then
-          cfg.defaultSession
-        else if cfg.sessionData.sessionNames != [ ] then
-          lib.head cfg.sessionData.sessionNames
-        else
-          null;
-    };
-  };
+  config = lib.mkMerge [
+    {
+      services.displayManager.sessionPackages = lib.mapAttrsToList mkSessionPackage cfg.sessions;
+    }
+    (lib.mkIf cfg.enable {
+      assertions = [
+        {
+          assertion = cfg.autoLogin.enable -> cfg.autoLogin.user != null;
+          message = ''
+            `${opts.autoLogin}.enable` requires `${opts.autoLogin}.user` to be set
+          '';
+        }
+        {
+          assertion = duplicateSessions == [ ];
+          message = ''
+            `${opts.sessions}` defines sessions that `${opts.sessionPackages}` already provides:
+                ${lib.concatMapStringsSep "\n    " toPretty duplicateSessions}
+            Use different attribute names for them.
+          '';
+        }
+        {
+          assertion = cfg.defaultSession == null || lib.elem cfg.defaultSession cfg.sessionData.sessionNames;
+          message = ''
+            Default graphical session, ${toPretty cfg.defaultSession}, not found. Definitions:${lib.options.showDefs opts.defaultSession.definitionsWithLocations}.
+            Valid names for `${opts.defaultSession}` are:
+                ${lib.concatMapStringsSep "\n    " toPretty cfg.sessionData.sessionNames}
+          '';
+        }
+      ];
+
+      # Make xsessions and wayland sessions available in XDG_DATA_DIRS
+      # as some programs have behavior that depends on them being present
+      environment.sessionVariables.XDG_DATA_DIRS = lib.mkIf (cfg.sessionPackages != [ ]) [
+        "${cfg.sessionData.desktops}/share"
+      ];
+
+      services.displayManager.sessionData = {
+        desktops = installedSessions;
+        sessionNames = lib.concatMap (p: p.providedSessions) cfg.sessionPackages;
+        # We do not want to force users to set defaultSession when they have only single DE.
+        autologinSession =
+          if cfg.defaultSession != null then
+            cfg.defaultSession
+          else if cfg.sessionData.sessionNames != [ ] then
+            lib.head cfg.sessionData.sessionNames
+          else
+            null;
+      };
+    })
+  ];
 }
diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index c0a66aec395a..b5e6579aae04 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -565,6 +565,7 @@ in
     imports = [ ./discourse.nix ];
     _module.args.package = pkgs.discourseAllPlugins;
   };
+  display-manager-sessions = runTest ./display-manager-sessions.nix;
   distccd = runTest ./distccd.nix;
   dnscache = runTest ./dnscache.nix;
   dnscrypt-proxy = runTestOn [ "x86_64-linux" ] ./dnscrypt-proxy.nix;
diff --git a/nixos/tests/display-manager-sessions.nix b/nixos/tests/display-manager-sessions.nix
new file mode 100644
index 000000000000..936a63bab007
--- /dev/null
+++ b/nixos/tests/display-manager-sessions.nix
@@ -0,0 +1,59 @@
+{ lib, ... }:
+let
+  mkNode =
+    type:
+    { pkgs, ... }:
+    {
+      imports = [ ./common/user-account.nix ];
+
+      services.displayManager = {
+        sddm.enable = true;
+        autoLogin = {
+          enable = true;
+          user = "alice";
+        };
+        defaultSession = "custom";
+        sessions.custom = {
+          inherit type;
+          command = "custom-session";
+          desktopNames = [
+            "Custom"
+            "Fallback"
+          ];
+        };
+      };
+
+      environment.systemPackages = [
+        (pkgs.writeShellScriptBin "custom-session" ''
+          echo "$XDG_SESSION_TYPE $XDG_CURRENT_DESKTOP" > /tmp/session
+          exec sleep infinity
+        '')
+      ];
+    };
+in
+{
+  name = "display-manager-sessions";
+  meta.maintainers = with lib.maintainers; [ ilkecan ];
+
+  nodes = {
+    wayland = {
+      imports = [ (mkNode "wayland") ];
+      services.displayManager.sddm.wayland.enable = true;
+    };
+
+    x11 = {
+      imports = [ (mkNode "x11") ];
+      services.xserver.enable = true;
+    };
+  };
+
+  testScript = ''
+    start_all()
+
+    for machine, session_type in [(wayland, "wayland"), (x11, "x11")]:
+        with subtest(f"Log in to a custom {session_type} session"):
+            machine.wait_until_succeeds(
+                f"grep -Fx '{session_type} Custom:Fallback' /tmp/session"
+            )
+  '';
+}
