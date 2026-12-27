From: "Tom Fitzhenry" <tom@tom-fitzhenry.me.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/dbus: add services.dbus.includeSystemPath option
Date: Sun, 27 Dec 2026 14:58:38 +0000
Message-ID: <608084.patch.c5b6f110840c@nixpkgs.nixlore.dev>
In-Reply-To: <608084@nixpkgs.nixlore.dev>
References: <608084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608084/commits/c5b6f110840ce195946369c44ff40dbc671be7c1
X-GitHub-Login: tomfitzhenry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

dbus reads system.path unconditionally, so any package in
environment.systemPackages that ships system-services/*.service can run
as root. This is unlike systemd.packages and services.udev.packages,
which are opt-in.

Step 1 of https://github.com/NixOS/nixpkgs/issues/592854

Assisted-by: Antigravity 1.5.29 (Gemini Neon)
---
 nixos/modules/services/system/dbus.nix | 42 ++++++++++++++++++--------
 nixos/tests/dbus-activation.nix        | 28 +++++++++++------
 nixos/tests/dbus-config.nix            | 15 ++++++++-
 3 files changed, 63 insertions(+), 22 deletions(-)

diff --git a/nixos/modules/services/system/dbus.nix b/nixos/modules/services/system/dbus.nix
index f0486fe55c6b..d3e4e2aad44e 100644
--- a/nixos/modules/services/system/dbus.nix
+++ b/nixos/modules/services/system/dbus.nix
@@ -24,15 +24,23 @@ let
     pathsToLink = dbusPathsToLink;
   };
 
+  serviceDir = if cfg.includeSystemPath then config.system.path else registeredPackages;
+
   # Only read system.path, so that files from packages that are both
   # installed and registered are read once.
   configDir = pkgs.makeDBusConf.override {
     inherit (cfg) apparmor;
     dbus = cfg.dbusPackage;
     suidHelper = "${config.security.wrapperDir}/dbus-daemon-launch-helper";
-    serviceDirectories = [ config.system.path ];
+    serviceDirectories = [ serviceDir ];
   };
 
+  # Session services still come from system.path via XDG_DATA_DIRS.
+  userRestartTriggers = [
+    configDir
+  ]
+  ++ lib.optional (!cfg.includeSystemPath) config.system.path;
+
   inherit (lib)
     mkOption
     mkEnableOption
@@ -115,6 +123,21 @@ in
         '';
       };
 
+      includeSystemPath = mkOption {
+        type = types.bool;
+        # Long term this should default to false, see
+        # https://github.com/NixOS/nixpkgs/issues/592854.
+        default = true;
+        description = ''
+          Whether dbus reads policies and system services from `system.path`
+          in addition to {option}`services.dbus.packages`, for backwards
+          compatibility. Services should be registered explicitly in
+          {option}`services.dbus.packages` instead. Disabling this prevents
+          packages in `system.path` from registering system dbus policies or
+          activatable root services implicitly.
+        '';
+      };
+
       apparmor = mkOption {
         type = types.enum [
           "enabled"
@@ -173,8 +196,7 @@ in
       system.checks = lib.mkIf cfg.enableConfigCheck [
         (pkgs.runCommand "check-dbus-config"
           {
-            inherit configDir;
-            systemPath = config.system.path;
+            inherit configDir serviceDir;
             nativeBuildInputs = [ pkgs.libxml2.bin ];
           }
           ''
@@ -187,9 +209,9 @@ in
               done
             }
 
-            check_path "$systemPath/etc/dbus-1/system.d"
-            check_path "$systemPath/share/dbus-1/system.d"
-            check_path "$systemPath/share/dbus-1/session.d"
+            check_path "$serviceDir/etc/dbus-1/system.d"
+            check_path "$serviceDir/share/dbus-1/system.d"
+            check_path "$serviceDir/share/dbus-1/session.d"
             check_path "$configDir"
 
             touch "$out"
@@ -260,9 +282,7 @@ in
         ];
         # Don't restart dbus-daemon. Bad things tend to happen if we do.
         reloadIfChanged = true;
-        restartTriggers = [
-          configDir
-        ];
+        restartTriggers = userRestartTriggers;
       };
 
     })
@@ -311,9 +331,7 @@ in
         ];
         # Don't restart dbus. Bad things tend to happen if we do.
         reloadIfChanged = true;
-        restartTriggers = [
-          configDir
-        ];
+        restartTriggers = userRestartTriggers;
       };
     })
 
diff --git a/nixos/tests/dbus-activation.nix b/nixos/tests/dbus-activation.nix
index 4db6f842f629..94d91d3318fe 100644
--- a/nixos/tests/dbus-activation.nix
+++ b/nixos/tests/dbus-activation.nix
@@ -37,8 +37,10 @@ let
       EOF
     '';
 
-  mkNode = implementation: {
-    services.dbus.implementation = implementation;
+  mkNode = implementation: includeSystemPath: {
+    services.dbus = {
+      inherit implementation includeSystemPath;
+    };
 
     users.users.alice = {
       isNormalUser = true;
@@ -59,8 +61,9 @@ in
   meta.maintainers = with lib.maintainers; [ rvdp ];
 
   nodes = {
-    dbus = mkNode "dbus";
-    broker = mkNode "broker";
+    dbus = mkNode "dbus" true;
+    broker = mkNode "broker" true;
+    brokerNoSystemPath = mkNode "broker" false;
   };
 
   testScript = ''
@@ -86,26 +89,33 @@ in
         )
         return f'"org.nixos.Test{name}"' in names
 
-    def check(machine, spec, name):
+    def check(machine, spec, name, system=True):
+        buses = ["system", "session"] if system else ["session"]
         with subtest(f"{machine.name}: services of the {spec} package"):
             machine.succeed(
                 f"/run/booted-system/specialisation/{spec}/bin/switch-to-configuration test"
             )
-            for bus in ["system", "session"]:
+            if not system:
+                assert not activatable(machine, "system", name), f"{name} activatable on system bus"
+            for bus in buses:
                 assert activatable(machine, bus, name), f"{name} not activatable on {bus} bus"
                 ping(machine, bus, name)
             machine.succeed("/run/booted-system/bin/switch-to-configuration test")
-            for bus in ["system", "session"]:
+            for bus in buses:
                 assert not activatable(machine, bus, name), (
                     f"{name} still activatable on {bus} bus after removal"
                 )
 
     start_all()
-    for machine in [dbus, broker]:
+    for machine, include_system_path in [
+        (dbus, True),
+        (broker, True),
+        (brokerNoSystemPath, False),
+    ]:
         machine.wait_for_unit("user@1000.service")
         # Otherwise the switch starts it with the new config.
         machine.succeed("systemctl --user -M alice@ start dbus.socket dbus.service")
-        check(machine, "installed", "Installed")
+        check(machine, "installed", "Installed", system=include_system_path)
         check(machine, "registered", "Registered")
   '';
 }
diff --git a/nixos/tests/dbus-config.nix b/nixos/tests/dbus-config.nix
index 12f8ce045a90..3fa6c18dcb22 100644
--- a/nixos/tests/dbus-config.nix
+++ b/nixos/tests/dbus-config.nix
@@ -3,7 +3,8 @@
   evalSystem,
 }:
 let
-  config =
+  evalConfig =
+    extra:
     (evalSystem (
       { lib, pkgs, ... }:
       let
@@ -23,6 +24,8 @@ let
         registered = mkServices "Registered";
       in
       {
+        imports = [ extra ];
+
         boot.loader.grub.enable = false;
         fileSystems."/" = {
           device = "nodev";
@@ -44,12 +47,17 @@ let
         ];
       }
     )).config;
+
+  config = evalConfig { };
+  noSystemPath = evalConfig { services.dbus.includeSystemPath = false; };
 in
 runCommand "dbus-config-test"
   {
     etc = config.environment.etc."dbus-1".source;
     systemPath = config.system.path;
     userProfile = config.environment.etc."profiles/per-user/alice".source;
+    noSystemPathEtc = noSystemPath.environment.etc."dbus-1".source;
+    noSystemPathSystemPath = noSystemPath.system.path;
   }
   ''
     fail() {
@@ -103,5 +111,10 @@ runCommand "dbus-config-test"
       fail "session service missing from the per-user profile"
     fi
 
+    # With includeSystemPath = false, dbus config does not read system.path.
+    if grep --quiet "$noSystemPathSystemPath" $noSystemPathEtc/system.conf $noSystemPathEtc/session.conf; then
+      fail "dbus config references system.path with includeSystemPath = false"
+    fi
+
     touch $out
   ''
