From: "cinereal" <cinereal@riseup.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] nixos/testing: make the container code reusable
Date: Wed, 23 Dec 2026 11:09:06 +0000
Message-ID: <606353.patch.cc55c8ebb248@nixpkgs.nixlore.dev>
In-Reply-To: <606353@nixpkgs.nixlore.dev>
References: <606353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606353/commits/cc55c8ebb248ec4399ff6aa527319cdde8b13710
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Refactor test driver code not specific to systemd-nspawn for reuse by other
machines without their own kernel.

Assisted-by: Claude:claude-opus-5-6
---
 .../src/test_driver/machine/__init__.py       | 170 ++++++++++--------
 nixos/lib/testing/nodes.nix                   |  78 ++++----
 2 files changed, 133 insertions(+), 115 deletions(-)

diff --git a/nixos/lib/test-driver/src/test_driver/machine/__init__.py b/nixos/lib/test-driver/src/test_driver/machine/__init__.py
index bc06669f3d4d..8d6e3fbeb0dc 100644
--- a/nixos/lib/test-driver/src/test_driver/machine/__init__.py
+++ b/nixos/lib/test-driver/src/test_driver/machine/__init__.py
@@ -457,6 +457,16 @@ class BaseMachine(ABC):
         """Shutdown the machine gracefully, waiting for it to exit."""
         ...
 
+    @abstractmethod
+    def release(self) -> None:
+        """Stop the machine immediately, at the end of the test."""
+        ...
+
+    @abstractmethod
+    def ssh_backdoor_command(self) -> str:
+        """Return the command that opens an SSH session to the machine."""
+        ...
+
     @staticmethod
     def _systemctl_command(q: str, user: str | None = None) -> str:
         r"""Build a `systemctl` command, or a `systemctl --user` one for `user`.
@@ -1740,75 +1750,11 @@ class QemuMachine(BaseMachine):
         self.efi_vars.write(add)
 
 
-class NspawnMachine(BaseMachine):
+class SharedKernelMachine(BaseMachine):
     """
-    A handle to a systemd-nspawn container machine with this name, that also
-    knows how to manage the machine lifecycle with the help of a start script / command.
+    A machine that runs on the kernel of the driver.
     """
 
-    start_command: str
-    tmp_dir: Path
-    process: subprocess.Popen | None
-    pid: int | None
-
-    machine_sock_path: Path
-    machine_sock: socket.socket | None
-    notify_thread: threading.Thread | None
-    vnc: NspawnVnc | None
-
-    @staticmethod
-    def _machine_name_from_start_command(start_command: str) -> str:
-        """Extract the machine name from a start script of a container.
-
-        >>> NspawnMachine._machine_name_from_start_command(
-        ...     "/nix/store/hash-container/bin/run-foo-nspawn"
-        ... )
-        'foo'
-        >>> NspawnMachine._machine_name_from_start_command("run-foo-bar-nspawn")
-        'foo-bar'
-        >>> NspawnMachine._machine_name_from_start_command("/some/script")
-        Traceback (most recent call last):
-        AssertionError: Could not extract node name from /some/script
-        """
-        match = re.search("run-(.+)-nspawn", os.path.basename(start_command))
-        assert match is not None, f"Could not extract node name from {start_command}"
-        return match.group(1)
-
-    def __init__(
-        self,
-        out_dir: Path,
-        name: str | None,
-        start_command: str,
-        tmp_dir: Path,
-        logger: AbstractLogger,
-        callbacks: list[Callable] | None = None,
-        keep_machine_state: bool = False,
-        vnc: NspawnVncConfiguration | None = None,
-    ):
-        # TODO: don't compute `name` from `start_command` path, instead thread it down explicitly.
-        # See analogous TODO in `QemuStartCommand::machine_name`.
-        super().__init__(
-            out_dir=out_dir,
-            name=name or self._machine_name_from_start_command(start_command),
-            logger=logger,
-            callbacks=callbacks,
-            tmp_dir=tmp_dir,
-            keep_machine_state=keep_machine_state,
-        )
-
-        self.start_command = start_command
-        self.vnc_configuration = vnc
-        self.vnc = None
-        self.process = None
-        self.notify_thread = None
-        # State maintained by the notify-socket drainer thread (see
-        # `_drain_notify_socket`). Guarded by `_notify_lock`.
-        self._notify_lock = threading.Condition()
-        self._notify_ready = False
-        self._notify_leader_pid: int | None = None
-
-        self.machine_sock_path = self.tmp_dir / f"{self.name}-nspawn.sock"
-
     def wait_for_x(self, timeout: Duration = dt.timedelta(minutes=15)) -> None:
         """
         Wait until it is possible to connect to the X server.
@@ -1829,16 +1775,16 @@ class NspawnMachine(BaseMachine):
         Literal characters get typed to avoid key syntax, e.g. "+" as a chord
         separator:
 
-        >>> print(NspawnMachine._xdotool_command("a"))
+        >>> print(SharedKernelMachine._xdotool_command("a"))
         xdotool type --clearmodifiers --delay 0 -- a
-        >>> print(NspawnMachine._xdotool_command("+"))
+        >>> print(SharedKernelMachine._xdotool_command("+"))
         xdotool type --clearmodifiers --delay 0 -- +
 
         Everything else is a key chord:
 
-        >>> print(NspawnMachine._xdotool_command("ctrl-alt-ret"))
+        >>> print(SharedKernelMachine._xdotool_command("ctrl-alt-ret"))
         xdotool key --clearmodifiers ctrl+alt+Return
-        >>> print(NspawnMachine._xdotool_command("\\n"))
+        >>> print(SharedKernelMachine._xdotool_command("\\n"))
         xdotool key --clearmodifiers Return
         """
         if len(key) == 1 and key.isprintable():
@@ -1864,7 +1810,7 @@ class NspawnMachine(BaseMachine):
 
     @contextmanager
     def _managed_screenshot(self) -> Generator[Path]:
-        # xwd writes inside the container and xwdtopnm reads on the host, so
+        # xwd writes inside the machine and xwdtopnm reads on the host, so
         # the intermediate files must live in their shared directory.
         with tempfile.TemporaryDirectory(dir=self.shared_dir) as shared_td:
             shared_path = Path(shared_td)
@@ -1891,6 +1837,82 @@ class NspawnMachine(BaseMachine):
                 )
             yield ppm_path
 
+    def requires_sync(self) -> bool:
+        # The machine uses the page cache of the host, thus the host sees its
+        # writes without a sync. sync() is not namespaced: it waits for the
+        # writeback of all disks of the host.
+        return False
+
+
+class NspawnMachine(SharedKernelMachine):
+    """
+    A handle to a systemd-nspawn container machine with this name, that also
+    knows how to manage the machine lifecycle with the help of a start script / command.
+    """
+
+    start_command: str
+    tmp_dir: Path
+    process: subprocess.Popen | None
+    pid: int | None
+
+    machine_sock_path: Path
+    machine_sock: socket.socket | None
+    notify_thread: threading.Thread | None
+    vnc: NspawnVnc | None
+
+    @staticmethod
+    def _machine_name_from_start_command(start_command: str) -> str:
+        """Extract the machine name from a start script of a container.
+
+        >>> NspawnMachine._machine_name_from_start_command(
+        ...     "/nix/store/hash-container/bin/run-foo-nspawn"
+        ... )
+        'foo'
+        >>> NspawnMachine._machine_name_from_start_command("run-foo-bar-nspawn")
+        'foo-bar'
+        >>> NspawnMachine._machine_name_from_start_command("/some/script")
+        Traceback (most recent call last):
+        AssertionError: Could not extract node name from /some/script
+        """
+        match = re.search("run-(.+)-nspawn", os.path.basename(start_command))
+        assert match is not None, f"Could not extract node name from {start_command}"
+        return match.group(1)
+
+    def __init__(
+        self,
+        out_dir: Path,
+        name: str | None,
+        start_command: str,
+        tmp_dir: Path,
+        logger: AbstractLogger,
+        callbacks: list[Callable] | None = None,
+        keep_machine_state: bool = False,
+        vnc: NspawnVncConfiguration | None = None,
+    ):
+        # TODO: don't compute `name` from `start_command` path, instead thread it down explicitly.
+        # See analogous TODO in `QemuStartCommand::machine_name`.
+        super().__init__(
+            out_dir=out_dir,
+            name=name or self._machine_name_from_start_command(start_command),
+            logger=logger,
+            callbacks=callbacks,
+            tmp_dir=tmp_dir,
+            keep_machine_state=keep_machine_state,
+        )
+
+        self.start_command = start_command
+        self.vnc_configuration = vnc
+        self.vnc = None
+        self.process = None
+        self.notify_thread = None
+        # State maintained by the notify-socket drainer thread (see
+        # `_drain_notify_socket`). Guarded by `_notify_lock`.
+        self._notify_lock = threading.Condition()
+        self._notify_ready = False
+        self._notify_leader_pid: int | None = None
+
+        self.machine_sock_path = self.tmp_dir / f"{self.name}-nspawn.sock"
+
     def ssh_backdoor_command(self) -> str:
         # documented in systemd-ssh-generator(8) and https://systemd.io/CONTAINER_INTERFACE/
         socket_path = f"/run/systemd/nspawn/{self.name}/unix-export/ssh"
@@ -1924,12 +1946,6 @@ class NspawnMachine(BaseMachine):
     def is_up(self) -> bool:
         return self.process is not None
 
-    def requires_sync(self) -> bool:
-        # The container uses the page cache of the host, thus the host sees its
-        # writes without a sync. sync() is not namespaced: it waits for the
-        # writeback of all disks of the host.
-        return False
-
     @staticmethod
     def _parse_sd_notify(data: bytes) -> tuple[bool, int | None]:
         """Extract readiness and the leader PID from an `sd_notify` datagram.
diff --git a/nixos/lib/testing/nodes.nix b/nixos/lib/testing/nodes.nix
index 6a90990b1829..ab2bb20bc335 100644
--- a/nixos/lib/testing/nodes.nix
+++ b/nixos/lib/testing/nodes.nix
@@ -82,47 +82,49 @@ let
       virtualisation.host.pkgs = hostPkgs;
     }
   ];
+  # Settings for a NixOS system without its own kernel.
+  containerTestModule = (
+    { pkgs, ... }:
+    {
+      key = "container-test";
+
+      # PAM requires setuid and doesn't work in the build sandbox.
+      # https://github.com/NixOS/nix/blob/959c244a1265f4048390f3ad21679219d7b27a99/src/libstore/unix/build/linux-derivation-builder.cc#L63
+      services.openssh.settings.UsePAM = false;
+
+      # Networking for tests is statically configured by default.
+      # dhcpcd times out after blocking for a long time, which slows down tests.
+      # See https://github.com/NixOS/nixpkgs/pull/478109#discussion_r2867570799
+      networking.useDHCP = lib.mkDefault false;
+
+      # Disable Info manual directory generation to prevent build failures.
+      #
+      # Context: 'install-info' (from texinfo) is triggered during system-path
+      # generation to index manuals, but it requires 'gzip' in the $PATH to
+      # decompress them.
+      # When 'networking.useDHCP' is set to false, transitive dependencies
+      # (like dhcpcd or other network tools) that normally pull 'gzip' into
+      # the system environment are removed. This leaves 'install-info'
+      # stranded without 'gzip', causing the 'system-path' derivation to fail.
+      # Since nspawn containers are typically minimal, disabling 'info'
+      # is a cleaner fix than explicitly adding 'gzip' to systemPackages.
+      documentation.info.enable = lib.mkDefault false;
+
+      # Gross, insecure hack to make login work. See above.
+      security.pam.services.login = {
+        text = ''
+          auth sufficient ${pkgs.linux-pam}/lib/security/pam_permit.so
+          account sufficient ${pkgs.linux-pam}/lib/security/pam_permit.so
+          password sufficient ${pkgs.linux-pam}/lib/security/pam_permit.so
+          session sufficient ${pkgs.linux-pam}/lib/security/pam_permit.so
+        '';
+      };
+    }
+  );
   baseNspawnOS = baseOS [
     ../../modules/virtualisation/nspawn-container
     config.containerDefaults
-    (
-      { pkgs, ... }:
-      {
-        key = "base-nspawn";
-
-        # PAM requires setuid and doesn't work in the build sandbox.
-        # https://github.com/NixOS/nix/blob/959c244a1265f4048390f3ad21679219d7b27a99/src/libstore/unix/build/linux-derivation-builder.cc#L63
-        services.openssh.settings.UsePAM = false;
-
-        # Networking for tests is statically configured by default.
-        # dhcpcd times out after blocking for a long time, which slows down tests.
-        # See https://github.com/NixOS/nixpkgs/pull/478109#discussion_r2867570799
-        networking.useDHCP = lib.mkDefault false;
-
-        # Disable Info manual directory generation to prevent build failures.
-        #
-        # Context: 'install-info' (from texinfo) is triggered during system-path
-        # generation to index manuals, but it requires 'gzip' in the $PATH to
-        # decompress them.
-        # When 'networking.useDHCP' is set to false, transitive dependencies
-        # (like dhcpcd or other network tools) that normally pull 'gzip' into
-        # the system environment are removed. This leaves 'install-info'
-        # stranded without 'gzip', causing the 'system-path' derivation to fail.
-        # Since nspawn containers are typically minimal, disabling 'info'
-        # is a cleaner fix than explicitly adding 'gzip' to systemPackages.
-        documentation.info.enable = lib.mkDefault false;
-
-        # Gross, insecure hack to make login work. See above.
-        security.pam.services.login = {
-          text = ''
-            auth sufficient ${pkgs.linux-pam}/lib/security/pam_permit.so
-            account sufficient ${pkgs.linux-pam}/lib/security/pam_permit.so
-            password sufficient ${pkgs.linux-pam}/lib/security/pam_permit.so
-            session sufficient ${pkgs.linux-pam}/lib/security/pam_permit.so
-          '';
-        };
-      }
-    )
+    containerTestModule
   ];
 
   # TODO (lib): Dedup with run.nix, add to lib/options.nix
