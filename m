From: =?utf-8?q?=E9=AA=91=E5=A3=AB=E5=A7=AC?= <2067834160@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/rustdesk: init module
Date: Sun, 06 Dec 2026 11:43:40 +0000
Message-ID: <598289.patch.0cd95b2922e1@nixpkgs.nixlore.dev>
In-Reply-To: <598289@nixpkgs.nixlore.dev>
References: <598289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598289/commits/0cd95b2922e14a956561ef943ce47f1b89245f25
X-GitHub-Login: knightfemale
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../manual/release-notes/rl-2705.section.md   |   2 +
 nixos/modules/module-list.nix                 |   1 +
 nixos/modules/programs/rustdesk.nix           | 124 ++++++++++++++++++
 nixos/tests/all-tests.nix                     |   1 +
 nixos/tests/rustdesk.nix                      |  28 ++++
 pkgs/by-name/ru/rustdesk-flutter/package.nix  |   8 +-
 6 files changed, 163 insertions(+), 1 deletion(-)
 create mode 100644 nixos/modules/programs/rustdesk.nix
 create mode 100644 nixos/tests/rustdesk.nix

diff --git a/nixos/doc/manual/release-notes/rl-2705.section.md b/nixos/doc/manual/release-notes/rl-2705.section.md
index 1bb7f22e75ae..b79686f75b33 100644
--- a/nixos/doc/manual/release-notes/rl-2705.section.md
+++ b/nixos/doc/manual/release-notes/rl-2705.section.md
@@ -10,6 +10,8 @@
 
 <!-- To avoid merge conflicts, consider adding your item at an arbitrary place in the list instead. -->
 
+- [RustDesk](https://rustdesk.com), a remote desktop host, including the root service needed for unattended access. Available as [programs.rustdesk](#opt-programs.rustdesk.enable).
+
 - [playit.gg](https://playit.gg), a tunnel service that exposes local game servers on the internet without port forwarding. Available as [services.playit](#opt-services.playit.enable).
 
 - [Cloud Foundry CLI](https://github.com/cloudfoundry/cli), the command line client for Cloud Foundry, with declarative plugin management. Available as [programs.cloudfoundry-cli](#opt-programs.cloudfoundry-cli.enable).
diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 3d8731749ef2..9f7ab20ad192 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -327,6 +327,7 @@
   ./programs/rpcs3.nix
   ./programs/rush.nix
   ./programs/rust-motd.nix
+  ./programs/rustdesk.nix
   ./programs/ryzen-monitor-ng.nix
   ./programs/schroot.nix
   ./programs/screen.nix
diff --git a/nixos/modules/programs/rustdesk.nix b/nixos/modules/programs/rustdesk.nix
new file mode 100644
index 000000000000..b4c59e79341a
--- /dev/null
+++ b/nixos/modules/programs/rustdesk.nix
@@ -0,0 +1,124 @@
+{
+  config,
+  lib,
+  pkgs,
+  ...
+}:
+
+let
+  cfg = config.programs.rustdesk;
+
+  # The root `--service` starts the user server through `run_as_user`, i.e.
+  # by executing the real binary again instead of going through the package
+  # wrapper, so the GStreamer plugin paths have to reach that process via the
+  # PAM session environment. `GST_PLUGIN_PATH` is additive, so plugins that
+  # other packages install keep loading.
+  gstreamerPluginPath = lib.makeSearchPath "lib/gstreamer-1.0" [
+    pkgs.pipewire
+    pkgs.gst_all_1.gst-plugins-base
+    pkgs.gst_all_1.gstreamer.out
+  ];
+in
+{
+  options.programs.rustdesk = {
+    enable = lib.mkEnableOption "the RustDesk remote desktop host";
+
+    package = lib.mkPackageOption pkgs "rustdesk-flutter" {
+      example = "pkgs.rustdesk";
+      extraDescription = ''
+        `pkgs.rustdesk-flutter` is the Flutter client and the recommended one.
+        `pkgs.rustdesk` is the older Sciter build.
+      '';
+    };
+
+    uinput.enable = lib.mkOption {
+      type = lib.types.bool;
+      default = true;
+      description = ''
+        Whether to enable uinput for remote keyboard and mouse input.
+
+        The root service creates the virtual input devices, so this only loads
+        the kernel module and creates the device node.
+      '';
+    };
+
+    gstreamer.enable = lib.mkOption {
+      type = lib.types.bool;
+      default = true;
+      description = ''
+        Whether to add the GStreamer plugin paths to the PAM session
+        environment, which is required for screen capture.
+      '';
+    };
+  };
+
+  config = lib.mkIf cfg.enable {
+    assertions = [
+      {
+        assertion = config.security.sudo.enable || config.security.sudo-rs.enable;
+        message = "`programs.rustdesk` requires `security.sudo` or `security.sudo-rs` to be enabled";
+      }
+    ];
+
+    environment.systemPackages = [ cfg.package ];
+
+    hardware.uinput.enable = lib.mkIf cfg.uinput.enable true;
+
+    environment.sessionVariables = lib.mkIf cfg.gstreamer.enable {
+      GST_PLUGIN_PATH = lib.mkDefault gstreamerPluginPath;
+    };
+
+    systemd.services.rustdesk = {
+      description = "RustDesk host service";
+
+      wantedBy = [ "multi-user.target" ];
+      after = [ "network.target" ];
+
+      # `--service` shells out to loginctl, ps, pkill, getent, awk and sudo.
+      # `/run/wrappers` provides the setuid sudo binary.
+      path = [
+        "/run/wrappers"
+      ]
+      ++ (with pkgs; [
+        bash
+        config.systemd.package
+        coreutils
+        findutils
+        gawk
+        glibc.getent
+        gnugrep
+        procps
+        which
+        xauth
+        xrandr
+      ]);
+
+      environment = {
+        # Lower audio latency for remote sessions, matching the values the
+        # upstream .deb service ships with.
+        PULSE_LATENCY_MSEC = "60";
+        PIPEWIRE_LATENCY = "1024/48000";
+      };
+
+      serviceConfig = {
+        Type = "simple";
+        ExecStart = "${lib.getExe cfg.package} --service";
+        Restart = "on-failure";
+        RestartSec = 5;
+        KillMode = "mixed";
+        TimeoutStopSec = 30;
+        User = "root";
+        LimitNOFILE = 100000;
+
+        # The service and the per-user IPC sockets live in /tmp/rustdesk-*.
+        PrivateTmp = false;
+
+        # Hardening is deliberately limited: the service has to spawn the user
+        # server via sudo, reach that user's X/Wayland session and use the IPC
+        # sockets in /tmp.
+      };
+    };
+  };
+
+  meta.maintainers = with lib.maintainers; [ knightfemale ];
+}
diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 7216c7e31aa2..aa436f7c6b1f 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -1682,6 +1682,7 @@ in
   rtorrent = runTest ./rtorrent.nix;
   rundeck = runTest ./rundeck.nix;
   rush = runTest ./rush.nix;
+  rustdesk = runTest ./rustdesk.nix;
   rustfs = runTest ./rustfs.nix;
   rustical = runTest ./web-apps/rustical.nix;
   rustls-libssl = runTest ./rustls-libssl.nix;
diff --git a/nixos/tests/rustdesk.nix b/nixos/tests/rustdesk.nix
new file mode 100644
index 000000000000..5a4d9249ad0e
--- /dev/null
+++ b/nixos/tests/rustdesk.nix
@@ -0,0 +1,28 @@
+{
+  pkgs,
+  ...
+}:
+
+{
+  name = "rustdesk";
+
+  meta.maintainers = with pkgs.lib.maintainers; [ knightfemale ];
+
+  nodes.machine =
+    { ... }:
+    {
+      programs.rustdesk.enable = true;
+    };
+
+  testScript = ''
+    machine.wait_for_unit("multi-user.target")
+    machine.wait_for_unit("rustdesk.service")
+
+    # The service must stay up, not just start.
+    machine.sleep(5)
+    machine.succeed("systemctl is-active --quiet rustdesk.service")
+
+    machine.succeed("${pkgs.rustdesk-flutter}/bin/rustdesk --version")
+    machine.succeed("test -e /dev/uinput")
+  '';
+}
diff --git a/pkgs/by-name/ru/rustdesk-flutter/package.nix b/pkgs/by-name/ru/rustdesk-flutter/package.nix
index f9e756543cbc..5e846ab27bdc 100644
--- a/pkgs/by-name/ru/rustdesk-flutter/package.nix
+++ b/pkgs/by-name/ru/rustdesk-flutter/package.nix
@@ -21,6 +21,7 @@
   pam,
   makeDesktopItem,
   nix-update-script,
+  nixosTests,
   rustPlatform,
   libayatana-appindicator,
   rustc,
@@ -267,7 +268,12 @@ flutter329.buildFlutterApplication (finalAttrs: {
     })
   ];
 
-  passthru.updateScript = nix-update-script { };
+  passthru = {
+    tests = {
+      inherit (nixosTests) rustdesk;
+    };
+    updateScript = nix-update-script { };
+  };
 
   meta = {
     description = "Virtual / remote desktop infrastructure for everyone! Open source TeamViewer / Citrix alternative";
