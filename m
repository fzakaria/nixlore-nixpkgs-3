From: "Raymond Gauthier" <jraygauthier@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/initrd: add PC/SC smart card support
Date: Fri, 25 Dec 2026 01:23:17 +0000
Message-ID: <607101.patch.3ead50883cb3@nixpkgs.nixlore.dev>
In-Reply-To: <607101@nixpkgs.nixlore.dev>
References: <607101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607101/commits/3ead50883cb3e6c855ce8edaab7f76472c306184
X-GitHub-Login: jraygauthier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Refs: https://github.com/NixOS/nixpkgs/issues/568766
Assisted-by: opencode:openai/gpt-6.3-astra
---
 .../manual/release-notes/rl-2705.section.md   |   4 +
 nixos/modules/services/hardware/pcscd.nix     | 216 ++++++++++++++----
 nixos/tests/all-tests.nix                     |   1 +
 nixos/tests/systemd-initrd-pcscd.nix          |  47 ++++
 pkgs/by-name/pc/pcsclite/package.nix          |   1 +
 5 files changed, 222 insertions(+), 47 deletions(-)
 create mode 100644 nixos/tests/systemd-initrd-pcscd.nix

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
diff --git a/nixos/modules/services/hardware/pcscd.nix b/nixos/modules/services/hardware/pcscd.nix
index 5b977aa3250c..c1d15357e24d 100644
--- a/nixos/modules/services/hardware/pcscd.nix
+++ b/nixos/modules/services/hardware/pcscd.nix
@@ -6,15 +6,69 @@
 }:
 let
   cfg = config.services.pcscd;
-  cfgFile = pkgs.writeText "reader.conf" (
-    builtins.concatStringsSep "\n\n" config.services.pcscd.readerConfigs
-  );
+  initrdCfg = config.boot.initrd.systemd.pcscd;
 
-  pluginEnv = pkgs.buildEnv {
-    name = "pcscd-plugins";
-    paths = map (p: "${p}/pcsc/drivers") config.services.pcscd.plugins;
+  pluginsOption = {
+    type = lib.types.listOf lib.types.package;
+    defaultText = lib.literalExpression "[ pkgs.ccid ]";
+    example = lib.literalExpression "[ pkgs.pcsc-cyberjack ]";
   };
 
+  mkPcscd =
+    {
+      initrd,
+      package,
+      plugins,
+      readerConfigs ? [ ],
+      extraArgs ? [ ],
+    }:
+    let
+      prefix = lib.optionalString initrd "initrd-";
+      pluginEnv = pkgs.buildEnv {
+        name = "${prefix}pcscd-plugins";
+        paths = map (p: "${p}/pcsc/drivers") plugins;
+      };
+
+      # Always pass a reader configuration file, even if empty. Otherwise
+      # pcscd tries to parse every file in /etc as reader configuration.
+      # https://github.com/NixOS/nixpkgs/issues/121088
+      readerConf = pkgs.writeText "${prefix}reader.conf" (lib.concatStringsSep "\n\n" readerConfigs);
+      autoExit = lib.optionalString (!initrd) " -x";
+      args = lib.optionalString (!initrd) " ${lib.escapeShellArgs extraArgs}";
+    in
+    {
+      inherit pluginEnv readerConf;
+
+      systemd = {
+        packages = [ package ];
+        sockets.pcscd.wantedBy = [ "sockets.target" ];
+        services.pcscd = {
+          environment.PCSCLITE_HP_DROPDIR = pluginEnv;
+          serviceConfig.ExecStart = [
+            ""
+            "${lib.getExe package} -f${autoExit} -c ${readerConf}${args}"
+          ];
+        };
+      };
+    };
+
+  stage2 = mkPcscd {
+    initrd = false;
+    inherit (cfg)
+      package
+      plugins
+      readerConfigs
+      extraArgs
+      ;
+  };
+
+  # Avoid requiring polkit and D-Bus during early boot.
+  initrdPackage = pkgs.pcsclite;
+  stage1 = mkPcscd {
+    initrd = true;
+    package = initrdPackage;
+    inherit (initrdCfg) plugins;
+  };
 in
 {
   imports = [
@@ -39,12 +93,12 @@ in
       defaultText = lib.literalExpression "if config.security.polkit.enable then pkgs.pcscliteWithPolkit else pkgs.pcsclite";
     };
 
-    plugins = lib.mkOption {
-      type = lib.types.listOf lib.types.package;
-      defaultText = lib.literalExpression "[ pkgs.ccid ]";
-      example = lib.literalExpression "[ pkgs.pcsc-cyberjack ]";
-      description = "Plugin packages to be used for PCSC-Lite.";
-    };
+    plugins = lib.mkOption (
+      pluginsOption
+      // {
+        description = "Plugin packages to be used for PCSC-Lite.";
+      }
+    );
 
     readerConfigs = lib.mkOption {
       type = lib.types.listOf lib.types.lines;
@@ -101,50 +155,118 @@ in
     };
   };
 
-  config = lib.mkIf config.services.pcscd.enable {
-    environment.etc."reader.conf".source = cfgFile;
+  options.boot.initrd.systemd.pcscd = {
+    enable = lib.mkEnableOption "PC/SC smart card support in the systemd initrd";
 
-    environment.systemPackages = [ cfg.package ];
-    systemd.packages = [ cfg.package ];
+    gid = lib.mkOption {
+      type = lib.types.ints.unsigned;
+      default = 978;
+      example = 977;
+      description = ''
+        GID of the PC/SC group in the initrd, required by the
+        CCID udev rules. Independent of the stage-2 PC/SC group.
+      '';
+    };
 
-    services.pcscd.plugins = [ pkgs.ccid ];
+    plugins = lib.mkOption (
+      pluginsOption
+      // {
+        default = [ pkgs.ccid ];
+        description = "PC/SC reader driver packages available during early boot.";
+      }
+    );
+  };
 
-    services.udev.packages = [ pkgs.ccid ] ++ cfg.plugins;
+  config = lib.mkMerge [
+    (lib.mkIf cfg.enable {
+      environment.etc."reader.conf".source = stage2.readerConf;
+      environment.systemPackages = [ cfg.package ];
 
-    systemd.sockets.pcscd.wantedBy = [ "sockets.target" ];
+      # Stage 2 adds CCID to user-supplied drivers. In the initrd the
+      # plugin list replaces the default so users can omit CCID.
+      services.pcscd.plugins = [ pkgs.ccid ];
+      services.udev.packages = [ pkgs.ccid ] ++ cfg.plugins;
 
-    systemd.services.pcscd = {
-      environment = {
-        PCSCLITE_HP_DROPDIR = pluginEnv;
+      systemd = lib.mkMerge [
+        stage2.systemd
+        {
+          services.pcscd.environment = {
+            PCSCLITE_FILTER_IGNORE_READER_NAMES = lib.mkIf (cfg.ignoreReaderNames != [ ]) (
+              lib.concatStringsSep ":" cfg.ignoreReaderNames
+            );
 
-        PCSCLITE_FILTER_IGNORE_READER_NAMES = lib.mkIf (cfg.ignoreReaderNames != [ ]) (
-          lib.concatStringsSep ":" cfg.ignoreReaderNames
-        );
+            PCSCLITE_FILTER_EXTEND_READER_NAMES = lib.mkIf (
+              cfg.extendReaderNames != null
+            ) cfg.extendReaderNames;
+          };
+        }
+      ];
 
-        PCSCLITE_FILTER_EXTEND_READER_NAMES = lib.mkIf (
-          cfg.extendReaderNames != null
-        ) cfg.extendReaderNames;
+      users.users.pcscd = {
+        isSystemUser = true;
+        group = "pcscd";
       };
+      users.groups.pcscd = { };
+    })
 
-      # If the cfgFile is empty and not specified (in which case the default
-      # /etc/reader.conf is assumed), pcscd will happily start going through the
-      # entire confdir (/etc in our case) looking for a config file and try to
-      # parse everything it finds. Doesn't take a lot of imagination to see how
-      # well that works. It really shouldn't do that to begin with, but to work
-      # around it, we force the path to the cfgFile.
-      #
-      # https://github.com/NixOS/nixpkgs/issues/121088
-      serviceConfig.ExecStart = [
-        ""
-        "${lib.getExe cfg.package} -f -x -c ${cfgFile} ${lib.escapeShellArgs cfg.extraArgs}"
-      ];
-    };
+    (lib.mkIf initrdCfg.enable {
+      boot.initrd.services.udev.packages = initrdCfg.plugins;
 
-    users.users.pcscd = {
-      isSystemUser = true;
-      group = "pcscd";
-    };
+      boot.initrd.systemd = lib.mkMerge [
+        stage1.systemd
+        {
+          # CCID udev rules need a group with a GID known at build time.
+          groups.pcscd.gid = initrdCfg.gid;
 
-    users.groups.pcscd = { };
-  };
+          storePaths = [
+            (lib.getExe initrdPackage)
+
+            # Some clients dlopen libpcsclite.so by its absolute path. Dependency
+            # discovery can omit that unversioned symlink, and the client library
+            # itself loads libpcsclite_real.so.1 dynamically.
+            (lib.getLib initrdPackage)
+
+            # Required by glibc for thread unwinding.
+            "${lib.getLib pkgs.stdenv.cc.cc}/lib/libgcc_s.so.1"
+
+            stage1.pluginEnv
+            stage1.readerConf
+          ]
+          ++ initrdCfg.plugins;
+
+          # Activated by systemd's smart card reader udev rules.
+          additionalUpstreamUnits = [ "smartcard.target" ];
+
+          sockets.pcscd = {
+            unitConfig.DefaultDependencies = false;
+
+            # The initrd has a pcscd group for udev, but no pcscd user.
+            socketConfig = {
+              SocketUser = "root";
+              SocketGroup = "root";
+              SocketMode = "0600";
+              DirectoryMode = "0755";
+            };
+          };
+
+          services.pcscd = {
+            after = [ "pcscd.socket" ];
+            unitConfig.DefaultDependencies = false;
+            serviceConfig.User = "root";
+
+            # The packaged PrivateTmp=yes can order pcscd after
+            # systemd-tmpfiles-setup.service. That can deadlock boot if
+            # reaching local-fs.target itself requires a smart card.
+            serviceConfig.PrivateTmp = "disconnected";
+
+            # glibc dynamically loads libgcc_s.so.1 for thread unwinding.
+            # Including the library alone does not ensure its resolution.
+            environment.LD_LIBRARY_PATH = lib.makeLibraryPath [ pkgs.stdenv.cc.cc ];
+          };
+        }
+      ];
+    })
+  ];
+
+  meta.maintainers = [ lib.maintainers.jraygauthier ];
 }
diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 7ead3ea2185e..e7c0e43c8bad 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -1860,6 +1860,7 @@ in
   systemd-initrd-networkd = import ./systemd-initrd-networkd.nix { inherit runTest; };
   systemd-initrd-networkd-ssh = runTest ./systemd-initrd-networkd-ssh.nix;
   systemd-initrd-non-nixos = runTest ./systemd-initrd-non-nixos.nix;
+  systemd-initrd-pcscd = runTest ./systemd-initrd-pcscd.nix;
   systemd-initrd-simple = runTest ./systemd-initrd-simple.nix;
   systemd-initrd-swraid = runTest ./systemd-initrd-swraid.nix;
   systemd-initrd-terminfo = runTest ./systemd-initrd-terminfo.nix;
diff --git a/nixos/tests/systemd-initrd-pcscd.nix b/nixos/tests/systemd-initrd-pcscd.nix
new file mode 100644
index 000000000000..dc4626abdce7
--- /dev/null
+++ b/nixos/tests/systemd-initrd-pcscd.nix
@@ -0,0 +1,47 @@
+{ lib, hostPkgs, ... }:
+{
+  name = "systemd-initrd-pcscd";
+  meta.maintainers = [ lib.maintainers.jraygauthier ];
+
+  qemu.package = hostPkgs.qemu_test.override { canokeySupport = true; };
+
+  nodes.machine =
+    { pkgs, ... }:
+    {
+      testing.initrdBackdoor = true;
+      virtualisation.qemu.options = [
+        "-device qemu-xhci,id=usb-bus"
+        "-device canokey,bus=usb-bus.0,file=canokey-file"
+      ];
+
+      boot.initrd.systemd = {
+        pcscd.enable = true;
+        # Avoid the extra GApps wrapper, which make-initrd-ng misses.
+        extraBin.pcsc_scan = lib.getExe (pkgs.pcsc-tools.override { withGui = false; });
+      };
+    };
+
+  testScript = ''
+    from datetime import timedelta
+
+    machine.wait_for_unit("initrd.target")
+    machine.wait_for_unit("pcscd.socket")
+    machine.require_unit_state("pcscd.service", "inactive")
+    assert machine.succeed("stat -c %a /run/pcscd/pcscd.comm").strip() == "600"
+
+    # This VM reaches local-fs.target before the first client connects.
+    # Check the effective ordering even when tmpfiles has already run.
+    after = machine.get_unit_property("pcscd.service", "After").split()
+    assert "systemd-tmpfiles-setup.service" not in after, after
+
+    with subtest("A PC/SC client activates pcscd and finds the CCID reader"):
+        retry(
+            lambda _: "canokey" in machine.succeed("pcsc_scan -r").lower(),
+            timeout=timedelta(seconds=30),
+        )
+        machine.require_unit_state("pcscd.service")
+
+    machine.switch_root()
+    machine.wait_for_unit("multi-user.target")
+  '';
+}
diff --git a/pkgs/by-name/pc/pcsclite/package.nix b/pkgs/by-name/pc/pcsclite/package.nix
index ef25e41e42d8..ed7e5d739032 100644
--- a/pkgs/by-name/pc/pcsclite/package.nix
+++ b/pkgs/by-name/pc/pcsclite/package.nix
@@ -114,6 +114,7 @@ stdenv.mkDerivation (finalAttrs: {
   passthru = {
     tests = {
       nixos = nixosTests.pcsclite;
+      initrd = nixosTests.systemd-initrd-pcscd;
       pkg-config = testers.testMetaPkgConfig finalAttrs.finalPackage;
       version = testers.testVersion {
         package = finalAttrs.finalPackage;
