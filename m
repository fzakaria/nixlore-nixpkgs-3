From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/makima: init
Date: Mon, 21 Dec 2026 10:44:27 +0000
Message-ID: <605429.patch.82aa80b5d0b1@nixpkgs.nixlore.dev>
In-Reply-To: <605429@nixpkgs.nixlore.dev>
References: <605429@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605429/commits/82aa80b5d0b1605c55e787470fc224e8d5807b54
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: T3 Code (Claude Opus 5.5)
---
 .../manual/release-notes/rl-2705.section.md   |   2 +
 nixos/modules/module-list.nix                 |   1 +
 nixos/modules/services/hardware/makima.nix    | 207 ++++++++++++++++++
 nixos/tests/all-tests.nix                     |   1 +
 nixos/tests/makima.nix                        |  64 ++++++
 pkgs/by-name/ma/makima/package.nix            |   3 +
 6 files changed, 278 insertions(+)
 create mode 100644 nixos/modules/services/hardware/makima.nix
 create mode 100644 nixos/tests/makima.nix

diff --git a/nixos/doc/manual/release-notes/rl-2705.section.md b/nixos/doc/manual/release-notes/rl-2705.section.md
index f5dfe90c7fbb..9c0a59d2537f 100644
--- a/nixos/doc/manual/release-notes/rl-2705.section.md
+++ b/nixos/doc/manual/release-notes/rl-2705.section.md
@@ -16,6 +16,8 @@
 
 - [RPCS3](https://rpcs3.net), a PlayStation 3 emulator and debugger. Available as [programs.rpcs3](#opt-programs.rpcs3.enable). It also raises the hard `memlock` limit so RPCS3 can lock the 2 GiB it requests on startup.
 
+- [makima](https://github.com/cyber-sushi/makima), a daemon to remap keyboards, mice, controllers and tablets. Available as [services.makima](#opt-services.makima.enable).
+
 ## Backward Incompatibilities {#sec-release-27.05-incompatibilities}
 
 <!-- To avoid merge conflicts, consider adding your item at an arbitrary place in the list instead. -->
diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index f94da27e010a..611217e361c6 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -737,6 +737,7 @@
   ./services/hardware/libinput.nix
   ./services/hardware/lirc.nix
   ./services/hardware/logiops.nix
+  ./services/hardware/makima.nix
   ./services/hardware/monado.nix
   ./services/hardware/nvidia-container-toolkit
   ./services/hardware/nvidia-optimus.nix
diff --git a/nixos/modules/services/hardware/makima.nix b/nixos/modules/services/hardware/makima.nix
new file mode 100644
index 000000000000..9f9a52edfdd0
--- /dev/null
+++ b/nixos/modules/services/hardware/makima.nix
@@ -0,0 +1,207 @@
+{
+  config,
+  lib,
+  pkgs,
+  ...
+}:
+
+let
+  cfg = config.services.makima;
+
+  settingsFormat = pkgs.formats.toml { };
+
+  settingValue =
+    with lib.types;
+    coercedTo (oneOf [
+      bool
+      int
+      float
+    ]) (value: if lib.isBool value then lib.boolToString value else toString value) str;
+
+  deviceModule = lib.types.submodule {
+    freeformType = settingsFormat.type;
+
+    options = {
+      remap = lib.mkOption {
+        type = with lib.types; attrsOf (listOf str);
+        default = { };
+        example = {
+          KEY_CAPSLOCK = [ "KEY_ESC" ];
+          "KEY_LEFTSHIFT-KEY_UP" = [
+            "KEY_LEFTSHIFT"
+            "KEY_PAGEUP"
+          ];
+        };
+        description = ''
+          Keys or key combinations to remap to other keys or key sequences.
+        '';
+      };
+
+      commands = lib.mkOption {
+        type = with lib.types; attrsOf (listOf str);
+        default = { };
+        example = {
+          "KEY_LEFTMETA-KEY_P" = [ "notify-send makima" ];
+        };
+        description = ''
+          Keys or key combinations to bind to shell commands.  The commands
+          run as {option}`services.makima.user` in its systemd user manager.
+        '';
+      };
+
+      movements = lib.mkOption {
+        type = with lib.types; attrsOf str;
+        default = { };
+        example = {
+          "KEY_LEFTSHIFT-KEY_W" = "CURSOR_UP";
+        };
+        description = ''
+          Keys or key combinations to bind to cursor movements or scrolling.
+        '';
+      };
+
+      settings = lib.mkOption {
+        type = lib.types.attrsOf settingValue;
+        default = { };
+        example = {
+          GRAB_DEVICE = true;
+          CURSOR_SPEED = 10;
+        };
+        description = ''
+          Settings for the device.  Makima expects every value to be a
+          string, so booleans and numbers are converted to strings.
+        '';
+      };
+    };
+  };
+
+  configDir = pkgs.linkFarm "makima-config" (
+    lib.mapAttrs' (
+      name: device:
+      lib.nameValuePair "${lib.replaceStrings [ "/" ] [ "" ] name}.toml" (
+        settingsFormat.generate (lib.strings.sanitizeDerivationName "${name}.toml") device
+      )
+    ) cfg.devices
+  );
+in
+{
+  options.services.makima = {
+    enable = lib.mkEnableOption "makima, a daemon to remap keyboards, mice, controllers and tablets";
+
+    package = lib.mkPackageOption pkgs "makima" { };
+
+    user = lib.mkOption {
+      type = lib.types.str;
+      example = "alice";
+      description = ''
+        User to run makima as.  At startup, makima copies the environment of
+        this user's systemd user manager, and it exits if that environment
+        has neither `XDG_SESSION_TYPE` nor `WAYLAND_DISPLAY`.  The user's
+        graphical session therefore has to export its variables to the user
+        manager, for example with
+        `dbus-update-activation-environment --systemd`, and the service
+        restarts every few seconds until it does.  Application-specific
+        bindings on Wayland also need `XDG_CURRENT_DESKTOP`.
+
+        On a machine without a graphical session, setting
+        `systemd.services.makima.environment.XDG_SESSION_TYPE` to `"tty"`
+        lets makima start without one.  makima then keeps that value when
+        a graphical session starts later, so application-specific bindings
+        stay off.
+
+        The service gets access to input devices and {file}`/dev/uinput`
+        through the `input` and `uinput` groups, so the user does not need to
+        be a member of them.
+      '';
+    };
+
+    devices = lib.mkOption {
+      type = lib.types.attrsOf deviceModule;
+      default = { };
+      example = lib.literalExpression ''
+        {
+          "AT Translated Set 2 keyboard" = {
+            remap.KEY_CAPSLOCK = [ "KEY_ESC" ];
+            commands."KEY_LEFTMETA-KEY_P" = [ "notify-send makima" ];
+          };
+          "AT Translated Set 2 keyboard::firefox" = {
+            remap.KEY_F1 = [ "KEY_LEFTCTRL" "KEY_T" ];
+          };
+        }
+      '';
+      description = ''
+        Configuration files for makima, one per device.  The attribute name
+        is the name of the device as reported by `evtest`, optionally followed
+        by `::<window class>` for application-specific bindings and `::<n>`
+        for layout number `n`.  Any `/` in the name is removed, as makima does
+        when it matches device names.
+
+        If no devices are set, makima reads its configuration from
+        {file}`~/.config/makima` in the home directory of
+        {option}`services.makima.user`, and has to be restarted after that
+        configuration changes.
+
+        See the [upstream documentation](https://github.com/cyber-sushi/makima#configuration)
+        for the available bindings and settings.
+      '';
+    };
+  };
+
+  config = lib.mkIf cfg.enable {
+    hardware.uinput.enable = true;
+
+    systemd.services.makima = {
+      description = "Makima remapping daemon";
+      documentation = [ "https://github.com/cyber-sushi/makima" ];
+      wantedBy = [ "multi-user.target" ];
+
+      # Makima runs `sh -c` before it copies the user manager's PATH
+      path = [ pkgs.bash ];
+
+      environment.MAKIMA_CONFIG = lib.mkIf (cfg.devices != { }) "${configDir}";
+
+      serviceConfig = {
+        ExecStart = lib.getExe cfg.package;
+        User = cfg.user;
+        SupplementaryGroups = [
+          config.users.groups.input.name
+          config.users.groups.uinput.name
+        ];
+        Restart = "always";
+        RestartSec = 3;
+
+        # Hardening
+        CapabilityBoundingSet = "";
+        DeviceAllow = [
+          "char-input rw"
+          "/dev/uinput rw"
+        ];
+        DevicePolicy = "closed";
+        LockPersonality = true;
+        MemoryDenyWriteExecute = true;
+        NoNewPrivileges = true;
+        ProtectClock = true;
+        ProtectControlGroups = true;
+        ProtectHostname = true;
+        ProtectKernelLogs = true;
+        ProtectKernelModules = true;
+        ProtectKernelTunables = true;
+        RestrictAddressFamilies = [
+          "AF_NETLINK"
+          "AF_UNIX"
+        ];
+        RestrictNamespaces = true;
+        RestrictRealtime = true;
+        RestrictSUIDSGID = true;
+        SystemCallArchitectures = "native";
+        SystemCallFilter = [
+          "@system-service"
+          "~@privileged"
+        ];
+        UMask = "0077";
+      };
+    };
+  };
+
+  meta.maintainers = with lib.maintainers; [ yiyu ];
+}
diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index bc3348b0be30..6a5529b9c9a4 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -1105,6 +1105,7 @@ in
   mailhog = runTest ./mailhog.nix;
   mailman = runTest ./mailman.nix;
   mailpit = runTest ./mailpit.nix;
+  makima = runTest ./makima.nix;
   man = runTest ./man.nix;
   mariadb-galera = handleTest ./mysql/mariadb-galera.nix { };
   marytts = runTest ./marytts.nix;
diff --git a/nixos/tests/makima.nix b/nixos/tests/makima.nix
new file mode 100644
index 000000000000..e1ddb9472388
--- /dev/null
+++ b/nixos/tests/makima.nix
@@ -0,0 +1,64 @@
+{ lib, pkgs, ... }:
+
+let
+  readyFile = "/tmp/reader-ready";
+  resultFile = "/tmp/reader-result";
+  commandFile = "/tmp/makima-command";
+
+  reader = pkgs.writeShellScript "makima-test-reader" ''
+    touch ${readyFile}
+    read -r -N "$1" chars
+    printf '%s' "$chars" > ${resultFile}.tmp
+    mv ${resultFile}.tmp ${resultFile}
+  '';
+
+  keyboard = {
+    remap.KEY_A = [ "KEY_B" ];
+    commands.KEY_F12 = [ "touch ${commandFile}" ];
+  };
+in
+{
+  name = "makima";
+
+  meta.maintainers = with lib.maintainers; [ yiyu ];
+
+  nodes.machine = {
+    users.users.alice = {
+      isNormalUser = true;
+      linger = true;
+    };
+
+    services.makima = {
+      enable = true;
+      user = "alice";
+      # Whichever keyboard QEMU sends the keys to
+      devices = lib.genAttrs [
+        "AT Translated Set 2 keyboard"
+        "QEMU QEMU USB Keyboard"
+        "QEMU Virtio Keyboard"
+      ] (_: keyboard);
+    };
+  };
+
+  testScript = ''
+    machine.wait_for_unit("user@1000.service")
+
+    with subtest("makima waits for the session environment"):
+        machine.wait_until_succeeds("journalctl -u makima.service | grep 'Exiting Makima'")
+        machine.systemctl("set-environment XDG_SESSION_TYPE=tty", "alice")
+        machine.wait_until_succeeds("grep 'Makima Virtual Keyboard' /proc/bus/input/devices")
+
+    with subtest("makima remaps keys"):
+        machine.succeed("openvt -sw -- ${reader} 2 >&2 &")
+        machine.wait_for_file("${readyFile}")
+        machine.send_key("a")
+        machine.send_key("c")
+        machine.wait_for_file("${resultFile}")
+        machine.succeed("[ \"$(cat ${resultFile})\" = bc ]")
+
+    with subtest("makima runs commands as the user"):
+        machine.send_key("f12")
+        machine.wait_for_file("${commandFile}")
+        machine.succeed("[ \"$(stat -c %U ${commandFile})\" = alice ]")
+  '';
+}
diff --git a/pkgs/by-name/ma/makima/package.nix b/pkgs/by-name/ma/makima/package.nix
index 2434ab0a73d9..65068c5d19d7 100644
--- a/pkgs/by-name/ma/makima/package.nix
+++ b/pkgs/by-name/ma/makima/package.nix
@@ -4,6 +4,7 @@
   fetchFromGitHub,
   pkg-config,
   udev,
+  nixosTests,
 }:
 
 rustPlatform.buildRustPackage (finalAttrs: {
@@ -22,6 +23,8 @@ rustPlatform.buildRustPackage (finalAttrs: {
   nativeBuildInputs = [ pkg-config ];
   buildInputs = [ udev ];
 
+  passthru.tests.nixos = nixosTests.makima;
+
   meta = {
     description = "Linux daemon to remap and create macros for keyboards, mice and controllers";
     homepage = "https://github.com/cyber-sushi/makima";
