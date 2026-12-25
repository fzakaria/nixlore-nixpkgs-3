From: "Raymond Gauthier" <jraygauthier@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/initrd: add PC/SC smart card support
Date: Fri, 25 Dec 2026 01:23:17 +0000
Message-ID: <607101.patch.5e2c7a9e6dff@nixpkgs.nixlore.dev>
In-Reply-To: <607101@nixpkgs.nixlore.dev>
References: <607101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607101/commits/5e2c7a9e6dff1f8bc90952b837c4ac35b29e36d0
X-GitHub-Login: jraygauthier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Refs: https://github.com/NixOS/nixpkgs/issues/568766
Assisted-by: opencode:openai/gpt-6.3-astra
---
 .../manual/release-notes/rl-2705.section.md   |   4 +
 nixos/modules/module-list.nix                 |   1 +
 nixos/modules/system/boot/systemd/pcscd.nix   | 127 ++++++++++++++++++
 3 files changed, 132 insertions(+)
 create mode 100644 nixos/modules/system/boot/systemd/pcscd.nix

diff --git a/nixos/doc/manual/release-notes/rl-2705.section.md b/nixos/doc/manual/release-notes/rl-2705.section.md
index 42ffe6d026bf..2fdf5fe7ecbd 100644
--- a/nixos/doc/manual/release-notes/rl-2705.section.md
+++ b/nixos/doc/manual/release-notes/rl-2705.section.md
@@ -16,6 +16,10 @@
 
 - [w3m](https://git.sr.ht/~rkta/w3m), a text-mode web browser. Available as [programs.w3m](#opt-programs.w3m.enable).
 
+- PC/SC smart card support in the systemd initrd, including socket
+  activation and configurable reader drivers. Available as
+  [boot.initrd.systemd.pcscd](#opt-boot.initrd.systemd.pcscd.enable).
+
 - [Edgepad](https://github.com/assembledev/edgepad), a touchpad edge gesture daemon. Available as [services.edgepad](#opt-services.edgepad.enable).
 
 - [LiberaForms](https://liberaforms.org), a libre software tool for creating online forms. Available as [services.liberaforms](#opt-services.liberaforms.enable).
diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 54b7958a3f45..f34e7fe7f9b0 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -2060,6 +2060,7 @@
   ./system/boot/systemd/logind.nix
   ./system/boot/systemd/nspawn.nix
   ./system/boot/systemd/oomd.nix
+  ./system/boot/systemd/pcscd.nix
   ./system/boot/systemd/repart.nix
   ./system/boot/systemd/shutdown.nix
   ./system/boot/systemd/sysupdate.nix
diff --git a/nixos/modules/system/boot/systemd/pcscd.nix b/nixos/modules/system/boot/systemd/pcscd.nix
new file mode 100644
index 000000000000..e721253affde
--- /dev/null
+++ b/nixos/modules/system/boot/systemd/pcscd.nix
@@ -0,0 +1,127 @@
+{
+  config,
+  lib,
+  pkgs,
+  ...
+}:
+let
+  cfg = config.boot.initrd.systemd.pcscd;
+
+  # Avoid requiring polkit and D-Bus during early boot.
+  pcscdPackage = pkgs.pcsclite;
+
+  # Use the same driver layout as services.pcscd.
+  pluginEnv = pkgs.buildEnv {
+    name = "initrd-pcscd-plugins";
+    paths = map (p: "${p}/pcsc/drivers") cfg.plugins;
+  };
+
+  # Explicitly provide a reader configuration file to prevent
+  # pcscd from attempting to parse the entire /etc directory.
+  #
+  # https://github.com/NixOS/nixpkgs/issues/121088
+  readerConf = pkgs.writeText "initrd-reader.conf" "";
+in
+{
+  options.boot.initrd.systemd.pcscd = {
+    enable = lib.mkEnableOption "PC/SC smart card support in the systemd initrd";
+
+    gid = lib.mkOption {
+      type = lib.types.ints.unsigned;
+      default = 978;
+      example = 977;
+      description = ''
+        GID of the PC/SC group in the initrd, required by the
+        CCID udev rules. Independent of the stage-2 PC/SC group.
+      '';
+    };
+
+    plugins = lib.mkOption {
+      type = lib.types.listOf lib.types.package;
+      default = [ pkgs.ccid ];
+      defaultText = lib.literalExpression "[ pkgs.ccid ]";
+      example = lib.literalExpression "[ pkgs.pcsc-cyberjack ]";
+      description = ''
+        PC/SC reader driver packages available during early boot.
+      '';
+    };
+  };
+
+  config = lib.mkIf cfg.enable {
+    boot.initrd.services.udev.packages = cfg.plugins;
+
+    boot.initrd.systemd = {
+      # Required by the upstream CCID udev rules.
+      #
+      # Initrd GIDs must be known at build time, unlike dynamically
+      # allocated stage-2 GIDs.
+      groups.pcscd.gid = cfg.gid;
+
+      storePaths = [
+        (lib.getExe pcscdPackage)
+
+        # Some clients dlopen libpcsclite.so by its absolute path. Dependency
+        # discovery can omit that unversioned symlink, and the client library
+        # itself loads libpcsclite_real.so.1 dynamically.
+        (lib.getLib pcscdPackage)
+
+        # Required by glibc for thread unwinding.
+        "${lib.getLib pkgs.stdenv.cc.cc}/lib/libgcc_s.so.1"
+
+        pluginEnv
+        readerConf
+      ]
+      ++ cfg.plugins;
+
+      # Reproduce the upstream smartcard.target, shipped by systemd
+      # as an example unit rather than an installed system unit.
+      #
+      # Activated by systemd's smart card reader udev rules.
+      targets.smartcard = {
+        description = "Smart Card";
+        documentation = [ "man:systemd.special(7)" ];
+        unitConfig.StopWhenUnneeded = true;
+      };
+
+      sockets.pcscd = {
+        description = "PC/SC Smart Card Daemon Activation Socket";
+
+        wantedBy = [ "sockets.target" ];
+
+        unitConfig.DefaultDependencies = false;
+
+        socketConfig = {
+          ListenStream = "/run/pcscd/pcscd.comm";
+          SocketMode = "0600";
+          DirectoryMode = "0755";
+        };
+      };
+
+      services.pcscd = {
+        description = "PC/SC Smart Card Daemon";
+
+        requires = [ "pcscd.socket" ];
+        after = [ "pcscd.socket" ];
+
+        unitConfig.DefaultDependencies = false;
+
+        environment = {
+          PCSCLITE_HP_DROPDIR = pluginEnv;
+
+          # glibc dynamically loads libgcc_s.so.1 for thread unwinding.
+          # Including the library alone does not ensure its resolution.
+          LD_LIBRARY_PATH = lib.makeLibraryPath [ pkgs.stdenv.cc.cc ];
+        };
+
+        serviceConfig = {
+          Type = "simple";
+          ExecStart = "${lib.getExe pcscdPackage} -f -c ${readerConf}";
+          RuntimeDirectory = "pcscd";
+          RuntimeDirectoryPreserve = "yes";
+        };
+      };
+    };
+  };
+
+  meta.maintainers = [ lib.maintainers.jraygauthier ];
+}
