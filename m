From: "Birk Skyum" <birk.skyum@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] nixos/fastrpc: init module
Date: Sun, 29 Nov 2026 21:15:39 +0000
Message-ID: <595228.patch.f2c69d70c5e2@nixpkgs.nixlore.dev>
In-Reply-To: <595228@nixpkgs.nixlore.dev>
References: <595228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595228/commits/f2c69d70c5e23c9697ce716c7ac2d8a0800d8912
X-GitHub-Login: birkskyum
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Codex (GPT-6.3 Astra)
Assisted-by: Claude Code (Claude Opus 5.6)
---
 nixos/doc/manual/redirects.json               |   3 +
 .../manual/release-notes/rl-2705.section.md   |   2 +
 nixos/modules/module-list.nix                 |   1 +
 nixos/modules/services/hardware/fastrpc.md    |  41 ++++
 nixos/modules/services/hardware/fastrpc.nix   | 212 ++++++++++++++++++
 5 files changed, 259 insertions(+)
 create mode 100644 nixos/modules/services/hardware/fastrpc.md
 create mode 100644 nixos/modules/services/hardware/fastrpc.nix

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
index 000000000000..a59bb7838f0d
--- /dev/null
+++ b/nixos/modules/services/hardware/fastrpc.md
@@ -0,0 +1,41 @@
+# Qualcomm FastRPC {#module-services-fastrpc}
+
+```nix
+{ pkgs, ... }:
+let
+  socPackage = pkgs.runCommand "soc-package" { nativeBuildInputs = [ pkgs._7zz ]; } ''
+    7zz x -y ${./SOCPackage.exe} -o"$out"
+  '';
+in
+{
+  services.fastrpc = {
+    enable = true;
+    domains.cdsp = {
+      payloadDirs = [ "${socPackage}/QualcommBSP/NPU/qcnspmcdm8480/CDSP" ];
+      arch = "v81";
+    };
+  };
+
+  users.users.alice.extraGroups = [ "fastrpc" ];
+}
+```
+
+[FastRPC](https://github.com/qualcomm/fastrpc) lets applications use Qualcomm Hexagon digital signal processors (DSPs).
+You need a kernel with FastRPC support and the DSP shells and libraries matching your board's firmware.
+
+The example unpacks the SoC driver package that ASUS publishes for the Zenbook A16 (UX3607OA) and gives the user `alice` access to the non-secure devices.
+The directory names differ between boards.
+Point {option}`services.fastrpc.domains.cdsp.payloadDirs` to the directory that contains `fastrpc_shell_3`.
+
+Each domain accepts several directories, so you can add the DSP libraries of an application next to those of the board.
+Two directories of one domain must not contain the same file.
+
+FastRPC selects its configuration by the model in the running device tree.
+The `fastrpc-config` service reads the model at boot, so you do not have to set it.
+
+If the kernel cannot report a DSP's architecture, set a fallback with the `arch` option of that domain.
+
+Dynamic user process domains work without a system listener.
+For boards that require a compute DSP listener, set {option}`services.fastrpc.domains.cdsp.listeners.root.enable`.
+The listener starts when the corresponding device appears.
+Audio and sensors have separate listeners and require board-specific setup.
diff --git a/nixos/modules/services/hardware/fastrpc.nix b/nixos/modules/services/hardware/fastrpc.nix
new file mode 100644
index 000000000000..7ff0542699d7
--- /dev/null
+++ b/nixos/modules/services/hardware/fastrpc.nix
@@ -0,0 +1,212 @@
+{
+  config,
+  lib,
+  pkgs,
+  utils,
+  ...
+}:
+let
+  cfg = config.services.fastrpc;
+
+  rootDaemonUnits = {
+    adsp = "adsprpcd";
+    cdsp = "cdsprpcd";
+    cdsp1 = "cdsp1rpcd";
+    gdsp0 = "gdsp0rpcd";
+    gdsp1 = "gdsp1rpcd";
+    sdsp = "sdsprpcd";
+  };
+  archDomains = [
+    "adsp"
+    "cdsp"
+    "mdsp"
+    "sdsp"
+  ];
+  domainNames = lib.unique (lib.attrNames rootDaemonUnits ++ archDomains);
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
+  model = "/sys/firmware/devicetree/base/model";
+  machineConfig = (pkgs.formats.json { }).generate "fastrpc-machine.json" (
+    {
+      DSP_LIBRARY_PATH = "fastrpc/dsp";
+    }
+    // lib.concatMapAttrs (
+      domain: { arch, ... }: lib.optionalAttrs (arch != null) { "${lib.toUpper domain}_ARCH" = arch; }
+    ) (lib.getAttrs archDomains cfg.domains)
+  );
+
+  payloadDirs = lib.filterAttrs (_: dirs: dirs != [ ]) (
+    lib.mapAttrs (_: domain: domain.payloadDirs) cfg.domains
+  );
+  dspLibraries = pkgs.runCommand "fastrpc-dsp-libraries" { } (
+    lib.concatMapAttrsStringSep "" (domain: dirs: ''
+      mkdir -p "$out/${domain}"
+      ${lib.concatMapStrings (dir: ''
+        cp -rsL --no-preserve=mode --update=none-fail "${dir}/." "$out/${domain}/"
+      '') dirs}
+    '') payloadDirs
+  );
+
+  listenerServices =
+    lib.mapAttrs' (domain: unit: lib.nameValuePair unit { wantedBy = deviceUnits domain; }) (
+      lib.filterAttrs (domain: _: cfg.domains.${domain}.listeners.root.enable) rootDaemonUnits
+    )
+    // lib.optionalAttrs cfg.domains.adsp.listeners.audioPd.enable {
+      adsprpcd_audiopd.wantedBy = deviceUnits "adsp";
+    }
+    // lib.optionalAttrs cfg.domains.adsp.listeners.sensorsPd.enable {
+      adsprpcd_sensorspd = {
+        description = "FastRPC ADSP Sensors PD listener";
+        wantedBy = deviceUnits "adsp";
+        after = deviceUnits "adsp";
+        unitConfig.ConditionPathExists = map (device: "|${device}") (daemonDevices "adsp");
+        serviceConfig = {
+          Type = "exec";
+          ExecStart = "${lib.getExe' cfg.package "adsprpcd"} sensorspd adsp";
+          Restart = "on-failure";
+          RestartSec = 5;
+          RestartForceExitStatus = "SIGTERM";
+          RestartPreventExitStatus = "2 32";
+        };
+      };
+    };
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
+    domains = lib.genAttrs domainNames (
+      domain:
+      {
+        payloadDirs = lib.mkOption {
+          type = lib.types.listOf lib.types.path;
+          default = [ ];
+          apply = lib.unique;
+          example = lib.literalExpression ''
+            [ "''${socPackage}/QualcommBSP/NPU/qcnspmcdm8480/CDSP" ]
+          '';
+          description = ''
+            Directories containing FastRPC shells and DSP libraries for this
+            domain. Multiple directories are merged, with duplicate file paths
+            rejected. Paths inside Nix package outputs keep the payloads in the
+            system closure.
+          '';
+        };
+      }
+      // lib.optionalAttrs (lib.elem domain archDomains) {
+        arch = lib.mkOption {
+          # FastRPC stores the prefix, hex digits and terminating NUL in eight bytes.
+          type = lib.types.nullOr (lib.types.strMatching "v[0-9a-f]{1,6}");
+          default = null;
+          example = if domain == "cdsp" then "v81" else "v60";
+          description = ''
+            Fallback Hexagon architecture for ${lib.toUpper domain} when the kernel
+            cannot report `ARCH_VER`. Leave unset to omit `${lib.toUpper domain}_ARCH`
+            from the machine configuration.
+          '';
+        };
+      }
+      // lib.optionalAttrs (rootDaemonUnits ? ${domain}) {
+        listeners = {
+          root.enable = lib.mkEnableOption "the FastRPC ${domain} root/static-PD listener";
+        }
+        // lib.optionalAttrs (domain == "adsp") {
+          audioPd.enable = lib.mkEnableOption ''
+            the ADSP Audio PD listener. Enable only with the required DSP payload,
+            audio modules, and reserved FastRPC remote heap
+          '';
+
+          sensorsPd.enable = lib.mkEnableOption ''
+            the ADSP Sensors PD listener. Enable only after installing and
+            initializing the board's sensor configuration and registry
+          '';
+        };
+      }
+    );
+  };
+
+  config = lib.mkIf cfg.enable {
+    assertions = [
+      {
+        assertion = config.hardware.deviceTree.enable;
+        message = "FastRPC requires hardware.deviceTree.enable = true.";
+      }
+      {
+        assertion = payloadDirs != { };
+        message = ''
+          At least one services.fastrpc.domains.<domain>.payloadDirs entry
+          must be nonempty when FastRPC is enabled.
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
+      # FastRPC only reads regular files in conf.d, so link the directory.
+      "qcom/conf.d".source = "/run/fastrpc";
+      "qcom/fastrpc/dsp".source = dspLibraries;
+    };
+
+    systemd.services = listenerServices // {
+      fastrpc-config = {
+        description = "FastRPC machine configuration";
+        wantedBy = [ "sysinit.target" ];
+        requiredBy = [ "sysinit-reactivation.target" ];
+        before = [
+          "sysinit.target"
+          "sysinit-reactivation.target"
+          "shutdown.target"
+        ];
+        conflicts = [ "shutdown.target" ];
+        unitConfig = {
+          DefaultDependencies = false;
+          ConditionPathExists = model;
+        };
+        serviceConfig = {
+          Type = "oneshot";
+          RemainAfterExit = true;
+          RuntimeDirectory = "fastrpc";
+        };
+        # FastRPC looks up its settings by the running device tree's model.
+        # JSON is valid YAML.
+        script = ''
+          ${lib.getExe pkgs.jq} --rawfile model ${model} \
+            '{ machines: { ($model | rtrimstr("\u0000")): . } }' \
+            ${machineConfig} > /run/fastrpc/fastrpc.yaml
+        '';
+      };
+    };
+  };
+}
