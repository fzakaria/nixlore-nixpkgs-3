From: "Birk Skyum" <birk.skyum@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] nixos/fastrpc: init module
Date: Sun, 29 Nov 2026 21:15:39 +0000
Message-ID: <595228.patch.8543b2083184@nixpkgs.nixlore.dev>
In-Reply-To: <595228@nixpkgs.nixlore.dev>
References: <595228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595228/commits/8543b2083184c24fb9f98b6c15a13d7cef58ae5e
X-GitHub-Login: birkskyum
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261129211539.k9cZcxXg8ZIrL3RO00ydwe5fmrNTlWrFKOBf1vDdmdE@z>

Assisted-by: Codex (GPT-6.3 Astra)
---
 nixos/doc/manual/redirects.json               |   3 +
 .../manual/release-notes/rl-2705.section.md   |   2 +
 nixos/modules/module-list.nix                 |   1 +
 nixos/modules/services/hardware/fastrpc.md    |  27 +++
 nixos/modules/services/hardware/fastrpc.nix   | 224 ++++++++++++++++++
 nixos/tests/all-tests.nix                     |   5 +
 nixos/tests/fastrpc.nix                       |  88 +++++++
 pkgs/by-name/fa/fastrpc/package.nix           |   2 +
 8 files changed, 352 insertions(+)
 create mode 100644 nixos/modules/services/hardware/fastrpc.md
 create mode 100644 nixos/modules/services/hardware/fastrpc.nix
 create mode 100644 nixos/tests/fastrpc.nix

diff --git a/nixos/doc/manual/redirects.json b/nixos/doc/manual/redirects.json
index de92e9508fc2..547ef7149b21 100644
--- a/nixos/doc/manual/redirects.json
+++ b/nixos/doc/manual/redirects.json
@@ -1900,6 +1900,9 @@
   "module-services-postgresql-target-vs-service": [
     "index.html#module-services-postgresql-target-vs-service"
   ],
+  "module-services-fastrpc": [
+    "index.html#module-services-fastrpc"
+  ],
   "module-services-foundationdb": [
     "index.html#module-services-foundationdb"
   ],
diff --git a/nixos/doc/manual/release-notes/rl-2705.section.md b/nixos/doc/manual/release-notes/rl-2705.section.md
index 2a3ad5109485..5907e02661ca 100644
--- a/nixos/doc/manual/release-notes/rl-2705.section.md
+++ b/nixos/doc/manual/release-notes/rl-2705.section.md
@@ -12,6 +12,8 @@
 
 - [playit.gg](https://playit.gg), a tunnel service that exposes local game servers on the internet without port forwarding. Available as [services.playit](#opt-services.playit.enable).
 
+- [FastRPC](https://github.com/qualcomm/fastrpc), a userspace interface to Qualcomm Hexagon DSPs. Available as [services.fastrpc](#opt-services.fastrpc.enable).
+
 - [Cloud Foundry CLI](https://github.com/cloudfoundry/cli), the command line client for Cloud Foundry, with declarative plugin management. Available as [programs.cloudfoundry-cli](#opt-programs.cloudfoundry-cli.enable).
 
 - [LiberaForms](https://liberaforms.org), a libre software tool for creating online forms. Available as [services.liberaforms](#opt-services.liberaforms.enable).
diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 34952319ab8b..382f36401622 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -716,6 +716,7 @@
   ./services/hardware/dell-bios-fan-control.nix
   ./services/hardware/display.nix
   ./services/hardware/fancontrol.nix
+  ./services/hardware/fastrpc.nix
   ./services/hardware/framework-control.nix
   ./services/hardware/freefall.nix
   ./services/hardware/fwupd.nix
diff --git a/nixos/modules/services/hardware/fastrpc.md b/nixos/modules/services/hardware/fastrpc.md
new file mode 100644
index 000000000000..4bf7ffc9d36c
--- /dev/null
+++ b/nixos/modules/services/hardware/fastrpc.md
@@ -0,0 +1,27 @@
+# Qualcomm FastRPC {#module-services-fastrpc}
+
+[FastRPC](https://github.com/qualcomm/fastrpc) lets applications use Qualcomm Hexagon digital signal processors (DSPs).
+You need a kernel with FastRPC support and the DSP shells and libraries matching your board's firmware.
+
+Supply a local package with one directory per DSP domain, for example `lib/dsp/cdsp/`.
+The following configuration uses the model from the device tree selected by {option}`hardware.deviceTree.name` and gives the user `alice` access to the non-secure devices.
+
+```nix
+{ pkgs, ... }:
+{
+  services.fastrpc = {
+    enable = true;
+    boardPackage = pkgs.callPackage ./board-dsp.nix { };
+  };
+
+  users.users.alice.extraGroups = [ "fastrpc" ];
+}
+```
+
+If the bootloader selects the device tree, set {option}`services.fastrpc.machineName` to the exact model from `/proc/device-tree/model`.
+Use {option}`services.fastrpc.extraDspPackages` to add application libraries to individual domains.
+
+Dynamic user process domains work without a system listener.
+For boards that require a compute DSP listener, set `services.fastrpc.rootDaemons = [ "cdsp" ];`.
+The listener starts when the corresponding device appears.
+Audio and sensors have separate options and require board-specific setup.
diff --git a/nixos/modules/services/hardware/fastrpc.nix b/nixos/modules/services/hardware/fastrpc.nix
new file mode 100644
index 000000000000..46d25dd63133
--- /dev/null
+++ b/nixos/modules/services/hardware/fastrpc.nix
@@ -0,0 +1,224 @@
+# SPDX-FileCopyrightText: 2026 dmfrpro
+# SPDX-License-Identifier: MIT
+# Adapted from https://github.com/dmfrpro/glymur-hardware/blob/5f653115a6431af0ad6fe34da5dd8604ab7219c8/modules/fastrpc.nix
+
+{
+  config,
+  lib,
+  pkgs,
+  utils,
+  ...
+}:
+let
+  cfg = config.services.fastrpc;
+  dt = config.hardware.deviceTree;
+
+  rootDaemonUnits = {
+    adsp = "adsprpcd";
+    cdsp = "cdsprpcd";
+    cdsp1 = "cdsp1rpcd";
+    gdsp0 = "gdsp0rpcd";
+    gdsp1 = "gdsp1rpcd";
+    sdsp = "sdsprpcd";
+  };
+
+  daemonDevices = domain: [
+    "/dev/fastrpc-${domain}"
+    "/dev/fastrpc-${domain}-secure"
+  ];
+  deviceUnits =
+    domain: map (device: "${utils.escapeSystemdPath device}.device") (daemonDevices domain);
+
+  # Keep upstream permissions and device tags, but let wantedBy select listeners.
+  udevRules = pkgs.runCommand "fastrpc-udev-rules" { } ''
+    mkdir -p "$out/lib/udev/rules.d"
+    rules="$out/lib/udev/rules.d/60-fastrpc.rules"
+    sed -E '/^#/d; s/, (PROGRAM==|ENV\{SYSTEMD_WANTS\}).*$//' \
+      ${cfg.package}/lib/udev/rules.d/60-fastrpc.rules > "$rules"
+    if grep -F SYSTEMD_WANTS "$rules"; then
+      echo "Unexpected FastRPC listener activation rule" >&2
+      exit 1
+    fi
+  '';
+
+  yamlFor = model: ''
+    machines:
+      ${model}:
+        DSP_LIBRARY_PATH: fastrpc/dsp
+  '';
+
+  configurationFile =
+    if cfg.machineName != null then
+      pkgs.writeText "fastrpc.yaml" (yamlFor (builtins.toJSON cfg.machineName))
+    else if dt.enable && dt.name != null && dt.package != null then
+      pkgs.runCommand "fastrpc.yaml"
+        {
+          nativeBuildInputs = [
+            pkgs.buildPackages.dtc
+            pkgs.buildPackages.jq
+          ];
+        }
+        ''
+          model="$(fdtget ${lib.escapeShellArg "${dt.package}/${dt.name}"} / model)"
+          test -n "$model"
+          quoted="$(printf %s "$model" | jq -Rs .)"
+          cat > "$out" <<EOF
+          ${lib.trim (yamlFor "$quoted")}
+          EOF
+        ''
+    else
+      null;
+
+  dspLibraries =
+    if cfg.extraDspPackages == { } then
+      "${cfg.boardPackage}/lib/dsp"
+    else
+      pkgs.runCommand "fastrpc-dsp-libraries" { } (
+        ''
+          cp -rsL --no-preserve=mode ${cfg.boardPackage}/lib/dsp "$out"
+        ''
+        + lib.concatMapAttrsStringSep "" (
+          domain: packages:
+          lib.concatMapStrings (package: ''
+            mkdir -p "$out/${domain}"
+            cp -rsL --no-preserve=mode --update=none-fail \
+              "${package}/lib/dsp/${domain}/." "$out/${domain}/"
+          '') packages
+        ) cfg.extraDspPackages
+      );
+
+  rootServices = lib.listToAttrs (
+    map (domain: {
+      name = rootDaemonUnits.${domain};
+      value.wantedBy = deviceUnits domain;
+    }) cfg.rootDaemons
+  );
+in
+{
+  meta = {
+    doc = ./fastrpc.md;
+    maintainers = with lib.maintainers; [
+      birkskyum
+      dmfrpro
+    ];
+  };
+
+  options.services.fastrpc = {
+    enable = lib.mkEnableOption "Qualcomm FastRPC userspace";
+
+    package = lib.mkPackageOption pkgs "fastrpc" { };
+
+    boardPackage = lib.mkOption {
+      type = lib.types.nullOr lib.types.package;
+      default = null;
+      example = lib.literalExpression "pkgs.callPackage ./board-dsp.nix { }";
+      description = ''
+        Package containing the board's firmware-matched DSP shells and libraries
+        under `lib/dsp`, with one subdirectory per DSP domain.
+        Required when FastRPC is enabled.
+      '';
+    };
+
+    extraDspPackages = lib.mkOption {
+      type = lib.types.addCheck (lib.types.attrsOf (lib.types.listOf lib.types.package)) (
+        packages: lib.all (domain: builtins.match "[a-z][a-z0-9]*" domain != null) (lib.attrNames packages)
+      );
+      default = { };
+      apply = lib.mapAttrs (_: lib.unique);
+      example = lib.literalExpression ''
+        { cdsp = [ (pkgs.callPackage ./video-dsp.nix { }) ]; }
+      '';
+      description = ''
+        Additional DSP libraries by domain. Each package provides its libraries
+        under `lib/dsp/<domain>`. Files must have unique names within a domain.
+      '';
+    };
+
+    machineName = lib.mkOption {
+      type = lib.types.nullOr lib.types.nonEmptyStr;
+      default = null;
+      example = "ASUS Zenbook A16 (UX3607OA)";
+      description = ''
+        Exact device tree model used for the FastRPC machine entry. By default,
+        the model is read from the device tree selected by
+        {option}`hardware.deviceTree.name`.
+      '';
+    };
+
+    rootDaemons = lib.mkOption {
+      type = lib.types.listOf (lib.types.enum (lib.attrNames rootDaemonUnits));
+      default = [ ];
+      apply = lib.unique;
+      example = [ "cdsp" ];
+      description = ''
+        DSP domains whose root process domain listeners should start when
+        their device nodes appear. Dynamic user process domains do not require
+        these listeners.
+      '';
+    };
+
+    audioPd.enable = lib.mkEnableOption ''
+      the ADSP Audio PD listener. Enable only with the required DSP payload,
+      audio modules, and reserved FastRPC remote heap
+    '';
+
+    sensorsPd.enable = lib.mkEnableOption ''
+      the ADSP Sensors PD listener. Enable only after installing and
+      initializing the board's sensor configuration and registry
+    '';
+  };
+
+  config = lib.mkIf cfg.enable {
+    assertions = [
+      {
+        assertion = cfg.boardPackage != null;
+        message = "services.fastrpc.boardPackage must be set when FastRPC is enabled.";
+      }
+      {
+        assertion = configurationFile != null;
+        message = ''
+          FastRPC requires services.fastrpc.machineName or an explicit
+          hardware.deviceTree.name with hardware.deviceTree.enable.
+        '';
+      }
+    ];
+
+    users.groups.fastrpc = { };
+    services.udev.packages = [ udevRules ];
+    systemd.packages = [ cfg.package ];
+    environment.systemPackages = [ cfg.package ];
+
+    environment.etc = {
+      "qcom/conf.d/fastrpc.yaml" = lib.mkIf (configurationFile != null) {
+        source = configurationFile;
+        # FastRPC only reads regular files (DT_REG) in conf.d.
+        mode = "0444";
+      };
+      "qcom/fastrpc/dsp" = lib.mkIf (cfg.boardPackage != null) {
+        source = dspLibraries;
+      };
+    };
+
+    systemd.services =
+      rootServices
+      // lib.optionalAttrs cfg.audioPd.enable {
+        adsprpcd_audiopd.wantedBy = deviceUnits "adsp";
+      }
+      // lib.optionalAttrs cfg.sensorsPd.enable {
+        adsprpcd_sensorspd = {
+          description = "FastRPC ADSP Sensors PD listener";
+          wantedBy = deviceUnits "adsp";
+          after = deviceUnits "adsp";
+          unitConfig.ConditionPathExists = map (device: "|${device}") (daemonDevices "adsp");
+          serviceConfig = {
+            Type = "exec";
+            ExecStart = "${lib.getExe' cfg.package "adsprpcd"} sensorspd adsp";
+            Restart = "on-failure";
+            RestartSec = 5;
+            RestartForceExitStatus = "SIGTERM";
+            RestartPreventExitStatus = "2 32";
+          };
+        };
+      };
+  };
+}
diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 945eb45b44ae..0b9cc0c06a25 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -646,6 +646,11 @@ in
   fancontrol = runTest ./fancontrol.nix;
   fanout = runTest ./fanout.nix;
   fastnetmon-advanced = runTest ./fastnetmon-advanced.nix;
+  fastrpc =
+    if system == "aarch64-linux" then
+      pkgsLinux.callPackage ./fastrpc.nix { inherit evalSystem; }
+    else
+      { };
   fcitx5 = runTest ./fcitx5;
   fcron = runTest ./fcron.nix;
   fedimintd = runTest ./fedimintd.nix;
diff --git a/nixos/tests/fastrpc.nix b/nixos/tests/fastrpc.nix
new file mode 100644
index 000000000000..a824aa2f396e
--- /dev/null
+++ b/nixos/tests/fastrpc.nix
@@ -0,0 +1,88 @@
+{
+  evalSystem,
+  runCommand,
+  dtc,
+  fastrpc,
+}:
+let
+  boardPackage = runCommand "fastrpc-test-board" { } ''
+    mkdir -p "$out/lib/dsp/cdsp"
+    echo board > "$out/lib/dsp/cdsp/shell"
+  '';
+  application = runCommand "fastrpc-test-application" { } ''
+    mkdir -p "$out/lib/dsp/"{adsp,cdsp}
+    touch "$out/lib/dsp/adsp/unselected"
+    echo application > "$out/lib/dsp/cdsp/library"
+  '';
+  model = ''Test board: "ARM"'';
+  configure =
+    module:
+    (evalSystem {
+      imports = [ module ];
+      system.stateVersion = "26.11";
+      documentation.enable = false;
+      services.fastrpc = {
+        enable = true;
+        inherit boardPackage;
+      };
+    }).config;
+  defaults = configure { services.fastrpc.machineName = model; };
+  selected = configure {
+    hardware.deviceTree = {
+      enable = true;
+      name = "board.dtb";
+      dtbSource = runCommand "fastrpc-test-dtb" { nativeBuildInputs = [ dtc ]; } ''
+        mkdir -p "$out"
+        dtc -I dts -O dtb -o "$out/board.dtb" <<'EOF'
+        /dts-v1/;
+        / { model = ${builtins.toJSON model}; };
+        EOF
+      '';
+    };
+    services.fastrpc = {
+      extraDspPackages.cdsp = [ application ];
+      rootDaemons = [ "cdsp" ];
+      audioPd.enable = true;
+      sensorsPd.enable = true;
+    };
+  };
+  yaml = config: config.environment.etc."qcom/conf.d/fastrpc.yaml";
+  etc = selected.environment.etc;
+in
+assert defaults.users.groups ? fastrpc;
+assert (yaml selected).mode == "0444";
+runCommand "fastrpc-nixos-test"
+  {
+    meta = { inherit (fastrpc.meta) maintainers platforms; };
+  }
+  ''
+    test -f ${defaults.environment.etc."qcom/fastrpc/dsp".source}/cdsp/shell
+    cmp ${(yaml defaults).source} ${(yaml selected).source}
+    grep -F '${builtins.toJSON model}:' ${(yaml selected).source}
+    grep -F 'DSP_LIBRARY_PATH: fastrpc/dsp' ${(yaml selected).source}
+
+    dsp=${etc."qcom/fastrpc/dsp".source}
+    test "$(cat "$dsp/cdsp/shell")" = board
+    test "$(cat "$dsp/cdsp/library")" = application
+    test ! -e "$dsp/adsp/unselected"
+
+    rules=${etc."udev/rules.d".source}/60-fastrpc.rules
+    grep -qF 'GROUP="fastrpc", MODE="0640", TAG+="systemd"' "$rules"
+    grep -F 'setfacl -m g:fastrpc:rw' "$rules"
+    if grep -E 'SYSTEMD_WANTS|PROGRAM==' "$rules"; then
+      exit 1
+    fi
+
+    units=${etc."systemd/system".source}
+    defaultUnits=${defaults.environment.etc."systemd/system".source}
+    test -z "$(find "$defaultUnits" -path '*device.wants/*rpcd*.service')"
+    for suffix in "" '\x2dsecure'; do
+      cdsp="$units/dev-fastrpc\x2dcdsp$suffix.device.wants"
+      adsp="$units/dev-fastrpc\x2dadsp$suffix.device.wants"
+      grep -F 'ExecStart=${fastrpc}/bin/cdsprpcd' "$cdsp/cdsprpcd.service"
+      grep -F 'ExecStart=${fastrpc}/bin/adsprpcd audiopd' "$adsp/adsprpcd_audiopd.service"
+      grep -F 'ExecStart=${fastrpc}/bin/adsprpcd sensorspd adsp' "$adsp/adsprpcd_sensorspd.service"
+      test ! -e "$adsp/adsprpcd.service"
+    done
+    touch "$out"
+  ''
diff --git a/pkgs/by-name/fa/fastrpc/package.nix b/pkgs/by-name/fa/fastrpc/package.nix
index 5a70752ed44c..eed023af74f0 100644
--- a/pkgs/by-name/fa/fastrpc/package.nix
+++ b/pkgs/by-name/fa/fastrpc/package.nix
@@ -12,6 +12,7 @@
   runtimeShell,
   udevCheckHook,
   nix-update-script,
+  nixosTests,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -93,6 +94,7 @@ stdenv.mkDerivation (finalAttrs: {
   doInstallCheck = true;
 
   passthru = {
+    tests.nixos = nixosTests.fastrpc;
     tests.consumer =
       runCommandCC "fastrpc-consumer"
         {
