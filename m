From: "Peter Hoeg" <peter@hoeg.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/msr-tools: configure maximum power state for Intel CPUs
Date: Mon, 25 Sep 2017 07:03:51 +0000
Message-ID: <29764.patch.de41626f6cb0@nixpkgs.nixlore.dev>
In-Reply-To: <29764@nixpkgs.nixlore.dev>
References: <29764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29764/commits/de41626f6cb0e54396e43cbf1233fbe55e5d6175
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/hardware/cpu/intel-peg.nix | 86 ++++++++++++++++++++++++
 nixos/modules/module-list.nix            |  1 +
 2 files changed, 87 insertions(+)
 create mode 100644 nixos/modules/hardware/cpu/intel-peg.nix

diff --git a/nixos/modules/hardware/cpu/intel-peg.nix b/nixos/modules/hardware/cpu/intel-peg.nix
new file mode 100644
index 000000000000..069a24c9e574
--- /dev/null
+++ b/nixos/modules/hardware/cpu/intel-peg.nix
@@ -0,0 +1,86 @@
+{ config, lib, pkgs, ... }:
+
+with lib;
+
+let
+  cfg = config.hardware.cpu.intel.pegCpu;
+
+  machineConfigs = {
+    dell_latitude_e6x00 = {
+      link = "https://wiki.archlinux.org/index.php/Dell_Latitude_E6x00";
+      read = "44:32 0xCE";
+      write = [
+        "0x199 0x$val"
+        "0x19A 0x0"
+      ];
+    };
+  };
+
+  machine = builtins.getAttr cfg.machine machineConfigs;
+
+  script = pkgs.writeScript "peg-cpu.sh" (with pkgs; ''
+    #!${runtimeShell} -e
+
+    # ${machine.link}
+
+    val=$(${msr-tools}/bin/rdmsr -f ${machine.read})
+
+    while : ; do
+      ${concatStringsSep "\n" (map (r: "${msr-tools}/bin/wrmsr --all ${r}") machine.write)}
+      ${coreutils}/bin/sleep ${cfg.sleepInterval}
+    done
+  '');
+
+in {
+
+  ###### interface
+
+  options = {
+
+    hardware.cpu.intel.pegCpu = {
+      enable = mkOption {
+        default = false;
+        type = types.bool;
+        description = ''
+          Peg the CPU to run at max speed to work around broken throttling. Unless you know that you need this, you probably don't.
+          </para>
+          <para>
+          WARNING: This is likely to harm you computer as it WILL cause it to run significantly hotter!!!
+        '';
+      };
+
+      machine = mkOption {
+        default = null;
+        type = types.nullOr (types.enum (attrNames machineConfigs));
+        description = ''
+          The machine type for which you want to disable throttling by pegging the CPU at the maximum power state.
+        '';
+      };
+
+      sleepInterval = mkOption {
+        default = "0.1";
+        type = types.string;
+        description = ''How long to sleep after reading/writing the registers.'';
+      };
+    };
+  };
+
+
+  ###### implementation
+
+  config = mkIf cfg.pegCpu.enable && cfg.machine != null {
+
+    boot.kernelModules = [ "cpuid" ];
+
+    systemd.services.peg-cpu = {
+      description = "Peg CPU at full speed";
+      wantedBy = [ "multi-user.target" ];
+      serviceConfig = {
+        ExecStart = script;
+        Restart = "on-failure";
+        PrivateNetwork = true;
+        PrivateTmp = true;
+      };
+    };
+  };
+}
diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 56c44a43c6e3..6d865248831e 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -43,6 +43,7 @@
   ./hardware/cpu/amd-microcode.nix
   ./hardware/cpu/intel-microcode.nix
   ./hardware/digitalbitbox.nix
+  ./hardware/cpu/intel-peg.nix
   ./hardware/sensor/iio.nix
   ./hardware/ksm.nix
   ./hardware/ledger.nix
