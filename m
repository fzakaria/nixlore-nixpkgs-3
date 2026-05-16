From: "rachyandco" <alexis+github@roussel-zeter.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] nixos/nym-vpn: init
Date: Sat, 16 May 2026 14:16:27 +0000
Message-ID: <520938.patch.a32865a0d2d6@nixpkgs.nixlore.dev>
In-Reply-To: <520938@nixpkgs.nixlore.dev>
References: <520938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520938/commits/a32865a0d2d69954f7016d93dcc6535922f79fd0
X-GitHub-Login: rachyandco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../manual/release-notes/rl-2705.section.md   |  2 +
 nixos/modules/module-list.nix                 |  1 +
 nixos/modules/services/networking/nym-vpn.nix | 84 +++++++++++++++++++
 nixos/tests/all-tests.nix                     |  1 +
 nixos/tests/nym-vpn.nix                       | 32 +++++++
 5 files changed, 120 insertions(+)
 create mode 100644 nixos/modules/services/networking/nym-vpn.nix
 create mode 100644 nixos/tests/nym-vpn.nix

diff --git a/nixos/doc/manual/release-notes/rl-2705.section.md b/nixos/doc/manual/release-notes/rl-2705.section.md
index 07db879c92e4..868688ea3847 100644
--- a/nixos/doc/manual/release-notes/rl-2705.section.md
+++ b/nixos/doc/manual/release-notes/rl-2705.section.md
@@ -16,6 +16,8 @@
 
 - [w3m](https://git.sr.ht/~rkta/w3m), a text-mode web browser. Available as [programs.w3m](#opt-programs.w3m.enable).
 
+- [NymVPN](https://nymvpn.com), a VPN client for the Nym mixnet. Available as [services.nym-vpn](#opt-services.nym-vpn.enable).
+
 - [Edgepad](https://github.com/assembledev/edgepad), a touchpad edge gesture daemon. Available as [services.edgepad](#opt-services.edgepad.enable).
 
 - [Cleanuparr](https://github.com/Cleanuparr/Cleanuparr), a download queue cleaner for the *arr ecosystem. Available as [services.cleanuparr](#opt-services.cleanuparr.enable).
diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 27a7e6fa98b7..b5bae10f6a3f 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -1417,6 +1417,7 @@
   ./services/networking/ntp/openntpd.nix
   ./services/networking/nullidentdmod.nix
   ./services/networking/nylon.nix
+  ./services/networking/nym-vpn.nix
   ./services/networking/ocserv.nix
   ./services/networking/odhcpd.nix
   ./services/networking/ofono.nix
diff --git a/nixos/modules/services/networking/nym-vpn.nix b/nixos/modules/services/networking/nym-vpn.nix
new file mode 100644
index 000000000000..b1592e212b22
--- /dev/null
+++ b/nixos/modules/services/networking/nym-vpn.nix
@@ -0,0 +1,84 @@
+{
+  config,
+  lib,
+  pkgs,
+  ...
+}:
+let
+  cfg = config.services.nym-vpn;
+in
+{
+  options.services.nym-vpn = {
+    enable = lib.mkEnableOption "the NymVPN daemon";
+    package = lib.mkPackageOption pkgs "nym-vpnd" { };
+
+    enableExcludeWrapper =
+      lib.mkEnableOption "the security wrapper for `nym-exclude`, a command that runs a program outside of the VPN tunnel. Disable this option for security models where privileged (`setuid`) binaries are a concern"
+      // {
+        default = true;
+      };
+
+    cli = {
+      enable = lib.mkEnableOption "the NymVPN command line client" // {
+        default = true;
+      };
+      package = lib.mkPackageOption pkgs "nym-vpnc" { };
+    };
+
+    gui = {
+      enable = lib.mkEnableOption "the NymVPN graphical user interface";
+      package = lib.mkPackageOption pkgs "nym-vpn-app" { };
+    };
+  };
+
+  config = lib.mkIf cfg.enable {
+    boot.kernelModules = [ "tun" ];
+
+    # Also provides the polkit action of the daemon.
+    environment.systemPackages = [
+      cfg.package
+    ]
+    ++ lib.optional cfg.cli.enable cfg.cli.package
+    ++ lib.optional cfg.gui.enable cfg.gui.package;
+
+    # Members of this group can control the daemon without a polkit prompt.
+    users.groups.nym-vpn = { };
+
+    security.polkit.enable = lib.mkDefault true;
+
+    security.wrappers.nym-exclude = lib.mkIf cfg.enableExcludeWrapper {
+      setuid = true;
+      owner = "root";
+      group = "root";
+      source = lib.getExe' cfg.package "nym-exclude";
+    };
+
+    # The daemon prefers systemd-resolved for setting up the DNS servers.
+    services.resolved.enable = lib.mkDefault true;
+
+    # See https://github.com/nymtech/nym-vpn-client/blob/develop/nym-vpn-core/crates/nym-vpnd/linux/unit-scripts/nym-vpnd.service
+    systemd.services.nym-vpnd = {
+      description = "NymVPN daemon";
+      wantedBy = [ "multi-user.target" ];
+      after = [
+        "NetworkManager.service"
+        "systemd-resolved.service"
+      ];
+      startLimitBurst = 6;
+      startLimitIntervalSec = 24;
+      path = [
+        pkgs.iproute2
+        pkgs.nettools
+      ]
+      ++ lib.optional config.networking.resolvconf.enable config.networking.resolvconf.package;
+      serviceConfig = {
+        ExecStart = "${lib.getExe cfg.package} -v run-as-service";
+        Restart = "on-failure";
+        RestartSec = 2;
+        LimitCORE = 0;
+      };
+    };
+  };
+
+  meta.maintainers = with lib.maintainers; [ rachyandco ];
+}
diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 7a49c26188bd..073320c146c7 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -1350,6 +1350,7 @@ in
   nvidia-container-toolkit = runTest ./nvidia-container-toolkit.nix;
   nvme-rs = runTest ./nvme-rs.nix;
   nvmetcfg = runTest ./nvmetcfg.nix;
+  nym-vpn = runTest ./nym-vpn.nix;
   nyxt = runTest ./nyxt.nix;
   nzbget = runTest ./nzbget.nix;
   nzbhydra2 = runTest ./nzbhydra2.nix;
diff --git a/nixos/tests/nym-vpn.nix b/nixos/tests/nym-vpn.nix
new file mode 100644
index 000000000000..ca0e9a5f1a40
--- /dev/null
+++ b/nixos/tests/nym-vpn.nix
@@ -0,0 +1,32 @@
+{ pkgs, ... }:
+{
+  name = "nym-vpn";
+  meta.maintainers = pkgs.nym-vpnd.meta.maintainers;
+
+  nodes.machine = {
+    services.nym-vpn.enable = true;
+
+    users.users.alice = {
+      isNormalUser = true;
+      extraGroups = [ "nym-vpn" ];
+    };
+    users.users.mallory.isNormalUser = true;
+  };
+
+  testScript = ''
+    machine.wait_for_unit("nym-vpnd.service")
+    machine.wait_for_file("/run/nym-vpn.sock")
+
+    with subtest("polkit knows the action of the daemon"):
+        machine.succeed("pkaction --action-id com.nymvpn.vpnd.unix-access")
+
+    with subtest("members of the nym-vpn group can control the daemon"):
+        machine.succeed("su - alice -c 'nym-vpnc status'")
+
+    with subtest("other users need to authenticate"):
+        machine.fail("su - mallory -c 'timeout 20 nym-vpnc status'")
+
+    with subtest("nym-exclude is a setuid wrapper"):
+        machine.succeed("test -u /run/wrappers/bin/nym-exclude")
+  '';
+}
