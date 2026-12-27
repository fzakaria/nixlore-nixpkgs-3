From: =?utf-8?q?=C4=B0lkecan_Bozdo=C4=9Fan?= <ilkecan@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] nixos/displayManager: add waylandSessions option
Date: Sun, 27 Dec 2026 20:12:44 +0000
Message-ID: <608200.patch.b0d3085cf50d@nixpkgs.nixlore.dev>
In-Reply-To: <608200@nixpkgs.nixlore.dev>
References: <608200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608200/commits/b0d3085cf50d5f65d97ff7c76295f2bd4b9b63f0
X-GitHub-Login: ilkecan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adding a Wayland session with a custom command required a package that
contains a desktop entry and sets `passthru.providedSessions`. The new
option generates that package from the keys of the desktop entry.

Closes: #454644
---
 .../manual/release-notes/rl-2705.section.md   |   2 +
 .../services/display-managers/default.nix     | 179 ++++++++++++++----
 nixos/tests/all-tests.nix                     |   1 +
 .../display-manager-wayland-sessions.nix      |  42 ++++
 4 files changed, 187 insertions(+), 37 deletions(-)
 create mode 100644 nixos/tests/display-manager-wayland-sessions.nix

diff --git a/nixos/doc/manual/release-notes/rl-2705.section.md b/nixos/doc/manual/release-notes/rl-2705.section.md
index 2cc28dc13ace..60502c8b47ff 100644
--- a/nixos/doc/manual/release-notes/rl-2705.section.md
+++ b/nixos/doc/manual/release-notes/rl-2705.section.md
@@ -132,6 +132,8 @@
 
 - `services.hister` was renamed to `services.nogon`, existing data at `/var/lib/hister` should continue working till nixos 27.11.
 
+- [](#opt-services.displayManager.waylandSessions) adds Wayland login sessions from desktop entry keys such as `Name` and `Exec`, without a package that provides the session file.
+
 - GARM can be configured declaratively with [services.garm.provision](#opt-services.garm.provision.enable), which applies its admin user, credentials, repositories, pools and scale sets with [garm-reconcile](https://github.com/katexochen/garm-reconcile).
 
 - The new option {option}`boot.loader.limine.installDeviceTree` passes the devicetree blob set by {option}`hardware.deviceTree.name` to Linux, like {option}`boot.loader.systemd-boot.installDeviceTree`.
diff --git a/nixos/modules/services/display-managers/default.nix b/nixos/modules/services/display-managers/default.nix
index 20261704b488..a5e17c5f3182 100644
--- a/nixos/modules/services/display-managers/default.nix
+++ b/nixos/modules/services/display-managers/default.nix
@@ -40,6 +40,23 @@ let
           fi
         '') cfg.sessionPackages}
       '';
+
+  mkSessionPackage =
+    id: session:
+    pkgs.writeTextFile {
+      name = "${id}-session";
+      destination = "/share/wayland-sessions/${id}.desktop";
+      text = lib.generators.toINI { } {
+        "Desktop Entry" = lib.mapAttrs (
+          _: value: if lib.isList value then lib.concatStringsSep ";" value else value
+        ) (lib.filterAttrs (_: value: value != [ ]) session);
+      };
+      passthru.providedSessions = [ id ];
+    };
+
+  duplicateSessions = lib.filter (id: lib.count (name: name == id) cfg.sessionData.sessionNames > 1) (
+    lib.attrNames cfg.waylandSessions
+  );
 in
 {
   options = {
@@ -117,6 +134,81 @@ in
         '';
       };
 
+      waylandSessions = lib.mkOption {
+        type = lib.types.attrsOf (
+          lib.types.submodule (
+            { name, ... }:
+            {
+              freeformType =
+                with lib.types;
+                attrsOf (oneOf [
+                  bool
+                  number
+                  singleLineStr
+                  (listOf singleLineStr)
+                ]);
+
+              options = {
+                Name = lib.mkOption {
+                  type = lib.types.singleLineStr;
+                  default = name;
+                  defaultText = lib.literalMD "the attribute name";
+                  example = "Firefox kiosk";
+                  description = "Name of the session shown by the display manager.";
+                };
+
+                Exec = lib.mkOption {
+                  type = lib.types.singleLineStr;
+                  example = "cage -- firefox --kiosk";
+                  description = ''
+                    Command that starts the session.
+
+                    Some display managers run the command in a shell, while others only split it into arguments.
+                    To use shell syntax, set this option to the path of a script.
+                  '';
+                };
+
+                DesktopNames = lib.mkOption {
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
+              };
+
+              config = {
+                Type = lib.mkDefault "Application";
+              };
+            }
+          )
+        );
+        default = { };
+        example = {
+          kiosk = {
+            Name = "Firefox kiosk";
+            Exec = "cage -- firefox --kiosk";
+          };
+        };
+        description = ''
+          Wayland sessions to offer in the display manager.
+          The attribute name identifies the session in options such as {option}`${opts.defaultSession}`.
+
+          Each session accepts any key of the [Desktop Entry Specification](https://specifications.freedesktop.org/desktop-entry/latest/recognized-keys.html), as well as custom keys such as `X-GDM-SessionRegisters`.
+
+          To add a session file that a package already provides, use {option}`${opts.sessionPackages}`.
+          To add an X11 session, use {option}`services.xserver.displayManager.session`.
+        '';
+      };
+
       sessionData = lib.mkOption {
         description = "Data exported for display managers’ convenience";
         internal = true;
@@ -184,41 +276,54 @@ in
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
+      services.displayManager.sessionPackages = lib.mapAttrsToList mkSessionPackage cfg.waylandSessions;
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
+            `${opts.waylandSessions}` defines sessions that `${opts.sessionPackages}` already provides:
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
index c0a66aec395a..afa5f3f25878 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -565,6 +565,7 @@ in
     imports = [ ./discourse.nix ];
     _module.args.package = pkgs.discourseAllPlugins;
   };
+  display-manager-wayland-sessions = runTest ./display-manager-wayland-sessions.nix;
   distccd = runTest ./distccd.nix;
   dnscache = runTest ./dnscache.nix;
   dnscrypt-proxy = runTestOn [ "x86_64-linux" ] ./dnscrypt-proxy.nix;
diff --git a/nixos/tests/display-manager-wayland-sessions.nix b/nixos/tests/display-manager-wayland-sessions.nix
new file mode 100644
index 000000000000..2ee9f64310ad
--- /dev/null
+++ b/nixos/tests/display-manager-wayland-sessions.nix
@@ -0,0 +1,42 @@
+{ lib, ... }:
+{
+  name = "display-manager-wayland-sessions";
+  meta.maintainers = with lib.maintainers; [ ilkecan ];
+
+  nodes.machine =
+    { pkgs, ... }:
+    {
+      imports = [ ./common/user-account.nix ];
+
+      services.displayManager = {
+        sddm = {
+          enable = true;
+          wayland.enable = true;
+        };
+        autoLogin = {
+          enable = true;
+          user = "alice";
+        };
+        defaultSession = "custom";
+        waylandSessions.custom = {
+          Exec = "custom-session";
+          DesktopNames = [
+            "Custom"
+            "Fallback"
+          ];
+          X-SDDM-Env = "CUSTOM_VARIABLE=value";
+        };
+      };
+
+      environment.systemPackages = [
+        (pkgs.writeShellScriptBin "custom-session" ''
+          echo "$XDG_SESSION_TYPE $XDG_CURRENT_DESKTOP $CUSTOM_VARIABLE" > /tmp/session
+          exec sleep infinity
+        '')
+      ];
+    };
+
+  testScript = ''
+    machine.wait_until_succeeds("grep -Fx 'wayland Custom:Fallback value' /tmp/session")
+  '';
+}
