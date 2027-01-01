From: "Richard Marko" <srk@48.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] coreboot-rom: init
Date: Fri, 01 Jan 2027 15:04:00 +0000
Message-ID: <610183.patch.71e3dda4558c@nixpkgs.nixlore.dev>
In-Reply-To: <610183@nixpkgs.nixlore.dev>
References: <610183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610183/commits/71e3dda4558c0b42025e374790984c72ec13df39
X-GitHub-Login: sorki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/all-tests.nix                  |   1 +
 nixos/tests/coreboot.nix                   |  27 +++
 pkgs/by-name/co/coreboot-rom/grub2-elf.nix |  29 +++
 pkgs/by-name/co/coreboot-rom/package.nix   | 235 +++++++++++++++++++++
 4 files changed, 292 insertions(+)
 create mode 100644 nixos/tests/coreboot.nix
 create mode 100644 pkgs/by-name/co/coreboot-rom/grub2-elf.nix
 create mode 100644 pkgs/by-name/co/coreboot-rom/package.nix

diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 3604c732256e..a2a9a891f3bb 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -496,6 +496,7 @@ in
   containers-unified-hierarchy = runTest ./containers-unified-hierarchy.nix;
   convos = runTest ./convos.nix;
   coolercontrol = runTest ./coolercontrol.nix;
+  coreboot = runTestOn [ "x86_64-linux" "i686-linux" ] ./coreboot.nix;
   coredns = runTest ./coredns.nix;
   corerad = runTest ./corerad.nix;
   corteza = runTest ./corteza.nix;
diff --git a/nixos/tests/coreboot.nix b/nixos/tests/coreboot.nix
new file mode 100644
index 000000000000..e9b17f624181
--- /dev/null
+++ b/nixos/tests/coreboot.nix
@@ -0,0 +1,27 @@
+{ pkgs, ... }:
+let
+  makeBiosBin =
+    pkg:
+    pkgs.runCommand "bios-coreboot.rom" { } ''
+      mkdir $out
+      cp ${pkg} $out/bios.bin
+    '';
+  biosBin = makeBiosBin pkgs.coreboot-rom.nixosBootTest;
+in
+{
+  name = "coreboot";
+
+  nodes.machine =
+    { ... }:
+    {
+      virtualisation.bios = biosBin;
+      virtualisation.useBootLoader = true;
+      virtualisation.useBIOSBoot = true;
+      virtualisation.qemu.diskInterface = "ide";
+    };
+
+  testScript = ''
+    start_all()
+    machine.wait_for_unit("multi-user.target")
+  '';
+}
diff --git a/pkgs/by-name/co/coreboot-rom/grub2-elf.nix b/pkgs/by-name/co/coreboot-rom/grub2-elf.nix
new file mode 100644
index 000000000000..d5d90a61a451
--- /dev/null
+++ b/pkgs/by-name/co/coreboot-rom/grub2-elf.nix
@@ -0,0 +1,29 @@
+{
+  runCommand,
+  grub2_coreboot,
+}:
+runCommand "grub2-elf"
+  {
+    buildInputs = [
+      grub2_coreboot
+    ];
+  }
+
+  # NOTE: grub_coreboot.cfg only instructs grub to load etc/grub.cfg from cbfs
+  # like this
+  #
+  # if test -f (cbfsdisk)/etc/grub.cfg; then
+  #   source (cbfsdisk)/etc/grub.cfg
+  # fi
+
+  ''
+    # grub-mkstandalone silently ignores missing inputs
+    test -f ${grub2_coreboot.src}/coreboot.cfg || { echo "coreboot.cfg not found"; exit 1; }
+
+    grub-mkstandalone \
+      -O i386-coreboot  \
+      -o $out \
+      --modules='ahci pata ehci uhci ohci usb_keyboard usbms part_msdos ext2 fat at_keyboard part_gpt usbserial_usbdebug cbfs' \
+      --locales= \
+      /boot/grub/grub.cfg=${grub2_coreboot.src}/coreboot.cfg
+  ''
diff --git a/pkgs/by-name/co/coreboot-rom/package.nix b/pkgs/by-name/co/coreboot-rom/package.nix
new file mode 100644
index 000000000000..578772426543
--- /dev/null
+++ b/pkgs/by-name/co/coreboot-rom/package.nix
@@ -0,0 +1,235 @@
+# Generic coreboot.rom builder
+#
+# The `custom` builder accepts either a miniconfig as `config` argument,
+# full config as `fullConfig` argument or `structuredConfig`
+# argument, which is a set, similar to kernel kconfig.
+# These are mutually exclusive.
+# For more details, see
+# https://doc.coreboot.org/getting_started/kconfig.html
+
+{
+  stdenv,
+  lib,
+  coreboot-toolchain,
+  coreboot-utils,
+  nvramtool,
+  writeText,
+  callPackage,
+  runCommand,
+  nixosTests,
+}:
+let
+  custom =
+    {
+      config ? null, # use miniconfig (savedefconfig output)
+      fullConfig ? null, # use full config verbatim
+      structuredConfig ? { }, # use structuredConfig (default)
+    }:
+    let
+      # coerce x86_64 to i386
+      platform =
+        if stdenv.hostPlatform.linuxArch == "x86_64" then "i386" else stdenv.hostPlatform.linuxArch;
+
+      toolchain =
+        if lib.hasAttr platform coreboot-toolchain then
+          coreboot-toolchain.${platform}
+        else
+          throw "Missing coreboot-toolchain.${platform} matching host architecture";
+
+      evaluatedStructuredConfig =
+        let
+          module = import ../../../../nixos/modules/system/boot/kernel_config.nix;
+          moduleStructuredConfig = (
+            lib.evalModules {
+              modules = [
+                module
+                {
+                  settings = structuredConfig;
+                  _file = "structuredConfig";
+                }
+              ];
+            }
+          );
+        in
+        moduleStructuredConfig.config;
+
+      generateCorebootKConf =
+        exprs:
+        let
+          isNumber =
+            c:
+            builtins.elem c [
+              "0"
+              "1"
+              "2"
+              "3"
+              "4"
+              "5"
+              "6"
+              "7"
+              "8"
+              "9"
+            ];
+          mkConfigLine =
+            key: item:
+            let
+              val =
+                if item.freeform != null then
+                  # do not quote numbers or hex integers
+                  if
+                    builtins.all isNumber (lib.stringToCharacters item.freeform)
+                    || lib.strings.hasPrefix "0x" item.freeform
+                  then
+                    "${item.freeform}"
+                  else
+                    "\"${item.freeform}\""
+                else
+                  item.tristate;
+            in
+            if val == null then "# ${key} is not set" else "${key}=${val}";
+          mkConf = cfg: lib.concatStringsSep "\n" (lib.mapAttrsToList mkConfigLine cfg);
+        in
+        mkConf exprs;
+
+      useMiniConfig = lib.isPath config;
+      useFullConfig = lib.isPath fullConfig;
+
+      configFile =
+        let
+          xor = a: b: (a || b) && (!(a && b));
+        in
+        if xor (xor useMiniConfig useFullConfig) (structuredConfig != { }) then
+          if useFullConfig then
+            fullConfig
+          else if useMiniConfig then
+            config
+          else
+            writeText "coreboot-config" (generateCorebootKConf evaluatedStructuredConfig.settings)
+        else
+          throw ''
+            Supply one of `config`, `fullConfig` or `structuredConfig`.
+            The variables are mutually exclusive.
+          '';
+
+    in
+    stdenv.mkDerivation {
+      name = "coreboot.rom";
+
+      inherit (toolchain) src version;
+
+      # STRIP used as variable in payloads/libpayload/Makefile.payload
+      # set it to debug like the Makefile.payload does,
+      # fixes (when building i.e. coreinfo.elf payload)
+      # i386-elf-objcopy: unrecognized option '--strip-strip'
+      makeFlags = [ "STRIP=debug" ];
+
+      nativeBuildInputs = [
+        toolchain
+      ];
+
+      postPatch = ''
+        patchShebangs .
+      '';
+
+      configurePhase = ''
+        cp ${configFile} .config
+
+        ${lib.optionalString (!useFullConfig) ''
+          make olddefconfig
+        ''}
+      '';
+
+      enableParallelBuilding = true;
+
+      installPhase = ''
+        mv build/coreboot.rom $out
+      '';
+
+      meta = {
+        inherit (toolchain.meta) homepage license maintainers;
+        description = "Coreboot rom";
+        platforms = [
+          "x86_64-linux"
+          "i686-linux"
+        ];
+      };
+
+      passthru = {
+        configFile = configFile;
+        settings = evaluatedStructuredConfig.settings;
+        tests = { inherit (nixosTests) coreboot; };
+      };
+    };
+
+  # Add files to cbfs ROM using cbfstool
+  cbfs-add =
+    { rom, files }:
+    let
+      mkCommand = key: path: ''
+        cbfstool \
+          "$out" \
+          add \
+          -f ${path} \
+          -n ${key} \
+          -t raw
+      '';
+    in
+    runCommand "cbfs-add-coreboot.rom"
+      {
+        buildInputs = [
+          coreboot-utils
+        ];
+      }
+      ''
+        cp ${rom} $out
+        chmod +w "$out"
+        ${lib.concatStringsSep "\n" (lib.mapAttrsToList mkCommand files)}
+        cbfstool "$out" print
+      '';
+
+  grub2-elf = callPackage ./grub2-elf.nix { };
+in
+{
+  inherit custom cbfs-add grub2-elf;
+  coreinfo = custom {
+    structuredConfig = {
+      CONFIG_PAYLOAD_ELF = lib.kernel.yes;
+      CONFIG_PAYLOAD_FILE = lib.kernel.freeform "payloads/coreinfo/build/coreinfo.elf";
+    };
+  };
+
+  nixosBootTest =
+    let
+      grub2-with-coreinfo-coreboot-rom = custom {
+        structuredConfig = {
+          # NixOS tests default to q35 qemu machine
+          CONFIG_BOARD_EMULATION_QEMU_X86_Q35 = lib.kernel.yes;
+          # include grub2 and coreinfo
+          CONFIG_PAYLOAD_ELF = lib.kernel.yes;
+          CONFIG_PAYLOAD_FILE = lib.kernel.freeform "${grub2-elf}";
+          CONFIG_COREINFO_SECONDARY_PAYLOAD = lib.kernel.yes;
+          # framebuffer support
+          CONFIG_LINEAR_FRAMEBUFFER = lib.kernel.yes;
+          CONFIG_GENERIC_LINEAR_FRAMEBUFFER = lib.kernel.yes;
+        };
+      };
+      grubCfg = writeText "grubCfg" ''
+        serial
+        terminal_input --append serial
+        terminal_output --append serial
+
+        set default="0"
+        set timeout=1
+        menuentry 'load os' --class os {
+          search --set=drive1 --label BOOT
+          configfile ($drive1)/grub/grub.cfg
+        }
+      '';
+    in
+    cbfs-add {
+      rom = grub2-with-coreinfo-coreboot-rom;
+      files = {
+        "etc/grub.cfg" = grubCfg;
+      };
+    };
+}
