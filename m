From: "Travis Athougies" <iammisc@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 17/80] Start work removing systemd
Date: Thu, 23 May 2019 20:54:26 +0000
Message-ID: <61972.patch.495e0e3c9898@nixpkgs.nixlore.dev>
In-Reply-To: <61972@nixpkgs.nixlore.dev>
References: <61972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61972/commits/495e0e3c98983f44ff4bec521a3d1c4540c2d879
X-GitHub-Login: tathougies
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/default.nix                               |  2 +-
 lib/trivial.nix                               |  3 ++
 nixos/modules/module-list.nix                 |  1 +
 nixos/modules/security/pam.nix                |  2 +-
 nixos/modules/services/hardware/udev.nix      | 20 +++++++++--
 nixos/modules/services/system/dbus.nix        | 35 ++++++++++++++++---
 .../services/x11/display-managers/default.nix |  2 +-
 nixos/modules/system/activation/top-level.nix |  8 +++++
 nixos/modules/system/boot/runit.nix           | 24 +++++++++++++
 nixos/modules/system/boot/stage-2.nix         |  2 +-
 nixos/modules/system/boot/systemd.nix         |  8 ++++-
 nixos/modules/system/boot/udev.nix            | 12 +++++++
 pkgs/development/libraries/dbus/default.nix   | 13 ++++---
 pkgs/development/libraries/nspr/default.nix   |  1 -
 14 files changed, 114 insertions(+), 19 deletions(-)
 create mode 100644 nixos/modules/system/boot/runit.nix
 create mode 100644 nixos/modules/system/boot/udev.nix

diff --git a/lib/default.nix b/lib/default.nix
index d7a05fec8338..d5bdb21db4a8 100644
--- a/lib/default.nix
+++ b/lib/default.nix
@@ -60,7 +60,7 @@ let
     inherit (trivial) id const concat or and bitAnd bitOr bitXor bitNot
       boolToString mergeAttrs flip mapNullable inNixShell min max
       importJSON warn info nixpkgsVersion version mod compare
-      splitByAndCompare functionArgs setFunctionArgs isFunction;
+      splitByAndCompare functionArgs setFunctionArgs isFunction xor;
     inherit (fixedPoints) fix fix' extends composeExtensions
       makeExtensible makeExtensibleWithCustomName;
     inherit (attrsets) attrByPath hasAttrByPath setAttrByPath
diff --git a/lib/trivial.nix b/lib/trivial.nix
index 938df6ced476..d8708479548b 100644
--- a/lib/trivial.nix
+++ b/lib/trivial.nix
@@ -49,6 +49,9 @@ rec {
     or (import ./zip-int-bits.nix
         (a: b: if a!=b then 1 else 0));
 
+  /* boolean xor */
+  xor = a: b: (a || b) && (!(a && b));
+
   /* bitwise “not” */
   bitNot = builtins.sub (-1);
 
diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index fb6b4262568e..cb4d23dca0cd 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -791,6 +791,7 @@
   ./system/boot/stage-2.nix
   ./system/boot/systemd.nix
   ./system/boot/systemd-nspawn.nix
+  ./system/boot/runit.nix
   ./system/boot/timesyncd.nix
   ./system/boot/tmp.nix
   ./system/etc/etc.nix
diff --git a/nixos/modules/security/pam.nix b/nixos/modules/security/pam.nix
index 926c6d77d3bb..af305e74d50c 100644
--- a/nixos/modules/security/pam.nix
+++ b/nixos/modules/security/pam.nix
@@ -375,7 +375,7 @@ let
               "session optional ${pam_krb5}/lib/security/pam_krb5.so"}
           ${optionalString cfg.otpwAuth
               "session optional ${pkgs.otpw}/lib/security/pam_otpw.so"}
-          ${optionalString cfg.startSession
+          ${optionalString (cfg.startSession && config.systemd.enable)
               "session optional ${pkgs.systemd}/lib/security/pam_systemd.so"}
           ${optionalString cfg.forwardXAuth
               "session optional pam_xauth.so xauthpath=${pkgs.xorg.xauth}/bin/xauth systemuser=99"}
diff --git a/nixos/modules/services/hardware/udev.nix b/nixos/modules/services/hardware/udev.nix
index 0266286aaacf..f768c3d828df 100644
--- a/nixos/modules/services/hardware/udev.nix
+++ b/nixos/modules/services/hardware/udev.nix
@@ -4,10 +4,10 @@ with lib;
 
 let
 
-  udev = config.systemd.package;
-
   cfg = config.services.udev;
 
+  udev = cfg.package;
+
   extraUdevRules = pkgs.writeTextFile {
     name = "extra-udev-rules";
     text = cfg.extraRules;
@@ -180,6 +180,17 @@ in
 
     services.udev = {
 
+      package = mkOption {
+        type = types.nullOr types.package;
+        description = "Default udev package to use";
+      };
+
+      enable = mkOption {
+        type = types.bool;
+        default = true;
+        description = "Whether or not to enable udev";
+      };
+
       packages = mkOption {
         type = types.listOf types.path;
         default = [];
@@ -274,7 +285,10 @@ in
 
   ###### implementation
 
-  config = mkIf (!config.boot.isContainer) {
+
+  config = mkIf (config.services.udev.enable && !config.boot.isContainer) {
+
+    services.udev.package = mkIf config.systemd.enable config.systemd.package;
 
     services.udev.extraRules = nixosRules;
 
diff --git a/nixos/modules/services/system/dbus.nix b/nixos/modules/services/system/dbus.nix
index e04580218442..202ed4091efd 100644
--- a/nixos/modules/services/system/dbus.nix
+++ b/nixos/modules/services/system/dbus.nix
@@ -35,6 +35,25 @@ in
         '';
       };
 
+      forceSystemd = mkOption {
+        type = types.bool;
+        default = false;
+        description = ''
+          If NixOS is using another init system, then D-Bus will be
+          built without systemd support. Set this to true if you want
+          to include it anyway.
+        '';
+      };
+
+      package = mkOption {
+        type = types.bool;
+        default = pkgs.dbus;
+        defaultText = "pkgs.dbus";
+        description = ''
+          Which D-Bus package to use
+        '';
+      };
+
       packages = mkOption {
         type = types.listOf types.path;
         default = [ ];
@@ -62,9 +81,10 @@ in
 
   ###### implementation
 
-  config = mkIf cfg.enable {
+  config = let dbus = config.services.dbus.package;
+  in mkIf cfg.enable {
 
-    environment.systemPackages = [ pkgs.dbus.daemon pkgs.dbus ];
+    environment.systemPackages = [ dbus.daemon dbus ];
 
     environment.etc = singleton
       { source = configDir;
@@ -80,10 +100,10 @@ in
 
     users.groups.messagebus.gid = config.ids.gids.messagebus;
 
-    systemd.packages = [ pkgs.dbus.daemon ];
+    systemd.packages = [ dbus.daemon ];
 
     security.wrappers.dbus-daemon-launch-helper = {
-      source = "${pkgs.dbus.daemon}/libexec/dbus-daemon-launch-helper";
+      source = "${dbus.daemon}/libexec/dbus-daemon-launch-helper";
       owner = "root";
       group = "messagebus";
       setuid = true;
@@ -91,8 +111,13 @@ in
       permissions = "u+rx,g+rx,o-rx";
     };
 
+    services.dbus.package =
+      if config.systemd.enable || config.services.dbus.forceSystemd
+      then pkgs.dbus
+      else pkgs.dbus.override { systemdSupport = false; };
+
     services.dbus.packages = [
-      pkgs.dbus.out
+      dbus.out
       config.system.path
     ];
 
diff --git a/nixos/modules/services/x11/display-managers/default.nix b/nixos/modules/services/x11/display-managers/default.nix
index 26b79730dd38..f89cae3e8d95 100644
--- a/nixos/modules/services/x11/display-managers/default.nix
+++ b/nixos/modules/services/x11/display-managers/default.nix
@@ -48,7 +48,7 @@ let
 
       ${optionalString cfg.startDbusSession ''
         if test -z "$DBUS_SESSION_BUS_ADDRESS"; then
-          exec ${pkgs.dbus.dbus-launch} --exit-with-session "$0" "$@"
+          exec ${config.services.dbus.package.dbus-launch} --exit-with-session "$0" "$@"
         fi
       ''}
 
diff --git a/nixos/modules/system/activation/top-level.nix b/nixos/modules/system/activation/top-level.nix
index a560af5ce96d..c431e6e09507 100644
--- a/nixos/modules/system/activation/top-level.nix
+++ b/nixos/modules/system/activation/top-level.nix
@@ -266,6 +266,14 @@ in
 
   config = {
 
+    assertions = [
+       { assertion = lib.xor config.systemd.enable config.runit.enable;
+         message = "At least one and only one init system must be enabled for boot"; }
+    ];
+
+    warnings = optional (!config.services.udev.enable)
+      "Without any hotplug system, some devices may not be recognized";
+
     system.extraSystemBuilderCmds =
       optionalString
         config.system.copySystemConfiguration
diff --git a/nixos/modules/system/boot/runit.nix b/nixos/modules/system/boot/runit.nix
new file mode 100644
index 000000000000..e86fc7c60fad
--- /dev/null
+++ b/nixos/modules/system/boot/runit.nix
@@ -0,0 +1,24 @@
+{ config, pkgs, stdenv, lib, ... }:
+
+with lib;
+{
+
+  options = {
+    runit.enable = mkOption {
+      type = types.bool;
+      default = false;
+      description = "Whether to enable the runit init system.";
+    };
+
+    runit.package = mkOption {
+      type = types.package;
+      default = pkgs.runit;
+      description = "Runit package.";
+    };
+  };
+
+  config = mkIf config.runit.enable {
+    environment.systemPackages = [ config.runit.package ];
+  };
+
+}
diff --git a/nixos/modules/system/boot/stage-2.nix b/nixos/modules/system/boot/stage-2.nix
index 55e6b19c67fd..acd9992753e4 100644
--- a/nixos/modules/system/boot/stage-2.nix
+++ b/nixos/modules/system/boot/stage-2.nix
@@ -37,7 +37,7 @@ in
         example = "rm -f /var/log/messages";
         type = types.lines;
         description = ''
-          Shell commands to be executed just before systemd is started.
+          Shell commands to be executed just before the init system is started.
         '';
       };
 
diff --git a/nixos/modules/system/boot/systemd.nix b/nixos/modules/system/boot/systemd.nix
index 7e027a347c61..0a60f33b2cb4 100644
--- a/nixos/modules/system/boot/systemd.nix
+++ b/nixos/modules/system/boot/systemd.nix
@@ -403,6 +403,12 @@ in
 
   options = {
 
+    systemd.enable = mkOption {
+      default = true;
+      type = types.bool;
+      description = "Whether to use systemd as the init system. This is a good default";
+    };
+
     systemd.package = mkOption {
       default = pkgs.systemd;
       defaultText = "pkgs.systemd";
@@ -715,7 +721,7 @@ in
 
   ###### implementation
 
-  config = {
+  config = mkIf config.systemd.enable {
 
     warnings = concatLists (mapAttrsToList (name: service:
       optional (service.serviceConfig.Type or "" == "oneshot" && service.serviceConfig.Restart or "no" != "no")
diff --git a/nixos/modules/system/boot/udev.nix b/nixos/modules/system/boot/udev.nix
new file mode 100644
index 000000000000..e97c7be08368
--- /dev/null
+++ b/nixos/modules/system/boot/udev.nix
@@ -0,0 +1,12 @@
+{ config, stdenv, ... }:
+
+{
+  config = with stdenv.lib; {
+    udev = {
+      package = {
+        type = types.package;
+        
+      };
+    };
+  };
+}
diff --git a/pkgs/development/libraries/dbus/default.nix b/pkgs/development/libraries/dbus/default.nix
index 3ca2bdd9abef..d771fed6feaa 100644
--- a/pkgs/development/libraries/dbus/default.nix
+++ b/pkgs/development/libraries/dbus/default.nix
@@ -1,5 +1,6 @@
 { stdenv, lib, fetchurl, pkgconfig, expat, systemd
-, libX11 ? null, libICE ? null, libSM ? null, x11Support ? (stdenv.isLinux || stdenv.isDarwin) }:
+, libX11 ? null, libICE ? null, libSM ? null, x11Support ? (stdenv.isLinux || stdenv.isDarwin)
+, systemdSupport ? stdenv.isLinux }:
 
 assert x11Support -> libX11 != null
                   && libICE != null
@@ -37,7 +38,7 @@ self = stdenv.mkDerivation {
 
     nativeBuildInputs = [ pkgconfig ];
     propagatedBuildInputs = [ expat ];
-    buildInputs = lib.optional stdenv.isLinux systemd
+    buildInputs = lib.optional systemdSupport systemd
       ++ lib.optionals x11Support [ libX11 libICE libSM ];
     # ToDo: optional selinux?
 
@@ -47,12 +48,14 @@ self = stdenv.mkDerivation {
       "--with-session-socket-dir=/tmp"
       "--with-system-pid-file=/run/dbus/pid"
       "--with-system-socket=/run/dbus/system_bus_socket"
-      "--with-systemdsystemunitdir=$(out)/etc/systemd/system"
-      "--with-systemduserunitdir=$(out)/etc/systemd/user"
       "--enable-user-session"
       "--datadir=/etc"
       "--libexecdir=$(out)/libexec"
-    ] ++ lib.optional (!x11Support) "--without-x";
+    ] ++ lib.optional (!x11Support) "--without-x"
+      ++ lib.optionals systemdSupport [
+           "--with-systemdsystemunitdir=$(out)/etc/systemd/system"
+           "--with-systemduserunitdir=$(out)/etc/systemd/user"
+         ];
 
     # Enable X11 autolaunch support in libdbus. This doesn't actually depend on X11
     # (it just execs dbus-launch in dbus.tools), contrary to what the configure script demands.
diff --git a/pkgs/development/libraries/nspr/default.nix b/pkgs/development/libraries/nspr/default.nix
index 8b94725a5c50..b452de8df5dd 100644
--- a/pkgs/development/libraries/nspr/default.nix
+++ b/pkgs/development/libraries/nspr/default.nix
@@ -23,7 +23,6 @@ stdenv.mkDerivation {
   '';
 
   preAutoreconf = ''
-    ls
     cd nspr
   '';
 
