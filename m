From: "Raymond Gauthier" <jraygauthier@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/initrd: add PKCS#11 support for LUKS unlocking
Date: Fri, 25 Dec 2026 01:23:18 +0000
Message-ID: <607101.patch.da2c332a3125@nixpkgs.nixlore.dev>
In-Reply-To: <607101@nixpkgs.nixlore.dev>
References: <607101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607101/commits/da2c332a3125c19d8a2d6e70c7dcda6f67f023a6
X-GitHub-Login: jraygauthier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Refs: https://github.com/NixOS/nixpkgs/issues/265366
Assisted-by: opencode:openai/gpt-6.3-astra
---
 .../manual/release-notes/rl-2705.section.md   |   4 +
 nixos/modules/module-list.nix                 |   1 +
 nixos/modules/system/boot/systemd/pkcs11.nix  |  78 ++++++++
 nixos/tests/all-tests.nix                     |   1 +
 nixos/tests/systemd-initrd-luks-pkcs11.nix    | 184 ++++++++++++++++++
 pkgs/os-specific/linux/systemd/default.nix    |   1 +
 6 files changed, 269 insertions(+)
 create mode 100644 nixos/modules/system/boot/systemd/pkcs11.nix
 create mode 100644 nixos/tests/systemd-initrd-luks-pkcs11.nix

diff --git a/nixos/doc/manual/release-notes/rl-2705.section.md b/nixos/doc/manual/release-notes/rl-2705.section.md
index 2fdf5fe7ecbd..88fb57db928e 100644
--- a/nixos/doc/manual/release-notes/rl-2705.section.md
+++ b/nixos/doc/manual/release-notes/rl-2705.section.md
@@ -20,6 +20,10 @@
   activation and configurable reader drivers. Available as
   [boot.initrd.systemd.pcscd](#opt-boot.initrd.systemd.pcscd.enable).
 
+- PKCS#11 support for unlocking LUKS devices in the systemd initrd
+  using OpenSC. Automatically enables PC/SC support. Available as
+  [boot.initrd.systemd.pkcs11](#opt-boot.initrd.systemd.pkcs11.enable).
+
 - [Edgepad](https://github.com/assembledev/edgepad), a touchpad edge gesture daemon. Available as [services.edgepad](#opt-services.edgepad.enable).
 
 - [LiberaForms](https://liberaforms.org), a libre software tool for creating online forms. Available as [services.liberaforms](#opt-services.liberaforms.enable).
diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index f34e7fe7f9b0..61ba30866b04 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -2061,6 +2061,7 @@
   ./system/boot/systemd/nspawn.nix
   ./system/boot/systemd/oomd.nix
   ./system/boot/systemd/pcscd.nix
+  ./system/boot/systemd/pkcs11.nix
   ./system/boot/systemd/repart.nix
   ./system/boot/systemd/shutdown.nix
   ./system/boot/systemd/sysupdate.nix
diff --git a/nixos/modules/system/boot/systemd/pkcs11.nix b/nixos/modules/system/boot/systemd/pkcs11.nix
new file mode 100644
index 000000000000..07b3b2b87659
--- /dev/null
+++ b/nixos/modules/system/boot/systemd/pkcs11.nix
@@ -0,0 +1,78 @@
+{
+  config,
+  lib,
+  pkgs,
+  utils,
+  ...
+}:
+let
+  cfg = config.boot.initrd.systemd.pkcs11;
+  systemd = config.boot.initrd.systemd.package;
+  openscModule = "${pkgs.opensc}/lib/opensc-pkcs11.so";
+
+  # Only configure cryptsetup services that use PKCS#11.
+  pkcs11Devices = lib.filterAttrs (
+    _: device: lib.any (lib.hasPrefix "pkcs11-uri=") device.crypttabExtraOpts
+  ) config.boot.initrd.luks.devices;
+
+  cryptsetupServices = lib.mapAttrs' (
+    name: _:
+    lib.nameValuePair "systemd-cryptsetup@${utils.escapeSystemdPath name}" {
+      overrideStrategy = "asDropin";
+
+      # Use Wants rather than Requires to avoid coupling the lifetime
+      # of encrypted mappings to that of the PC/SC socket.
+      #
+      # The socket is stopped during initrd cleanup. A Requires
+      # dependency would propagate the stop operation to cryptsetup
+      # services, prematurely detaching their encrypted mappings.
+      #
+      # A weak dependency also allows password-based unlocking if
+      # the PC/SC infrastructure fails to start.
+      wants = [ "pcscd.socket" ];
+      after = [ "pcscd.socket" ];
+
+      environment = lib.optionalAttrs cfg.debug {
+        P11_KIT_DEBUG = "all";
+      };
+    }
+  ) pkcs11Devices;
+in
+{
+  options.boot.initrd.systemd.pkcs11 = {
+    enable = lib.mkEnableOption ''
+      OpenSC-backed PKCS#11 support for unlocking LUKS devices in the
+      systemd initrd. This also enables {option}`boot.initrd.systemd.pcscd.enable`.
+
+      Enroll the token on each LUKS2 device with {manpage}`systemd-cryptenroll(1)`
+      and add `pkcs11-uri=auto` to
+      {option}`boot.initrd.luks.devices.<name>.crypttabExtraOpts` for that device.
+      See {manpage}`crypttab(5)` for other `pkcs11-uri=` values'';
+
+    debug = lib.mkEnableOption "PKCS#11 diagnostic utilities and verbose p11-kit logging in the initrd";
+  };
+
+  config = lib.mkIf cfg.enable {
+    boot.initrd.systemd = {
+      pcscd.enable = true;
+
+      storePaths = [
+        "${systemd}/lib/cryptsetup/libcryptsetup-token-systemd-pkcs11.so"
+        openscModule
+        "${lib.getLib pkgs.p11-kit}/lib/libp11-kit.so.0"
+      ]
+      ++ lib.optionals cfg.debug [
+        "${lib.getBin pkgs.p11-kit}/bin/p11-kit"
+        "${lib.getBin pkgs.opensc}/bin/opensc-tool"
+      ];
+
+      contents."/etc/pkcs11/modules/opensc.module".text = ''
+        module: ${openscModule}
+      '';
+
+      services = cryptsetupServices;
+    };
+  };
+
+  meta.maintainers = [ lib.maintainers.jraygauthier ];
+}
diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 73b5218e8348..606c809799af 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -1853,6 +1853,7 @@ in
   systemd-initrd-luks-fido2 = runTest ./systemd-initrd-luks-fido2.nix;
   systemd-initrd-luks-keyfile = runTest ./systemd-initrd-luks-keyfile.nix;
   systemd-initrd-luks-password = runTest ./systemd-initrd-luks-password.nix;
+  systemd-initrd-luks-pkcs11 = runTest ./systemd-initrd-luks-pkcs11.nix;
   systemd-initrd-luks-tpm2 = runTest ./systemd-initrd-luks-tpm2.nix;
   systemd-initrd-luks-unl0kr = runTest ./systemd-initrd-luks-unl0kr.nix;
   systemd-initrd-modprobe = runTest ./systemd-initrd-modprobe.nix;
diff --git a/nixos/tests/systemd-initrd-luks-pkcs11.nix b/nixos/tests/systemd-initrd-luks-pkcs11.nix
new file mode 100644
index 000000000000..653135bc3f67
--- /dev/null
+++ b/nixos/tests/systemd-initrd-luks-pkcs11.nix
@@ -0,0 +1,184 @@
+{
+  lib,
+  config,
+  hostPkgs,
+  ...
+}:
+{
+  name = "systemd-initrd-luks-pkcs11";
+  meta.maintainers = [ lib.maintainers.jraygauthier ];
+
+  qemu.package = hostPkgs.qemu_test.override { canokeySupport = true; };
+
+  # Allow the test node to set nixpkgs.overlays for the vmTools workaround.
+  node.pkgsReadOnly = false;
+
+  nodes.machine =
+    { pkgs, ... }:
+    {
+      # Temporary workaround: vmTools.initrdUtils omits libz.so.1. The disk
+      # image builder only needs XZ support for its kernel modules.
+      nixpkgs.overlays = [
+        (_: prev: {
+          vmTools = prev.vmTools.override {
+            kmod = prev.kmod.overrideAttrs (old: {
+              mesonFlags = old.mesonFlags ++ [ (lib.mesonEnable "zlib" false) ];
+            });
+          };
+        })
+      ];
+
+      virtualisation = {
+        emptyDiskImages = [ 128 ];
+        useBootLoader = true;
+        useEFIBoot = true;
+        # With OHCI the CanoKey enumerates, but selecting the PIV applet
+        # returns an empty CCID response.
+        qemu.options = [ "-device qemu-xhci,id=usb-bus" ];
+      };
+      boot.loader.systemd-boot.enable = true;
+
+      # Provision and enroll the card in stage 2 on the first boot.
+      services.pcscd.enable = true;
+      environment.etc."pkcs11/modules/opensc.module".text = ''
+        module: ${pkgs.opensc}/lib/opensc-pkcs11.so
+      '';
+      environment.systemPackages = [
+        pkgs.cryptsetup
+        (pkgs.pcsc-tools.override { withGui = false; })
+        pkgs.yubico-piv-tool
+      ];
+
+      specialisation.boot-luks.configuration = {
+        testing.initrdBackdoor = true;
+        boot.initrd.systemd.extraBin.systemd-reply-password =
+          "${pkgs.systemd}/lib/systemd/systemd-reply-password";
+        boot.initrd.systemd.pkcs11 = {
+          enable = true;
+          debug = true;
+        };
+        boot.initrd.luks.devices = lib.mkVMOverride {
+          crypt-keys = {
+            device = "/dev/vdb";
+            crypttabExtraOpts = [
+              "pkcs11-uri=auto"
+              "token-timeout=10s"
+            ];
+          };
+        };
+      };
+    };
+
+  testScript =
+    { nodes, ... }:
+    let
+      boot-luks = nodes.machine.specialisation.boot-luks.configuration.system.build.toplevel;
+      p11-kit = lib.getExe config.node.pkgs.p11-kit;
+    in
+    # python
+    ''
+      import os
+      from configparser import ConfigParser
+      from datetime import timedelta
+      from shlex import quote
+      from unittest.mock import patch
+
+      unit = r"systemd-cryptsetup@crypt\x2dkeys.service"
+      pin = "123456"  # Factory PIV PIN on the emulated card.
+      timeout = timedelta(minutes=2)
+
+
+      def start_with_canokey() -> None:
+          # QEMU runs in the machine's state directory. Reuse the same card
+          # image across boots, but only attach it for the first two.
+          card = "-device canokey,bus=usb-bus.0,file=canokey-file"
+          with patch.dict(os.environ, QEMU_OPTS=card):
+              machine.start()
+
+
+      def answer_request(prompt: str, answer: str) -> None:
+          # Serial prompts have no trailing newline, so the line-oriented
+          # test driver may never see them. Answer systemd's request directly.
+          request = ConfigParser(interpolation=None)
+          request.read_string(machine.wait_until_succeeds(
+              "cat /run/systemd/ask-password/ask.* 2>/dev/null", timeout=timeout
+          ))
+          ask = request["Ask"]
+          assert ask["Message"].startswith(prompt), ask["Message"]
+          machine.succeed(
+              f"echo {quote(answer)} | systemd-reply-password 1 {quote(ask['Socket'])}"
+          )
+
+
+      with subtest("Provision the CanoKey and enroll its PIV key in LUKS2"):
+          start_with_canokey()
+          machine.wait_for_unit("multi-user.target")
+          machine.wait_for_unit("pcscd.socket")
+          # yubico-piv-tool opens the card even for list-readers.
+          machine.wait_until_succeeds(
+              "pcsc_scan -r | grep -i canokey", timeout=timedelta(seconds=30)
+          )
+
+          piv = "yubico-piv-tool -r canokey -s 9d"
+          machine.succeed(
+              f"{piv} -a generate -A RSA2048 -o /tmp/public.pem",
+              f"{piv} -a verify-pin -P {pin} -a selfsign-certificate "
+              "-S /CN=crypt-keys/ -i /tmp/public.pem -o /tmp/cert.pem",
+              f"{piv} -a import-certificate -i /tmp/cert.pem",
+              "echo -n secret | "
+              "cryptsetup luksFormat -q --type luks2 --iter-time=1 /dev/vdb -",
+              # Select the only hardware token. An object ID alone can also
+              # match the system trust store during enrollment.
+              f"PASSWORD=secret PIN={pin} systemd-cryptenroll "
+              "--pkcs11-token-uri=auto /dev/vdb",
+              timeout=timeout,
+          )
+          header = machine.succeed("cryptsetup luksDump /dev/vdb")
+          assert "systemd-pkcs11" in header, header
+          machine.succeed("${boot-luks}/bin/switch-to-configuration boot", "sync")
+          machine.crash()
+
+      with subtest("Unlock with the PIV PIN alone"):
+          start_with_canokey()
+          answer_request("Please enter PIN for security token", pin)
+          machine.wait_for_unit(unit, timeout=timeout)
+          machine.wait_for_unit("initrd.target")
+          machine.require_unit_state("pcscd.service")
+          info = machine.get_unit_info(unit)
+          assert "pcscd.socket" in info["Wants"].split()
+          assert "pcscd.socket" in info["After"].split()
+          assert "P11_KIT_DEBUG=all" in info["Environment"].split()
+
+      with subtest("The idle mapping survives socket shutdown and switch-root"):
+          # An encrypted root would be busy and could mask a premature detach.
+          machine.wait_until_succeeds(
+              "test -b /dev/mapper/crypt-keys", timeout=timeout
+          )
+          machine.succeed("systemctl stop pcscd.socket")
+          machine.require_unit_state("pcscd.service", "inactive")
+          machine.require_unit_state(unit)
+          machine.switch_root()
+          machine.wait_for_unit("multi-user.target")
+          machine.succeed("cryptsetup status crypt-keys")
+          machine.shutdown()
+
+      with subtest("Cryptsetup falls back to a password without the token"):
+          machine.start()
+          answer_request("Please enter passphrase for disk crypt-keys", "secret")
+          machine.wait_for_unit(unit, timeout=timeout)
+          machine.wait_for_unit("initrd.target")
+
+          # Check before p11-kit can activate pcscd itself.
+          machine.require_unit_state("pcscd.service")
+
+      with subtest("p11-kit initializes OpenSC even without a token"):
+          modules = machine.succeed("${p11-kit} list-modules")
+          assert "opensc-pkcs11.so" in modules, modules
+
+      with subtest("The idle mapping survives normal initrd cleanup"):
+          machine.succeed("test -b /dev/mapper/crypt-keys")
+          machine.switch_root()
+          machine.wait_for_unit("multi-user.target")
+          machine.succeed("cryptsetup status crypt-keys")
+    '';
+}
diff --git a/pkgs/os-specific/linux/systemd/default.nix b/pkgs/os-specific/linux/systemd/default.nix
index e42f89ad8e95..41afd6b81c62 100644
--- a/pkgs/os-specific/linux/systemd/default.nix
+++ b/pkgs/os-specific/linux/systemd/default.nix
@@ -831,6 +831,7 @@ stdenv.mkDerivation (finalAttrs: {
           systemd-initrd-luks-keyfile
           initrd-luks-empty-passphrase
           systemd-initrd-luks-password
+          systemd-initrd-luks-pkcs11
           systemd-initrd-luks-tpm2
           systemd-initrd-modprobe
           systemd-initrd-simple
