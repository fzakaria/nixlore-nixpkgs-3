From: "Ihar Hrachyshka" <ihar.hrachyshka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] nixos-test-driver: show Wayland sessions in TigerVNC
Date: Wed, 16 Dec 2026 04:36:28 +0000
Message-ID: <603052.patch.a81da171ca8b@nixpkgs.nixlore.dev>
In-Reply-To: <603052@nixpkgs.nixlore.dev>
References: <603052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603052/commits/a81da171ca8bcbd610a442cf07512b06ee3408ea
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Codex, GPT-6.3-Astra medium
---
 ...nning-nixos-tests-interactively.section.md |  8 +--
 nixos/lib/test-driver/default.nix             |  1 +
 .../src/test_driver/machine/nspawn_display.py | 69 ++++++++++++-------
 nixos/lib/testing/driver-configuration.nix    |  4 +-
 nixos/lib/testing/interactive.nix             | 19 +++--
 nixos/tests/all-tests.nix                     |  4 ++
 .../nixos-test-driver/nspawn-interactive.nix  | 46 ++++++++-----
 7 files changed, 95 insertions(+), 56 deletions(-)

diff --git a/nixos/doc/manual/development/running-nixos-tests-interactively.section.md b/nixos/doc/manual/development/running-nixos-tests-interactively.section.md
index 7dc6a6ce7a19..e38539d1bc16 100644
--- a/nixos/doc/manual/development/running-nixos-tests-interactively.section.md
+++ b/nixos/doc/manual/development/running-nixos-tests-interactively.section.md
@@ -43,11 +43,9 @@ test script).
 
 ## Graphical tests {#sec-nixos-test-interactive-graphical}
 
-For `systemd-nspawn` containers with X11 enabled, `.driverInteractive` opens
-TigerVNC once the X server is ready. It connects to the container's default
-X11 display through an x11vnc Unix socket in the shared directory and accepts
-keyboard and mouse input.
-Closing the viewer leaves the container running.
+For graphical `systemd-nspawn` containers, `.driverInteractive` opens TigerVNC
+once the X11 or Wayland session is ready. Closing the viewer leaves the
+container running.
 
 Because the nspawn driver runs as root, preserve the host graphical-session
 variables when starting it. For X11, use:
diff --git a/nixos/lib/test-driver/default.nix b/nixos/lib/test-driver/default.nix
index f3f2eb6212af..59a2fdffc9b5 100644
--- a/nixos/lib/test-driver/default.nix
+++ b/nixos/lib/test-driver/default.nix
@@ -77,6 +77,7 @@ buildPythonApplication {
     tests = removeAttrs nixosTests.nixos-test-driver [
       "containers"
       "nspawn-interactive"
+      "nspawn-interactive-wayland"
     ];
 
     # Not only test-driver specific things, but also tests verifying
diff --git a/nixos/lib/test-driver/src/test_driver/machine/nspawn_display.py b/nixos/lib/test-driver/src/test_driver/machine/nspawn_display.py
index 92eb52a2704e..e9641c92f5e8 100644
--- a/nixos/lib/test-driver/src/test_driver/machine/nspawn_display.py
+++ b/nixos/lib/test-driver/src/test_driver/machine/nspawn_display.py
@@ -133,6 +133,26 @@ class X11Display:
             )
         return ppm
 
+    def vnc_command(self, server_executable: Path, socket_path: Path) -> list[str]:
+        return [
+            str(server_executable),
+            "-display",
+            ":0",
+            "-auth",
+            "/root/.Xauthority",
+            "-unixsock",
+            str(socket_path),
+            "-desktop",
+            f"{self.machine.name} (nspawn)",
+            # Suppress the password warning for our private Unix socket.
+            "-nopw",
+            # Disable IPv4 and IPv6 TCP listeners; use only the Unix socket.
+            "-rfbport",
+            "0",
+            "-rfbportv6",
+            "0",
+        ]
+
 
 @dataclass
 class WaylandDisplay:
@@ -183,10 +203,24 @@ class WaylandDisplay:
         self.machine.succeed(shlex.join(["grim", "-t", "ppm", str(target)]))
         return ppm
 
+    def vnc_command(self, server_executable: Path, socket_path: Path) -> list[str]:
+        # Forward the test shell's session to the transient service.
+        return [
+            "--setenv=XDG_RUNTIME_DIR",
+            "--setenv=WAYLAND_DISPLAY",
+            str(server_executable),
+            "--config=/dev/null",
+            "--unix-socket",
+            "--disable-resizing",
+            "--name",
+            f"{self.machine.name} (nspawn)",
+            str(socket_path),
+        ]
+
 
 class NspawnVncConfiguration(BaseModel):
-    x11vnc: Path
-    tigervnc: Path
+    server: Path
+    viewer: Path
 
 
 def _container_running(machine: "NspawnMachine") -> bool:
@@ -200,12 +234,12 @@ class VncServer:
     def __init__(
         self,
         machine: "NspawnMachine",
-        x11vnc_executable: Path,
+        server_executable: Path,
         socket_path: Path,
         stop_event: threading.Event,
     ) -> None:
         self.machine = machine
-        self.x11vnc_executable = x11vnc_executable
+        self.server_executable = server_executable
         self.socket_path = socket_path
         self.stop_event = stop_event
 
@@ -213,24 +247,9 @@ class VncServer:
         container_socket = Path("/tmp/shared") / self.socket_path.relative_to(
             self.machine.shared_dir
         )
-        return [
-            str(self.x11vnc_executable),
-            "-display",
-            ":0",
-            "-auth",
-            "/root/.Xauthority",
-            "-unixsock",
-            str(container_socket),
-            "-desktop",
-            f"{self.machine.name} (nspawn)",
-            # Suppress the password warning for our private Unix socket.
-            "-nopw",
-            # Disable IPv4 and IPv6 TCP listeners; use only the Unix socket.
-            "-rfbport",
-            "0",
-            "-rfbportv6",
-            "0",
-        ]
+        return self.machine.display.vnc_command(
+            self.server_executable, container_socket
+        )
 
     def __enter__(self) -> Self:
         command = shlex.join(
@@ -324,7 +343,7 @@ class VncViewer:
 
 
 class NspawnVnc:
-    """Show a container's default X11 display in TigerVNC."""
+    """Show a container's configured graphical display in TigerVNC."""
 
     def __init__(
         self, machine: "NspawnMachine", configuration: NspawnVncConfiguration
@@ -353,7 +372,7 @@ class NspawnVnc:
                 host_socket = Path(directory) / "vnc.sock"
                 with VncServer(
                     self.machine,
-                    self.configuration.x11vnc,
+                    self.configuration.server,
                     host_socket,
                     self.stop_event,
                 ) as server:
@@ -362,7 +381,7 @@ class NspawnVnc:
 
                     with VncViewer(
                         self.machine,
-                        self.configuration.tigervnc,
+                        self.configuration.viewer,
                         host_socket,
                         self.stop_event,
                     ) as viewer:
diff --git a/nixos/lib/testing/driver-configuration.nix b/nixos/lib/testing/driver-configuration.nix
index 52ee03f5dac3..cc1efab7e1e3 100644
--- a/nixos/lib/testing/driver-configuration.nix
+++ b/nixos/lib/testing/driver-configuration.nix
@@ -50,11 +50,11 @@ in
               type = types.nullOr (
                 types.submodule {
                   options = {
-                    x11vnc = lib.mkOption {
+                    server = lib.mkOption {
                       internal = true;
                       type = types.path;
                     };
-                    tigervnc = lib.mkOption {
+                    viewer = lib.mkOption {
                       internal = true;
                       type = types.path;
                     };
diff --git a/nixos/lib/testing/interactive.nix b/nixos/lib/testing/interactive.nix
index 49958010c7c4..e7d898585880 100644
--- a/nixos/lib/testing/interactive.nix
+++ b/nixos/lib/testing/interactive.nix
@@ -46,12 +46,19 @@ in
   config = {
     interactive.qemu.package = hostPkgs.qemu;
     interactive.extraDriverArgs = [ "--interactive" ];
-    interactive.driverConfiguration.containers = lib.mapAttrs (_: machine: {
-      vnc = lib.mkIf machine.services.xserver.enable {
-        x11vnc = lib.getExe hostPkgs.x11vnc;
-        tigervnc = lib.getExe' hostPkgs.tigervnc "vncviewer";
-      };
-    }) config.containers;
+    interactive.driverConfiguration.containers = lib.mapAttrs (
+      _: machine:
+      let
+        backend = machine.test-support.displayBackend;
+        pkgs = machine.nixpkgs.pkgs;
+      in
+      {
+        vnc = lib.mkIf (backend != null) {
+          server = lib.getExe (if backend == "wayland" then pkgs.wayvnc else pkgs.x11vnc);
+          viewer = lib.getExe' hostPkgs.tigervnc "vncviewer";
+        };
+      }
+    ) config.containers;
     passthru.driverInteractive = config.interactive.driver;
   };
 }
diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 66b5da5f8dff..98fd11f46c11 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -199,6 +199,10 @@ in
     console-log = runTest ./nixos-test-driver/console-log.nix;
     containers = runTest ./nixos-test-driver/containers.nix;
     nspawn-interactive = runTest ./nixos-test-driver/nspawn-interactive.nix;
+    nspawn-interactive-wayland = runTest {
+      imports = [ ./nixos-test-driver/nspawn-interactive.nix ];
+      _module.args.wayland = true;
+    };
     nspawn-daemon-reexec-dbus = runTest ./nspawn-daemon-reexec-dbus.nix;
     multi-arch-test = runTest ./nixos-test-driver/multi-arch-test.nix;
     skip-typecheck = runTest ./nixos-test-driver/skip-typecheck.nix;
diff --git a/nixos/tests/nixos-test-driver/nspawn-interactive.nix b/nixos/tests/nixos-test-driver/nspawn-interactive.nix
index f37faf5bb4b8..c981794b0fe1 100644
--- a/nixos/tests/nixos-test-driver/nspawn-interactive.nix
+++ b/nixos/tests/nixos-test-driver/nspawn-interactive.nix
@@ -2,9 +2,13 @@
   config,
   hostPkgs,
   lib,
+  wayland,
   ...
 }:
 let
+  terminal = if wayland then "foot --title=input-test" else "xterm -title input-test -e";
+  vncServer = if wayland then "wayvnc" else "x11vnc";
+
   # This test script loads the nested driver's configuration.
   # Give that driver an empty script to avoid a circular store reference.
   interactiveConfig = hostPkgs.writers.writeJSON "interactive-driver-config.json" (
@@ -12,13 +16,18 @@ let
   );
 in
 {
-  name = "nspawn-interactive";
+  _module.args.wayland = lib.mkDefault false;
+
+  name = "nspawn-interactive" + lib.optionalString wayland "-wayland";
   meta.teams = [ lib.teams.test-driver ];
 
-  containers.machine = {
-    imports = [ ../common/x11.nix ];
-    virtualisation.vlans = [ ];
-  };
+  containers.machine =
+    { pkgs, ... }:
+    {
+      imports = [ (if wayland then ../common/wayland.nix else ../common/x11.nix) ];
+      environment.systemPackages = lib.optional wayland pkgs.foot;
+      virtualisation.vlans = [ ];
+    };
 
   # Run a nested interactive driver under Xvfb, type into the container through
   # TigerVNC, and check that closing the viewer leaves the container running.
@@ -53,23 +62,15 @@ in
 
     def open_guest_terminal(machine: NspawnMachine) -> None:
         # Keep the shell prompt from replacing the terminal's window title.
-        machine.execute("xterm -title input-test -e bash --noprofile --norc >&2 &")
+        machine.execute("${terminal} bash --noprofile --norc >&2 &")
         machine.wait_for_window("input-test")
 
-    def focus_terminal_in_viewer(machine: NspawnMachine, window: str) -> None:
+    def run_command_in_terminal(window: str, command: str) -> None:
         xdotool("windowraise", window)
         xdotool("windowfocus", "--sync", window)
         xdotool("mousemove", "--window", window, "150", "200")
         xdotool("click", "1")
 
-        machine.wait_until_succeeds(
-            'test "$(xdotool getwindowfocus getwindowname)" = input-test'
-        )
-
-    def run_command_in_terminal(
-        machine: NspawnMachine, window: str, command: str
-    ) -> None:
-        focus_terminal_in_viewer(machine, window)
         xdotool("type", "--delay", "50", command)
         xdotool("key", "Return")
 
@@ -108,14 +109,23 @@ in
 
             with subtest("type through the viewer"):
                 window = wait_for_viewer()
-                machine.fail("ss -H -lntp | grep -w x11vnc")
+                machine.fail("ss -H -lntp | grep -w ${vncServer}")
                 open_guest_terminal(machine)
-                run_command_in_terminal(machine, window, "echo viewer-input > /tmp/viewer-input")
+                run_command_in_terminal(window, "echo viewer-input > /tmp/viewer-input")
                 machine.wait_until_succeeds("grep -qx viewer-input /tmp/viewer-input")
 
+            with subtest("driver input and screenshots use the same display"):
+                machine.send_chars("discard this")
+                machine.send_key("ctrl-u")
+                machine.send_chars("printf '%s' 'Mixed +_-!? text' > /tmp/driver-input\n")
+                machine.wait_until_succeeds(
+                    "test \"$(cat /tmp/driver-input)\" = 'Mixed +_-!? text'"
+                )
+                machine.screenshot("guest")
+
             with subtest("closing the viewer leaves the container running"):
                 xdotool("windowclose", window)
-                machine.wait_until_fails("pgrep -x x11vnc")
+                machine.wait_until_fails("pgrep -x ${vncServer}")
                 machine.succeed("test -s /tmp/viewer-input")
   '';
 }
