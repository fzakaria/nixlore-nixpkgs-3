From: "d-brasher" <175485311+d-brasher@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/vfio: init module
Date: Mon, 05 Oct 2026 13:49:36 +0000
Message-ID: <570521.patch.c9789d1cc261@nixpkgs.nixlore.dev>
In-Reply-To: <570521@nixpkgs.nixlore.dev>
References: <570521@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570521/commits/c9789d1cc2613cb5919b4da69fa25c1f62fae4ef
X-GitHub-Login: d-brasher
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../manual/release-notes/rl-2705.section.md   |   2 +
 nixos/modules/module-list.nix                 |   1 +
 nixos/modules/virtualisation/vfio.nix         | 124 ++++++++++++++++++
 nixos/tests/all-tests.nix                     |   1 +
 nixos/tests/vfio.nix                          |  76 +++++++++++
 5 files changed, 204 insertions(+)
 create mode 100644 nixos/modules/virtualisation/vfio.nix
 create mode 100644 nixos/tests/vfio.nix

diff --git a/nixos/doc/manual/release-notes/rl-2705.section.md b/nixos/doc/manual/release-notes/rl-2705.section.md
index ef7f58096dcb..afb231b3673b 100644
--- a/nixos/doc/manual/release-notes/rl-2705.section.md
+++ b/nixos/doc/manual/release-notes/rl-2705.section.md
@@ -26,6 +26,8 @@
 
 - [makima](https://github.com/cyber-sushi/makima), a daemon to remap keyboards, mice, controllers and tablets. Available as [services.makima](#opt-services.makima.enable).
 
+- PCI device passthrough to virtual machines using VFIO. Available as [virtualisation.vfio](#opt-virtualisation.vfio.enable).
+
 ## Backward Incompatibilities {#sec-release-27.05-incompatibilities}
 
 <!-- To avoid merge conflicts, consider adding your item at an arbitrary place in the list instead. -->
diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index ad63f112bda1..23ff69f972c5 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -2143,6 +2143,7 @@
   ./virtualisation/qemu-guest-agent.nix
   ./virtualisation/rosetta.nix
   ./virtualisation/spice-usb-redirection.nix
+  ./virtualisation/vfio.nix
   ./virtualisation/virtualbox-guest.nix
   ./virtualisation/virtualbox-host.nix
   ./virtualisation/vmware-guest.nix
diff --git a/nixos/modules/virtualisation/vfio.nix b/nixos/modules/virtualisation/vfio.nix
new file mode 100644
index 000000000000..cf8a2fd8a189
--- /dev/null
+++ b/nixos/modules/virtualisation/vfio.nix
@@ -0,0 +1,124 @@
+{ lib, config, ... }:
+let
+  cfg = config.virtualisation.vfio;
+
+  vfioModules = [
+    "vfio"
+    "vfio-pci"
+    "vfio_iommu_type1"
+  ];
+
+  mkSoftdeps = drivers: lib.concatStringsSep "\n" (map (d: "softdep ${d} pre: vfio-pci") drivers);
+in
+{
+  options.virtualisation.vfio = {
+    enable = lib.mkEnableOption "VFIO PCI passthrough" // {
+      description = ''
+        Whether to enable PCI device passthrough using VFIO.
+
+        This allows to pass physical PCI devices (typically a GPU) directly
+        to virtual machines.
+
+        Prerequisites:
+          - The hardware must support PCI passthrough (CPU must support hardware
+            virtualization; CPU and motherboard must support IOMMU)
+          - Hardware virtualization and IOMMU are enabled in BIOS
+          - The PCI device is in an IOMMU group without devices required by the host
+          - For Intel CPUs, `intel_iommu=on` must be set in {option}`boot.kernelParams`
+
+        Specify devices to pass with {option}`virtualisation.vfio.pciIDs`.
+
+        ::: {.warning}
+        For GPU passthrough when early modesetting/KMS, Plymouth,
+        or with host GPU drivers in the initrd,
+        {option}`virtualisation.vfio.loadInInitrd` is required to be enabled.
+        This, however, still does not ensure correct ordering of module loading
+        and might not work.
+        :::
+      '';
+    };
+
+    pciIDs = lib.mkOption {
+      type = lib.types.listOf (lib.types.strMatching "^([0-9a-fA-F]{4}):([0-9a-fA-F]{4})$");
+      default = [ ];
+      example = [
+        "10de:2520" # NVIDIA GPU
+        "10de:228e" # NVIDIA audio
+      ];
+      description = ''
+        PCI vendor and device IDs to pass through.
+
+        These IDs can be obtained by running:
+
+        ```bash
+        for g in $(find /sys/kernel/iommu_groups/* -maxdepth 0 -type d | sort -V); do
+            echo "IOMMU Group ''${g##*/}:"
+            for d in $g/devices/*; do
+                echo -e "\t$(lspci -nns ''${d##*/})"
+            done;
+        done;
+        ```
+
+        ::: {.note}
+        All devices in the same IOMMU group must be passed together.
+        :::
+      '';
+    };
+
+    loadInInitrd = lib.mkOption {
+      type = lib.types.bool;
+      default = false;
+      description = ''
+        Load the VFIO kernel modules in the initrd.
+
+        This is necessary for GPU passthrough when early modesetting/KMS,
+        Plymouth, or host GPU drivers are present in the initrd, but may not
+        be sufficient on its own, as it still does not ensure correct ordering
+        of module loading.
+      '';
+    };
+
+    hostDrivers = lib.mkOption {
+      type = lib.types.listOf (lib.types.strMatching "^[A-Za-z0-9_][A-Za-z0-9_-]*$");
+      default = [ ];
+      example = [
+        "nvidia"
+        "amdgpu"
+        "i915"
+      ];
+      description = ''
+        Kernel modules that should load after vfio-pci during normal system startup.
+
+        This helps prevent host drivers from binding to passthrough devices
+        after the initrd phase. It does not affect initrd module loading.
+
+        An alternative is to blacklist these drivers using
+        {option}`boot.blacklistedKernelModules`.
+      '';
+    };
+  };
+
+  config = lib.mkIf cfg.enable {
+
+    warnings = lib.optional (cfg.pciIDs == [ ]) ''
+      virtualisation.vfio is enabled but no PCI IDs were specified.
+      No devices will be bound to vfio-pci.
+    '';
+
+    boot = {
+      kernelModules = vfioModules;
+
+      # NOTE: this does not ensure correct module ordering in initrd
+      initrd.kernelModules = lib.mkIf cfg.loadInInitrd vfioModules;
+
+      extraModprobeConfig = lib.mkIf (cfg.hostDrivers != [ ]) (lib.mkAfter (mkSoftdeps cfg.hostDrivers));
+
+      kernelParams = lib.mkIf (cfg.pciIDs != [ ]) [
+        "vfio-pci.ids=${lib.concatStringsSep "," cfg.pciIDs}"
+      ];
+    };
+
+  };
+
+  meta.maintainers = with lib.maintainers; [ d-brasher ];
+}
diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 52cee55594b9..dbe51bff7ec4 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -2027,6 +2027,7 @@ in
   velocity = runTest ./velocity.nix;
   vengi-tools = runTest ./vengi-tools.nix;
   veroroute = runTest ./veroroute.nix;
+  vfio = runTest ./vfio.nix;
   victorialogs = import ./victorialogs { inherit runTest; };
   victoriametrics = import ./victoriametrics { inherit runTest; };
   victoriatraces = import ./victoriatraces { inherit runTest; };
diff --git a/nixos/tests/vfio.nix b/nixos/tests/vfio.nix
new file mode 100644
index 000000000000..f84a1b89e58a
--- /dev/null
+++ b/nixos/tests/vfio.nix
@@ -0,0 +1,76 @@
+{ lib, ... }:
+let
+  pciID = "1b36:0005"; # Specific to `pci-testdev` device type
+  pciAddr = "0b.0";
+
+  baseNode = {
+    virtualisation.qemu.options = [
+      # IOMMU is supported only on q35
+      "-machine"
+      "q35"
+      # IOMMU emulation
+      "-device"
+      "amd-iommu"
+      # Virtual PCI device
+      "-device"
+      "pci-testdev,addr=${pciAddr}"
+    ];
+
+    virtualisation.vfio = {
+      enable = true;
+      pciIDs = [ pciID ];
+      hostDrivers = [ "fake_driver" ];
+    };
+  };
+in
+{
+  name = "vfio";
+  meta.maintainers = with lib.maintainers; [ d-brasher ];
+
+  nodes = {
+    machine = baseNode;
+    initrdMachine =
+      { config, ... }:
+      {
+        imports = [ baseNode ];
+        virtualisation.vfio.loadInInitrd = true;
+
+        # Pass path of initrd in store
+        environment.etc."initrd-path".text = "${config.system.build.initialRamdisk}";
+      };
+  };
+
+  testScript = ''
+    start_all()
+
+    for vm in [machine, initrdMachine]:
+      with subtest(f"{vm.name}: test if virtual pci device exists"):
+        device = vm.succeed(
+          "grep -l 'PCI_ID=${lib.strings.toUpper pciID}' "
+          "/sys/bus/pci/devices/*/uevent"
+        ).strip().removesuffix("/uevent")
+        vm.succeed(f"test $(basename $(readlink {device}/driver)) = vfio-pci")
+
+      with subtest(f"{vm.name}: test if kernelParams contains vfio-pci.ids"):
+        vm.succeed("grep -w vfio-pci.ids=${pciID} /proc/cmdline")
+
+      with subtest(f"{vm.name}: test if VFIO kernel modules are loaded"):
+        vm.succeed("test -d /sys/module/vfio")
+        vm.succeed("test -d /sys/module/vfio_pci")
+
+      with subtest(f"{vm.name}: test if softdep line is in modprobe config"):
+        vm.succeed(
+          "grep -R 'softdep fake_driver pre: vfio-pci' /etc/modprobe.d"
+        )
+
+      with subtest(f"{vm.name}: test if vfio-pci is bound to pci device"):
+        vm.succeed(
+          "readlink /sys/bus/pci/devices/0000:00:${pciAddr}/driver | grep vfio-pci"
+        )
+
+    with subtest("initrdMachine: test if VFIO modules are present in initrd"):
+      initrdMachine.succeed("mkdir -p /tmp/initrd && zstdcat $(cat /etc/initrd-path)/initrd | cpio -id -D /tmp/initrd")
+      initrdMachine.succeed("find /tmp/initrd/ -name 'vfio.ko*' | grep -q .")
+      initrdMachine.succeed("find /tmp/initrd/ -name 'vfio-pci.ko*' | grep -q .")
+  '';
+}
