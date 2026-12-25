From: "Raymond Gauthier" <jraygauthier@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/initrd: add PKCS#11 support for LUKS unlocking
Date: Fri, 25 Dec 2026 01:23:18 +0000
Message-ID: <607101.patch.59c8d78a9dda@nixpkgs.nixlore.dev>
In-Reply-To: <607101@nixpkgs.nixlore.dev>
References: <607101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607101/commits/59c8d78a9dda5a6de319aac69efa43dd5e28dea1
X-GitHub-Login: jraygauthier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Refs: https://github.com/NixOS/nixpkgs/issues/265366
Assisted-by: opencode:openai/gpt-6.3-astra
---
 .../manual/release-notes/rl-2705.section.md   |  4 ++
 nixos/modules/module-list.nix                 |  1 +
 nixos/modules/system/boot/systemd/pkcs11.nix  | 71 +++++++++++++++++++
 3 files changed, 76 insertions(+)
 create mode 100644 nixos/modules/system/boot/systemd/pkcs11.nix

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
index 000000000000..ef86acfacaa7
--- /dev/null
+++ b/nixos/modules/system/boot/systemd/pkcs11.nix
@@ -0,0 +1,71 @@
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
+    enable = lib.mkEnableOption "OpenSC-backed PKCS#11 support for LUKS unlocking in the systemd initrd";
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
