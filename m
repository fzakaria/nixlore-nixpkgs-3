From: "cinereal" <cinereal@riseup.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/48] nixos/test-driver: clear the notify state when a container starts again
Date: Sat, 19 Dec 2026 12:59:27 +0000
Message-ID: <604641.patch.26e473b0a9a7@nixpkgs.nixlore.dev>
In-Reply-To: <604641@nixpkgs.nixlore.dev>
References: <604641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604641/commits/26e473b0a9a72171aea728b0cd36d5856f924b9a
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261219125927.cByfZ8g1T1DLcAKJEg2MdqmJvghso_iR9m3aShGQFBo@z>

Ensure relevant state resets on restarts of the nspawn test drivers.
This covers its:

- ready flag
- leader PID
- old container's cached `get_systemd_process`

Assisted-by: Claude:claude-fable-5-2
---
 .../src/test_driver/machine/__init__.py       | 11 ++++++++++
 nixos/tests/all-tests.nix                     |  1 +
 .../nixos-test-driver/nspawn-restart.nix      | 20 +++++++++++++++++++
 3 files changed, 32 insertions(+)
 create mode 100644 nixos/tests/nixos-test-driver/nspawn-restart.nix

diff --git a/nixos/lib/test-driver/src/test_driver/machine/__init__.py b/nixos/lib/test-driver/src/test_driver/machine/__init__.py
index 93d2c42e2e29..09d1bd9bcdec 100644
--- a/nixos/lib/test-driver/src/test_driver/machine/__init__.py
+++ b/nixos/lib/test-driver/src/test_driver/machine/__init__.py
@@ -2169,6 +2169,8 @@ class NspawnMachine(BaseMachine):
         self.machine_sock = socket.socket(family=socket.AF_UNIX, type=socket.SOCK_DGRAM)
         self.machine_sock.bind(str(self.machine_sock_path))
 
+        self._reset_notify_state()
+
         self.process = subprocess.Popen(
             [self.start_command],
             cwd=self.state_dir,
@@ -2200,6 +2202,14 @@ class NspawnMachine(BaseMachine):
             else:
                 self.log("no graphical host display available; VNC viewer disabled")
 
+    def _reset_notify_state(self) -> None:
+        """Clear the state of the previous PID 1: the ready flag, the leader PID
+        and the cached `get_systemd_process`."""
+        with self._notify_lock:
+            self._notify_ready = False
+            self._notify_leader_pid = None
+        self.__dict__.pop("get_systemd_process", None)
+
     def _stop_vnc(self) -> None:
         if self.vnc is not None:
             self.vnc.stop()
@@ -2228,6 +2238,7 @@ class NspawnMachine(BaseMachine):
             )
             self.process = None
             self._stop_vnc()
+            self._reset_notify_state()
 
 
 class MachineDeprecationWrapper:
diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 20e00e396f2c..0cf1a45a1375 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -200,6 +200,7 @@ in
     containers = runTest ./nixos-test-driver/containers.nix;
     nspawn-interactive = runTest ./nixos-test-driver/nspawn-interactive.nix;
     nspawn-daemon-reexec-dbus = runTest ./nspawn-daemon-reexec-dbus.nix;
+    nspawn-restart = runTest ./nixos-test-driver/nspawn-restart.nix;
     multi-arch-test = runTest ./nixos-test-driver/multi-arch-test.nix;
     skip-typecheck = runTest ./nixos-test-driver/skip-typecheck.nix;
     console-timeout = runTest ./nixos-test-driver/console-timeout.nix;
diff --git a/nixos/tests/nixos-test-driver/nspawn-restart.nix b/nixos/tests/nixos-test-driver/nspawn-restart.nix
new file mode 100644
index 000000000000..d59d8f251e53
--- /dev/null
+++ b/nixos/tests/nixos-test-driver/nspawn-restart.nix
@@ -0,0 +1,20 @@
+# Check that on restart, commands go to the new container
+{ ... }:
+{
+  name = "nspawn-restart";
+
+  containers.machine = { };
+
+  testScript = # python
+    ''
+      machine.start()
+      machine.wait_for_unit("multi-user.target")
+      machine.succeed("touch /run/marker")
+      machine.shutdown()
+
+      machine.start()
+      machine.wait_for_unit("multi-user.target")
+      # the marker is only in the old container
+      machine.succeed("test ! -e /run/marker")
+    '';
+}
