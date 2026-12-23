From: "cinereal" <cinereal@riseup.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] nixos/testing: add `rewindvms`
Date: Wed, 23 Dec 2026 11:09:07 +0000
Message-ID: <606353.patch.a8777d734a64@nixpkgs.nixlore.dev>
In-Reply-To: <606353@nixpkgs.nixlore.dev>
References: <606353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606353/commits/a8777d734a640e855cab49faebbe728ebf0e1de8
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add test option `rewindvms` to make NixOS tests with a machine run in Rewind VM,
which uses a deterministic run-time. Test attribute `<test>.<cpu-vendor>.<seed>`
selects the CPU vendor and the seed, such as `rewind.amd.0`.
Running these needs system features `kvm` and `rewind-<cpu-vendor>`.
The test script, network and extra `containers` live inside the same VM.

Limitations include:

- A test with `rewindvms` (max 1) supports no `nodes`.
- Kernel modules are not supported.

Assisted-by: Claude:claude-opus-5-6
---
 .../writing-nixos-tests.section.md            |  35 +++++
 nixos/doc/manual/redirects.json               |  27 ++++
 .../manual/release-notes/rl-2705.section.md   |   2 +
 .../lib/test-driver/src/test_driver/driver.py |  38 ++++-
 .../src/test_driver/machine/__init__.py       | 103 ++++++++++++-
 nixos/lib/test-script-prepend.py              |   7 +-
 nixos/lib/testing/default.nix                 |   1 +
 nixos/lib/testing/driver-configuration.nix    |   3 +
 nixos/lib/testing/driver.nix                  |   5 +-
 nixos/lib/testing/nodes.nix                   | 103 +++++++++++--
 nixos/lib/testing/rewind.nix                  | 143 ++++++++++++++++++
 nixos/lib/testing/run.nix                     |   6 +-
 nixos/lib/testing/testScript.nix              |   2 +-
 nixos/tests/all-tests.nix                     |   3 +
 .../nixos-test-driver/rewind-containers.nix   |  20 +++
 .../nixos-test-driver/rewind-miniflux.nix     |  33 ++++
 nixos/tests/nixos-test-driver/rewind.nix      |  18 +++
 17 files changed, 528 insertions(+), 21 deletions(-)
 create mode 100644 nixos/lib/testing/rewind.nix
 create mode 100644 nixos/tests/nixos-test-driver/rewind-containers.nix
 create mode 100644 nixos/tests/nixos-test-driver/rewind-miniflux.nix
 create mode 100644 nixos/tests/nixos-test-driver/rewind.nix

diff --git a/nixos/doc/manual/development/writing-nixos-tests.section.md b/nixos/doc/manual/development/writing-nixos-tests.section.md
index cbe6454008cd..5f674c68fe43 100644
--- a/nixos/doc/manual/development/writing-nixos-tests.section.md
+++ b/nixos/doc/manual/development/writing-nixos-tests.section.md
@@ -196,6 +196,41 @@ Use the Nix option
 and/or the module [`programs.nix-required-mounts`](#opt-programs.nix-required-mounts.enable) on the host
 to add additional paths to the sandbox.
 
+#### Running tests in Rewind VM {#ssec-nixos-test-rewind}
+
+A machine in [`rewindvms`](#test-opt-rewindvms) runs in [Rewind VM](https://github.com/fzakaria/rewindvm), a deterministic VM.
+The VM boots the system of the machine, and the test script runs as root in that system.
+Each run of the test on the same [`rewind.vm`](#test-opt-rewind.vm) gives the same result, so a test that fails because of a race fails each time.
+Use a different seed or `rewind.vm.schedule` to try a different run.
+
+```nix
+{
+  rewindvms.machine = {
+    services.openssh.enable = true;
+  };
+}
+```
+
+To run the test, build its attribute `<vendor>.<seed>`, where `<vendor>` is the CPU vendor of the builder, `amd` or `intel`, and `<seed>` is a number from 0 to 16:
+
+```ShellSession
+$ nix-build -A nixosTests.nixos-test-driver.rewind.amd.0
+```
+
+The VM runs one system, so `rewindvms` can have just one machine, and the test has no `nodes`.
+The [`containers`](#test-opt-containers) of the test run in the VM.
+The machine runs Rewind VM's kernel, which does not support `boot.kernelPackages` or `boot.kernelModules`.
+The VM has one vCPU, and a thread gives it up only when the thread makes a system call that Rewind VM sees. Programs that spin while they await other threads hang the test.
+The VM has no network device: each interface of the machine is a veth, connected to the bridge of its VLAN, where the containers connect too. The machine and the containers reach each other at their addresses, as nodes do.
+
+Run results differ by CPU vendor, so the vendor is part of the test derivation. To set the vendor and seed in the test, use [`rewind.vm.cpuVendor`](#test-opt-rewind.vm.cpuVendor) and `rewind.vm.seed`.
+Rewind VM tests need system features `kvm` and `rewind-<vendor>`, where `<vendor>` is the CPU vendor.
+On a NixOS builder, add the feature for its CPU, for example with `nix.settings.extra-system-features = [ "rewind-intel" ];`.
+The builder does not need Rewind VM installed or running: the test derivation brings its own Rewind VM, which uses `/dev/kvm` in the build sandbox.
+
+With [`rewind.vm.clock`](#test-opt-rewind.vm.clock) set to `"branches"`, Rewind VM reads the performance counters of the builder in `/sys`. The builder's [`sandbox-paths`](https://nix.dev/manual/nix/stable/command-ref/conf-file#conf-sandbox-paths) then need `/sys/bus/event_source` and the `/sys/devices/<pmu>` directories it links to. On NixOS, the `programs.rewind.enable` option of [Rewind VM's own NixOS module](https://github.com/fzakaria/rewindvm/blob/main/nix/module.nix) adds these.
+An AMD Zen builder also needs a workaround that makes its branch counter exact, and `/run/rewind` in `sandbox-paths`. The `programs.rewind.amdBranchCounterWorkaround` option of that module sets up both. See [Rewind VM's documentation of the clocks](https://rewindvm.dev/counter-time.html).
+
 #### Configuring QEMU virtual machines {#ssec-nixos-test-qemu-vms}
 
 Some options are specific to QEMU virtual machines:
diff --git a/nixos/doc/manual/redirects.json b/nixos/doc/manual/redirects.json
index 2cd852b0934a..19c427896d76 100644
--- a/nixos/doc/manual/redirects.json
+++ b/nixos/doc/manual/redirects.json
@@ -358,6 +358,9 @@
   "ssec-nixos-test-qemu-vms": [
     "index.html#ssec-nixos-test-qemu-vms"
   ],
+  "ssec-nixos-test-rewind": [
+    "index.html#ssec-nixos-test-rewind"
+  ],
   "ssec-nspawn-machine-objects": [
     "index.html#ssec-nspawn-machine-objects"
   ],
@@ -2437,6 +2440,30 @@
   "sec-test-options-reference": [
     "index.html#sec-test-options-reference"
   ],
+  "test-opt-rewindvms": [
+    "index.html#test-opt-rewindvms"
+  ],
+  "test-opt-rewind.vm": [
+    "index.html#test-opt-rewind.vm"
+  ],
+  "test-opt-rewind.vm.clock": [
+    "index.html#test-opt-rewind.vm.clock"
+  ],
+  "test-opt-rewind.vm.cores": [
+    "index.html#test-opt-rewind.vm.cores"
+  ],
+  "test-opt-rewind.vm.cpuVendor": [
+    "index.html#test-opt-rewind.vm.cpuVendor"
+  ],
+  "test-opt-rewind.vm.epoch": [
+    "index.html#test-opt-rewind.vm.epoch"
+  ],
+  "test-opt-rewind.vm.mem": [
+    "index.html#test-opt-rewind.vm.mem"
+  ],
+  "test-opt-rewind.package": [
+    "index.html#test-opt-rewind.package"
+  ],
   "test-opt-sshBackdoor.enable": [
     "index.html#test-opt-sshBackdoor.enable"
   ],
diff --git a/nixos/doc/manual/release-notes/rl-2705.section.md b/nixos/doc/manual/release-notes/rl-2705.section.md
index 1bb7f22e75ae..fed286bdafeb 100644
--- a/nixos/doc/manual/release-notes/rl-2705.section.md
+++ b/nixos/doc/manual/release-notes/rl-2705.section.md
@@ -102,6 +102,8 @@
 
 - The `services.tayga` module was reworked to use an RFC 42 style [](#opt-services.tayga.settings) option that maps directly to {manpage}`tayga.conf(5)`. Several options moved into it, e.g. `services.tayga.ipv4.address` is now `services.tayga.settings.ipv4-addr`. The old option names still work but emit a warning.
 
+- NixOS tests can run one machine in [Rewind VM](https://github.com/fzakaria/rewindvm), a deterministic VM, with the test option `rewindvms`. Each run on the same machine gives the same result. See [](#ssec-nixos-test-rewind).
+
 - `limine-install-ng`, a Rust rewrite of the Limine bootloader installer, is available for testing. It removes Python from the installer closure and can be enabled with {option}`boot.loader.limine.enableNg`. Unlike the Python installer, it fails the installation when `limine bios-install`, `limine enroll-config` or `sbctl` fail instead of ignoring the error. The Python installer is deprecated and is planned to be replaced by `limine-install-ng` in a future release, so please report any issues.
 
 - `services.openssh` now generates an ECDSA NIST P-384 host key at {file}`/etc/ssh/ssh_host_ecdsa_nistp384_key` by default.
diff --git a/nixos/lib/test-driver/src/test_driver/driver.py b/nixos/lib/test-driver/src/test_driver/driver.py
index 47ed6c1c0715..f4a2a4f07033 100644
--- a/nixos/lib/test-driver/src/test_driver/driver.py
+++ b/nixos/lib/test-driver/src/test_driver/driver.py
@@ -25,6 +25,7 @@ from test_driver.errors import MachineError, RequestedAssertionFailed
 from test_driver.logger import AbstractLogger
 from test_driver.machine import (
     BaseMachine,
+    BootedMachine,
     MachineDeprecationWrapper,
     NspawnMachine,
     QemuMachine,
@@ -44,6 +45,8 @@ class NodeConfiguration(BaseModel):
 class DriverConfiguration(BaseModel):
     vms: dict[str, NodeConfiguration]
     containers: dict[str, NodeConfiguration]
+    # the system running rewindvm (at most one)
+    rewind: dict[str, NodeConfiguration] = {}
     vlans: list[int]
     global_timeout: dt.timedelta
     enable_ssh_backdoor: bool
@@ -170,6 +173,7 @@ class Driver:
     vlans: list[VLan] = []
     machines_qemu: list[QemuMachine] = []
     machines_nspawn: list[NspawnMachine] = []
+    machines_rewind: list[BootedMachine] = []
     polling_conditions: list[PollingCondition]
     race_timer: threading.Timer
     keep_machine_state: bool
@@ -235,6 +239,18 @@ class Driver:
             for name, vm_config in self.config.vms.items()
         ]
 
+        self.machines_rewind = [
+            BootedMachine(
+                name=name,
+                start_script=rewind_config.start_script,
+                tmp_dir=tmp_dir,
+                logger=self.logger,
+                callbacks=[self.check_polling_conditions],
+                out_dir=self.out_dir,
+            )
+            for name, rewind_config in self.config.rewind.items()
+        ]
+
         if self.config.containers and in_nix_sandbox():
             self._init_nspawn_environment()
 
@@ -303,8 +319,12 @@ class Driver:
             )  # set up /etc/machine-id
 
     @property
-    def machines(self) -> list[QemuMachine | NspawnMachine]:
-        machines = self.machines_qemu + self.machines_nspawn
+    def machines(self) -> list[BaseMachine]:
+        machines: list[BaseMachine] = [
+            *self.machines_qemu,
+            *self.machines_nspawn,
+            *self.machines_rewind,
+        ]
         # Sort the machines by name for consistency with `nodesAndContainers` in <nixos/lib/testing/network.nix>.
         machines.sort(key=lambda machine: machine.name)
         return machines
@@ -352,6 +372,7 @@ class Driver:
             machines=self.machines,
             machines_qemu=self.machines_qemu,
             machines_nspawn=self.machines_nspawn,
+            machines_rewind=self.machines_rewind,
             vlans=self.vlans,
             driver=self,
             log=self.logger,
@@ -367,13 +388,14 @@ class Driver:
             BaseMachine=BaseMachine,  # for typing
             QemuMachine=QemuMachine,  # for typing
             NspawnMachine=NspawnMachine,  # for typing
+            BootedMachine=BootedMachine,  # for typing
             t=AssertionTester(),
             debug=self.debug,
             dump_machine_ssh=self.dump_machine_ssh,
         )
-        machine_symbols: dict[
-            str, QemuMachine | NspawnMachine | MachineDeprecationWrapper
-        ] = {pythonize_name(m.name): m for m in self.machines}
+        machine_symbols: dict[str, BaseMachine | MachineDeprecationWrapper] = {
+            pythonize_name(m.name): m for m in self.machines
+        }
         # If there's exactly one machine, make it available under the name
         # "machine", even if it's not called that.
         if len(self.machines) == 1 and "machine" not in machine_symbols:
@@ -480,8 +502,14 @@ class Driver:
                 except Exception as e:
                     errors.append((machine.name, e))
 
+            # set up the network before containers connect to it
+            for machine in self.machines_rewind:
+                start_machine(machine)
+
             threads = []
             for machine in self.machines:
+                if machine in self.machines_rewind:
+                    continue
                 # Create a thread for each machine's start method
                 t = threading.Thread(
                     target=start_machine,
diff --git a/nixos/lib/test-driver/src/test_driver/machine/__init__.py b/nixos/lib/test-driver/src/test_driver/machine/__init__.py
index 8d6e3fbeb0dc..b6637874e61c 100644
--- a/nixos/lib/test-driver/src/test_driver/machine/__init__.py
+++ b/nixos/lib/test-driver/src/test_driver/machine/__init__.py
@@ -2233,8 +2233,109 @@ class NspawnMachine(SharedKernelMachine):
             self._reset_notify_state()
 
 
+class BootedMachine(SharedKernelMachine):
+    """
+    A handle to the system that runs the driver: the driver and the system
+    share one kernel, and the init of the system is PID 1.
+    """
+
+    def __init__(
+        self,
+        out_dir: Path,
+        name: str,
+        start_script: Path,
+        tmp_dir: Path,
+        logger: AbstractLogger,
+        callbacks: list[Callable] | None = None,
+    ):
+        super().__init__(
+            out_dir=out_dir,
+            name=name,
+            tmp_dir=tmp_dir,
+            logger=logger,
+            callbacks=callbacks,
+            keep_machine_state=False,
+        )
+        self.system = start_script.parent
+        self.booted = False
+
+    @cached_property
+    def get_systemd_process(self) -> int:
+        """Block until systemd accepts commands, and return its PID."""
+        start_time = time.monotonic()
+        while not Path("/run/systemd/private").exists():
+            if time.monotonic() - start_time > 300:
+                raise MachineError(f"{self.name}: systemd did not start")
+            time.sleep(0.1)
+        return 1
+
+    def start(self) -> None:
+        if self.booted:
+            return
+        _ = self.get_systemd_process
+        booted = Path("/run/booted-system").resolve()
+        if booted != self.system.resolve():
+            raise MachineError(
+                f"{self.name}: the driver does not run in the system of this machine "
+                f"(booted: {booted}, expected: {self.system}). "
+                "Build the test derivation, which runs the driver in the VM."
+            )
+        # Wait for `basic.target`; QEMU only starts after it too.
+        cp = subprocess.run(
+            [str(self.system / "sw/bin/systemctl"), "start", "basic.target"],
+            capture_output=True,
+            text=True,
+            timeout=300,
+        )
+        if cp.returncode != 0:
+            self.log(f"basic.target did not start: {cp.stderr.strip()}")
+        shared = Path("/tmp/shared")
+        if not shared.exists():
+            shared.symlink_to(self.shared_dir)
+        self.booted = True
+        self.log("systemd is up")
+
+    def is_up(self) -> bool:
+        return self.booted
+
+    def _execute(
+        self,
+        command: str,
+        check_return: bool = True,
+        check_output: bool = True,
+        timeout: dt.timedelta | None = dt.timedelta(minutes=15),
+    ) -> tuple[int, str]:
+        self.start()
+        command = (
+            "set -eo pipefail; "
+            "export USER=root HOME=/root DISPLAY=:0.0; "
+            f"source /etc/profile; set -u; {command}"
+        )
+        cp = subprocess.run(
+            ["/bin/sh", "-c", command],
+            env={},
+            timeout=timeout.total_seconds() if timeout is not None else None,
+            stdout=subprocess.PIPE,
+            text=True,
+        )
+        return (cp.returncode, cp.stdout)
+
+    def ssh_backdoor_command(self) -> str:
+        raise MachineError(f"{self.name}: a booted machine has no SSH backdoor")
+
+    def release(self) -> None:
+        pass
+
+    def shutdown(self) -> None:
+        # Shutting down the system also stops the driver.
+        self.log("a booted machine cannot shut down")
+
+    def wait_for_shutdown(self, timeout: dt.timedelta | None = None) -> None:
+        self.log("a booted machine cannot shut down")
+
+
 class MachineDeprecationWrapper:
-    def __init__(self, msg: str, machine: QemuMachine | NspawnMachine):
+    def __init__(self, msg: str, machine: BaseMachine):
         self.msg = msg
         self.machine = machine
 
diff --git a/nixos/lib/test-script-prepend.py b/nixos/lib/test-script-prepend.py
index cc72a008b826..7b1f1a559134 100644
--- a/nixos/lib/test-script-prepend.py
+++ b/nixos/lib/test-script-prepend.py
@@ -11,7 +11,7 @@ from test_driver.driver import Driver
 from test_driver.logger import AbstractLogger, CompositeLogger
 from typing_extensions import Protocol
 
-from test_driver.machine import BaseMachine, NspawnMachine, QemuMachine
+from test_driver.machine import BaseMachine, BootedMachine, NspawnMachine, QemuMachine
 from test_driver.vlan import VLan
 
 
@@ -55,6 +55,7 @@ debug: DebugAbstract = DebugNop()
 machines: List[BaseMachine] = []
 machines_nspawn: List[NspawnMachine] = []
 machines_qemu: List[QemuMachine] = []
+machines_rewind: List[BootedMachine] = []
 t = AssertionTester()
 vlans: List[VLan] = []
 
@@ -78,6 +79,10 @@ def create_fake_nspawn_machine() -> NspawnMachine:
     raise Exception("fake nspawn machine")
 
 
+def create_fake_booted_machine() -> BootedMachine:
+    raise Exception("fake booted machine")
+
+
 def create_fake_vlan() -> VLan:
     raise Exception("fake vlan")
 
diff --git a/nixos/lib/testing/default.nix b/nixos/lib/testing/default.nix
index 45e82693d265..bbab21586548 100644
--- a/nixos/lib/testing/default.nix
+++ b/nixos/lib/testing/default.nix
@@ -28,6 +28,7 @@ let
     ./network.nix
     ./nodes.nix
     ./pkgs.nix
+    ./rewind.nix
     ./run.nix
     ./testScript.nix
   ];
diff --git a/nixos/lib/testing/driver-configuration.nix b/nixos/lib/testing/driver-configuration.nix
index 2f30ec0e95db..dccf5634d823 100644
--- a/nixos/lib/testing/driver-configuration.nix
+++ b/nixos/lib/testing/driver-configuration.nix
@@ -56,6 +56,9 @@ in
               );
             };
           };
+          rewind = nodeConfigurationAttrs { } // {
+            default = { };
+          };
           vlans = lib.mkOption {
             internal = true;
             type = types.listOf types.ints.unsigned;
diff --git a/nixos/lib/testing/driver.nix b/nixos/lib/testing/driver.nix
index 2cdbb72bc5fe..666de2e125b7 100644
--- a/nixos/lib/testing/driver.nix
+++ b/nixos/lib/testing/driver.nix
@@ -50,10 +50,13 @@ let
       containerMachineTypeHints = map (
         name: "${pythonizeName name} = create_fake_nspawn_machine()"
       ) containerMachineNames;
+      rewindMachineTypeHints = map (name: "${pythonizeName name} = create_fake_booted_machine()") (
+        lib.attrNames config.driverConfiguration.rewind
+      );
       vlanTypeHints = map (i: "vlan${toString i} = create_fake_vlan()") config.driverConfiguration.vlans;
     in
     lib.strings.concatStringsSep "\n" (
-      vlanTypeHints ++ vmMachineTypeHints ++ containerMachineTypeHints
+      vlanTypeHints ++ vmMachineTypeHints ++ containerMachineTypeHints ++ rewindMachineTypeHints
     );
 
   withChecks = lib.warnIf config.skipLint "Linting is disabled";
diff --git a/nixos/lib/testing/nodes.nix b/nixos/lib/testing/nodes.nix
index ab2bb20bc335..c8b499c650d6 100644
--- a/nixos/lib/testing/nodes.nix
+++ b/nixos/lib/testing/nodes.nix
@@ -126,6 +126,79 @@ let
     config.containerDefaults
     containerTestModule
   ];
+  baseRewindOS = baseOS [
+    containerTestModule
+    {
+      key = "base-rewind";
+      # Run as the VM's PID 1, and reuse its kernel.
+      # Mounts of an nspawn container are those that Rewind's init makes.
+      boot.isNspawnContainer = true;
+      # `$out` is in the store
+      boot.nixStoreMountOpts = [
+        "nodev"
+        "nosuid"
+      ];
+      # `GOMAXPROCS` above one makes the run hang, as threads await one another.
+      systemd.globalEnvironment.GOMAXPROCS = lib.mkDefault "1";
+      environment.variables.GOMAXPROCS = lib.mkDefault "1";
+      # We have no `resolv.conf`, so override `container-config.nix`'s `true`.
+      networking.useHostResolvConf = lib.mkOverride 999 false;
+    }
+    (
+      { config, options, ... }:
+      {
+        # Rewind's kernel does not support loading kernel modules
+        warnings =
+          lib.optional (options.boot.kernelPackages.highestPrio < 1500)
+            "A machine in `rewindvms` runs the kernel of Rewind VM, thus `boot.kernelPackages` has no effect. A feature that needs this kernel works only if the kernel of Rewind VM has it."
+          ++
+            lib.optional (config.boot.kernelModules != [ ])
+              "A machine in `rewindvms` cannot load kernel modules, because the kernel of Rewind VM has none. The system starts without these modules: ${lib.concatStringsSep ", " config.boot.kernelModules}. A feature that needs one of them works only if the kernel of Rewind VM has it built in.";
+      }
+    )
+    (
+      { config, pkgs, ... }:
+      let
+        interfaces = lib.attrValues config.virtualisation.allInterfaces;
+        vlans = lib.unique (map (i: i.vlan) interfaces);
+      in
+      {
+        # The VM has no network device, and the bridges are inside the VM.
+        # Containers of the test connect to this same VLAN.
+        boot.kernel.sysctl = lib.genAttrs [
+          "net.bridge.bridge-nf-call-arptables"
+          "net.bridge.bridge-nf-call-iptables"
+          "net.bridge.bridge-nf-call-ip6tables"
+        ] (_: lib.mkDefault 0);
+        systemd.services.rewind-vlans = lib.mkIf (interfaces != [ ]) {
+          description = "Connect the interfaces of the test to their VLANs";
+          wantedBy = [ "sysinit.target" ];
+          before = [
+            "sysinit.target"
+            "network-pre.target"
+          ];
+          unitConfig.DefaultDependencies = false;
+          serviceConfig = {
+            Type = "oneshot";
+            RemainAfterExit = true;
+          };
+          path = [ pkgs.iproute2 ];
+          script = lib.concatLines (
+            map (vlan: ''
+              # A container that starts before this service creates the
+              # bridge with addresses. Remove them.
+              ip link add br${toString vlan} type bridge || ip addr flush dev br${toString vlan}
+              ip link set br${toString vlan} up
+            '') vlans
+            ++ lib.imap1 (n: i: ''
+              ip link add ${lib.escapeShellArg i.name} type veth peer name rewind-veth${toString n}
+              ip link set rewind-veth${toString n} master br${toString i.vlan} up
+            '') interfaces
+          );
+        };
+      }
+    )
+  ];
 
   # TODO (lib): Dedup with run.nix, add to lib/options.nix
   mkOneUp = opt: f: lib.mkOverride (opt.highestPrio - 1) (f opt.value);
@@ -177,6 +250,12 @@ in
       internal = true;
     };
 
+    rewindNode.type = mkOption {
+      type = types.raw;
+      default = baseRewindOS.type;
+      internal = true;
+    };
+
     containers = mkOption {
       type = types.lazyAttrsOf config.container.type;
       default = { };
@@ -196,24 +275,28 @@ in
       readOnly = true;
       internal = true;
       description = ''
-        Basically a merge of [{option}`nodes`](#test-opt-nodes) and [{option}`containers`](#test-opt-containers).
+        Basically a merge of [{option}`nodes`](#test-opt-nodes), [{option}`containers`](#test-opt-containers) and [{option}`rewindvms`](#test-opt-rewindvms).
 
-        This ensures that there are no name collisions between nodes and containers.
+        This ensures that there are no name collisions between these machines.
       '';
       default =
         let
-          overlappingNames = lib.intersectLists (lib.attrNames config.nodes) (
-            lib.attrNames config.containers
+          kinds = {
+            inherit (config) nodes containers rewindvms;
+          };
+          kindsOf = name: lib.attrNames (lib.filterAttrs (_: machines: machines ? ${name}) kinds);
+          overlaps = lib.filter (name: lib.length (kindsOf name) > 1) (
+            lib.concatMap lib.attrNames (lib.attrValues kinds)
           );
         in
-        lib.throwIfNot (overlappingNames == [ ])
-          "The following names are used in both `nodes` and `containers`: ${lib.concatStringsSep ", " overlappingNames}"
-          (config.nodes // config.containers);
+        lib.throwIfNot (overlaps == [ ])
+          "The following names are used in more than one of `nodes`, `containers` and `rewindvms`: ${lib.concatStringsSep ", " (lib.unique overlaps)}"
+          (config.nodes // config.containers // config.rewindvms);
     };
 
     defaults = mkOption {
       description = ''
-        NixOS configuration that is applied to all [{option}`nodes`](#test-opt-nodes) and [{option}`containers`](#test-opt-containers).
+        NixOS configuration that is applied to all [{option}`nodes`](#test-opt-nodes), [{option}`containers`](#test-opt-containers) and [{option}`rewindvms`](#test-opt-rewindvms).
       '';
       type = types.deferredModule;
       default = { };
@@ -237,7 +320,7 @@ in
 
     extraBaseModules = mkOption {
       description = ''
-        NixOS configuration that, like [{option}`defaults`](#test-opt-defaults), is applied to all [{option}`nodes`](#test-opt-nodes) and [{option}`containers`](#test-opt-containers) and can not be undone with [`specialisation.<name>.inheritParentConfig`](https://search.nixos.org/options?show=specialisation.%3Cname%3E.inheritParentConfig&from=0&size=50&sort=relevance&type=packages&query=specialisation).
+        NixOS configuration that, like [{option}`defaults`](#test-opt-defaults), is applied to all [{option}`nodes`](#test-opt-nodes), [{option}`containers`](#test-opt-containers) and [{option}`rewindvms`](#test-opt-rewindvms) and can not be undone with [`specialisation.<name>.inheritParentConfig`](https://search.nixos.org/options?show=specialisation.%3Cname%3E.inheritParentConfig&from=0&size=50&sort=relevance&type=packages&query=specialisation).
       '';
       type = types.deferredModule;
       default = { };
@@ -307,7 +390,7 @@ in
             "Module argument `nodes.${name}.config` is deprecated. Use `nodes.${name}` instead."
             config;
       }
-    ) config.nodes;
+    ) (config.nodes // config.rewindvms);
 
     passthru.nodes = config.nodesCompat;
     passthru.containers = config.containers;
diff --git a/nixos/lib/testing/rewind.nix b/nixos/lib/testing/rewind.nix
new file mode 100644
index 000000000000..5a2d649db947
--- /dev/null
+++ b/nixos/lib/testing/rewind.nix
@@ -0,0 +1,143 @@
+# Run a NixOS test in Rewind VM, so runs give the same result each time.
+{
+  config,
+  hostPkgs,
+  lib,
+  ...
+}:
+let
+  inherit (lib) types mkOption;
+  cfg = config.rewind;
+  names = lib.attrNames config.rewindvms;
+  name = lib.head names;
+  node = config.rewindvms.${name};
+  init = "${node.system.build.toplevel}/init";
+  cpuVendors = [
+    "amd"
+    "intel"
+  ];
+in
+{
+  options.rewindvms = mkOption {
+    type = types.lazyAttrsOf config.rewindNode.type;
+    default = { };
+    visible = "shallow";
+    description = ''
+      The NixOS configuration of the machine that runs in Rewind VM, a deterministic VM.
+      It must have exactly one attribute, as the VM runs one system.
+      The test can then have no [{option}`nodes`](#test-opt-nodes).
+      [{option}`containers`](#test-opt-containers) of the test run in the VM.
+
+      The VM boots this system, and the test script runs as root in this system.
+      The system has no kernel of its own: it runs the kernel of Rewind VM, which has no loadable modules.
+      The builder must have the system features `kvm` and `rewind-<vendor>`, where `<vendor>` is [{option}`rewind.vm.cpuVendor`](#test-opt-rewind.vm.cpuVendor).
+    '';
+  };
+
+  options.rewind = {
+    package = lib.mkPackageOption hostPkgs "rewindvm" { };
+
+    vm = mkOption {
+      description = "The machine of the VM, as given to `rewindvm.lib.inRewind`.";
+      example = lib.literalExpression ''
+        {
+          seed = 1;
+          cpuVendor = "intel";
+        }
+      '';
+      default = { };
+      type = types.submodule {
+        freeformType = types.attrsOf types.raw;
+        options = {
+          epoch = mkOption {
+            type = types.int;
+            default = 1790985600;
+            description = "The wall clock of the VM at boot, in seconds since the Unix epoch.";
+          };
+          clock = mkOption {
+            type = types.enum [
+              "branches"
+              "exits"
+            ];
+            default = "exits";
+            description = ''
+              What moves the clock of the VM in addition to exits: the branch counter of the builder (`"branches"`), or nothing (`"exits"`).
+              `"exits"` needs no performance counter on the builder.
+              With `"exits"`, the clock stops while the VM runs without exits. A program that spins until a time passes then hangs the test.
+              `"branches"` needs the performance counters of the builder in the sandbox, see [Running tests in Rewind VM](#ssec-nixos-test-rewind).
+            '';
+          };
+          mem = mkOption {
+            type = types.ints.positive;
+            default = 3072;
+            description = "The VM's memory, in MiB. The build directory is in memory too.";
+          };
+          cores = mkOption {
+            type = types.ints.positive;
+            default = 1;
+            description = "The number of CPUs that the VM reports. The VM has one vCPU, so a higher value makes for threads awaiting one another.";
+          };
+          cpuVendor = mkOption {
+            type = types.nullOr (types.enum cpuVendors);
+            default = null;
+            description = ''
+              The CPU vendor of the builder. Run results differ by CPU vendor, so the vendor is part of the test derivation. The test builds only on a builder with system feature `rewind-<vendor>`.
+              The test attributes `amd.<seed>` and `intel.<seed>` set this option and `seed`.
+            '';
+          };
+        };
+      };
+    };
+  };
+
+  config = lib.mkIf (config.rewindvms != { }) {
+    assertions = [
+      {
+        assertion = lib.length names == 1;
+        message = "`rewindvms` must have exactly one machine, because Rewind VM runs one system. It has: ${lib.concatStringsSep ", " names}.";
+      }
+      {
+        assertion = config.nodes == { };
+        message = "A test with `rewindvms` cannot have `nodes`.";
+      }
+      {
+        assertion = cfg.vm.cpuVendor != null;
+        message = "`rewind.vm.cpuVendor` is not set. Build the attribute `amd.<seed>` or `intel.<seed>` of the test, for example `amd.0`.";
+      }
+    ];
+
+    # The driver runs in the VM, so systemd-nspawn needs no `uid-range`.
+    requiredFeatures.uid-range = lib.mkDefault false;
+
+    rawTestDerivation = lib.mkForce (
+      lib.overrideDerivation
+        (cfg.package.lib.inRewind cfg.vm (hostPkgs.stdenv.mkDerivation config.rawTestDerivationArg))
+        (_: {
+          rewindBoot = init;
+        })
+    );
+
+    # `<test>.<vendor>.<seed>`, with `seed` in 0-16
+    passthru = lib.genAttrs cpuVendors (
+      cpuVendor:
+      lib.genList (
+        seed:
+        config.passthru.extend {
+          modules = [
+            {
+              rewind.vm = {
+                cpuVendor = lib.mkForce cpuVendor;
+                seed = lib.mkForce seed;
+              };
+            }
+          ];
+        }
+      ) 17
+    );
+
+    driverConfiguration.rewind = lib.mapAttrs (n: _: {
+      name = n;
+      start_script = init;
+    }) config.rewindvms;
+  };
+}
diff --git a/nixos/lib/testing/run.nix b/nixos/lib/testing/run.nix
index 0e5a7a96c471..df490f44bf39 100644
--- a/nixos/lib/testing/run.nix
+++ b/nixos/lib/testing/run.nix
@@ -156,9 +156,11 @@ in
       {
         name =
           let
-            inherit (config.driverConfiguration) containers vms;
+            inherit (config.driverConfiguration) containers vms rewind;
             kind = lib.concatStringsSep "-and-" (
-              (lib.optional (containers != { }) "container") ++ (lib.optional (vms != { }) "vm")
+              (lib.optional (containers != { }) "container")
+              ++ (lib.optional (vms != { }) "vm")
+              ++ (lib.optional (rewind != { }) "rewind")
             );
           in
           "${kind}-test-run-${config.name}";
diff --git a/nixos/lib/testing/testScript.nix b/nixos/lib/testing/testScript.nix
index 591330a40fd8..31a1f9174582 100644
--- a/nixos/lib/testing/testScript.nix
+++ b/nixos/lib/testing/testScript.nix
@@ -48,7 +48,7 @@ in
     testScriptString = config.testScript {
       nodes = lib.mapAttrs (
         k: v:
-        if v.virtualisation.useNixStoreImage then
+        if v.virtualisation.useNixStoreImage or false then
           # prevent infinite recursion when testScript would
           # reference v's toplevel
           config.withoutTestScriptReferences.nodesCompat.${k}
diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 7b784a585193..b200dd8dbc4f 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -198,6 +198,9 @@ in
     ssh-backdoor = runTestOn [ "x86_64-linux" ] ./nixos-test-driver/ssh-backdoor.nix;
     console-log = runTest ./nixos-test-driver/console-log.nix;
     containers = runTest ./nixos-test-driver/containers.nix;
+    rewind = runTestOn [ "x86_64-linux" ] ./nixos-test-driver/rewind.nix;
+    rewind-containers = runTestOn [ "x86_64-linux" ] ./nixos-test-driver/rewind-containers.nix;
+    rewind-miniflux = runTestOn [ "x86_64-linux" ] ./nixos-test-driver/rewind-miniflux.nix;
     nspawn-interactive = runTest ./nixos-test-driver/nspawn-interactive.nix;
     nspawn-daemon-reexec-dbus = runTest ./nspawn-daemon-reexec-dbus.nix;
     nspawn-restart = runTest ./nixos-test-driver/nspawn-restart.nix;
diff --git a/nixos/tests/nixos-test-driver/rewind-containers.nix b/nixos/tests/nixos-test-driver/rewind-containers.nix
new file mode 100644
index 000000000000..e207d6c18e79
--- /dev/null
+++ b/nixos/tests/nixos-test-driver/rewind-containers.nix
@@ -0,0 +1,20 @@
+# a rewindvm test with a container: containers run in the VM, and connect over VLAN 1
+{ lib, ... }:
+{
+  name = "rewind-containers";
+  meta.maintainers = with lib.maintainers; [ KiaraGrouwstra ];
+  meta.hydraPlatforms = [ ];
+
+  rewindvms.machine = { };
+  containers.c = { };
+
+  testScript = ''
+    machine.wait_for_unit("multi-user.target")
+    c.start()
+    c.wait_for_unit("multi-user.target")
+    machine.wait_for_unit("network.target")
+    machine.succeed("ip -4 addr show eth1 | grep -q 192.168.1.2/24")
+    machine.succeed("ping -c1 -W5 c")
+    c.succeed("ping -c1 -W5 machine")
+  '';
+}
diff --git a/nixos/tests/nixos-test-driver/rewind-miniflux.nix b/nixos/tests/nixos-test-driver/rewind-miniflux.nix
new file mode 100644
index 000000000000..cab260c5fdb0
--- /dev/null
+++ b/nixos/tests/nixos-test-driver/rewind-miniflux.nix
@@ -0,0 +1,33 @@
+# in Rewind VM test service Miniflux, with the client run from a container
+{ pkgs, lib, ... }:
+{
+  name = "rewind-miniflux";
+  meta.maintainers = with lib.maintainers; [ KiaraGrouwstra ];
+  meta.hydraPlatforms = [ ];
+
+  rewindvms.server = {
+    services.miniflux = {
+      enable = true;
+      config.LISTEN_ADDR = "0.0.0.0:8080";
+      adminCredentialsFile = pkgs.writeText "admin-credentials" ''
+        ADMIN_USERNAME=admin
+        ADMIN_PASSWORD=password
+      '';
+    };
+    networking.firewall.allowedTCPPorts = [ 8080 ];
+  };
+  containers.client = { };
+
+  testScript = ''
+    api = "curl --fail --silent --show-error --user admin:password http://server:8080/v1"
+
+    server.wait_for_unit("miniflux.service")
+    client.wait_for_unit("multi-user.target")
+    client.wait_until_succeeds(f"{api}/me | grep '\"is_admin\":true'", timeout=60)
+
+    with subtest("data stays after a restart of the database and the service"):
+        client.succeed(f"{api}/categories --json '{{\"title\": \"nixos\"}}'")
+        server.succeed("systemctl restart postgresql.service miniflux.service")
+        client.wait_until_succeeds(f"{api}/categories | grep '\"title\":\"nixos\"'", timeout=60)
+  '';
+}
diff --git a/nixos/tests/nixos-test-driver/rewind.nix b/nixos/tests/nixos-test-driver/rewind.nix
new file mode 100644
index 000000000000..2bb77eb0bf07
--- /dev/null
+++ b/nixos/tests/nixos-test-driver/rewind.nix
@@ -0,0 +1,18 @@
+# A test in Rewind VM. The VM runs both the test script and the machine.
+{ lib, ... }:
+{
+  name = "rewind";
+  meta.maintainers = with lib.maintainers; [ KiaraGrouwstra ];
+  # hydra builders lack feature `rewind-<vendor>`
+  meta.hydraPlatforms = [ ];
+
+  rewindvms.machine = { };
+
+  testScript = ''
+    machine.wait_for_unit("multi-user.target")
+    # PID 1 is systemd
+    machine.succeed("test \"$(readlink /proc/1/exe)\" = \"$(readlink -f /run/current-system/systemd/lib/systemd/systemd)\"")
+    machine.fail("systemd-detect-virt --container")
+    assert machine.succeed("systemctl is-system-running").strip() == "running"
+  '';
+}
