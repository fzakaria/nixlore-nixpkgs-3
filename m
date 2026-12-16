From: "Ihar Hrachyshka" <ihar.hrachyshka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] nixos-test-driver: support Wayland in nspawn
Date: Wed, 16 Dec 2026 04:36:27 +0000
Message-ID: <603052.patch.73e04e96f481@nixpkgs.nixlore.dev>
In-Reply-To: <603052@nixpkgs.nixlore.dev>
References: <603052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603052/commits/73e04e96f481c62003fef66e26bf36d6649c3dc2
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Codex, GPT-6.3-Astra medium
---
 .../writing-nixos-tests.section.md            |  4 ++
 .../lib/test-driver/src/test_driver/driver.py |  4 +-
 .../src/test_driver/machine/__init__.py       |  7 ++-
 .../src/test_driver/machine/nspawn_display.py | 56 ++++++++++++++++++-
 nixos/lib/testing/driver-configuration.nix    |  8 +++
 .../modules/testing/test-instrumentation.nix  | 36 +++++++++---
 nixos/tests/all-tests.nix                     |  7 +++
 nixos/tests/common/wayland.nix                | 44 +++++++++++++++
 nixos/tests/firefox.nix                       | 27 ++++++++-
 9 files changed, 180 insertions(+), 13 deletions(-)
 create mode 100644 nixos/tests/common/wayland.nix

diff --git a/nixos/doc/manual/development/writing-nixos-tests.section.md b/nixos/doc/manual/development/writing-nixos-tests.section.md
index cbe6454008cd..7fb134a8cac0 100644
--- a/nixos/doc/manual/development/writing-nixos-tests.section.md
+++ b/nixos/doc/manual/development/writing-nixos-tests.section.md
@@ -178,6 +178,10 @@ machines in a NixOS test, whether they are virtual machines or containers:
 
 #### Configuring `systemd-nspawn` containers {#ssec-nixos-test-nspawn-containers}
 
+For graphical containers, import `nixos/tests/common/x11.nix` or
+`nixos/tests/common/wayland.nix` (headless Sway). Use `machine.wait_for_display()`
+to wait for either session. See `nixos/tests/firefox.nix` for an example.
+
 Some options are specific to `systemd-nspawn` containers:
 
 `virtualisation.systemd-nspawn.options`
diff --git a/nixos/lib/test-driver/src/test_driver/driver.py b/nixos/lib/test-driver/src/test_driver/driver.py
index 47ed6c1c0715..60a4ec8de1d4 100644
--- a/nixos/lib/test-driver/src/test_driver/driver.py
+++ b/nixos/lib/test-driver/src/test_driver/driver.py
@@ -30,7 +30,7 @@ from test_driver.machine import (
     QemuMachine,
     retry,
 )
-from test_driver.machine.nspawn_display import NspawnVncConfiguration
+from test_driver.machine.nspawn_display import DisplayBackend, NspawnVncConfiguration
 from test_driver.polling_condition import PollingCondition
 from test_driver.vlan import VLan
 
@@ -39,6 +39,7 @@ class NodeConfiguration(BaseModel):
     name: str
     start_script: Path
     vnc: NspawnVncConfiguration | None = None
+    display_backend: DisplayBackend = "x11"
 
 
 class DriverConfiguration(BaseModel):
@@ -243,6 +244,7 @@ class Driver:
                 name=name,
                 start_command=container_config.start_script.as_posix(),
                 vnc=container_config.vnc if self.interactive else None,
+                display_backend=container_config.display_backend,
                 tmp_dir=tmp_dir,
                 logger=self.logger,
                 keep_machine_state=self.keep_machine_state,
diff --git a/nixos/lib/test-driver/src/test_driver/machine/__init__.py b/nixos/lib/test-driver/src/test_driver/machine/__init__.py
index 4ec66dba54f6..c00f37adb5f7 100644
--- a/nixos/lib/test-driver/src/test_driver/machine/__init__.py
+++ b/nixos/lib/test-driver/src/test_driver/machine/__init__.py
@@ -33,8 +33,10 @@ from test_driver.efi import EfiVariable, EfiVars
 from test_driver.errors import MachineError, RequestedAssertionFailed
 from test_driver.logger import AbstractLogger
 from test_driver.machine.nspawn_display import (
+    DisplayBackend,
     NspawnVnc,
     NspawnVncConfiguration,
+    WaylandDisplay,
     X11Display,
     x11_window_names,
 )
@@ -1754,6 +1756,7 @@ class NspawnMachine(BaseMachine):
         callbacks: list[Callable] | None = None,
         keep_machine_state: bool = False,
         vnc: NspawnVncConfiguration | None = None,
+        display_backend: DisplayBackend = "x11",
     ):
         # TODO: don't compute `name` from `start_command` path, instead thread it down explicitly.
         # See analogous TODO in `QemuStartCommand::machine_name`.
@@ -1767,7 +1770,9 @@ class NspawnMachine(BaseMachine):
         )
 
         self.start_command = start_command
-        self.display = X11Display(self)
+        self.display = (
+            WaylandDisplay(self) if display_backend == "wayland" else X11Display(self)
+        )
         self.vnc_configuration = vnc
         self.vnc = None
         self.process = None
diff --git a/nixos/lib/test-driver/src/test_driver/machine/nspawn_display.py b/nixos/lib/test-driver/src/test_driver/machine/nspawn_display.py
index 382f9612d84c..92eb52a2704e 100644
--- a/nixos/lib/test-driver/src/test_driver/machine/nspawn_display.py
+++ b/nixos/lib/test-driver/src/test_driver/machine/nspawn_display.py
@@ -1,4 +1,5 @@
 import datetime as dt
+import json
 import re
 import shlex
 import socket
@@ -8,7 +9,7 @@ import threading
 import time
 from dataclasses import dataclass
 from pathlib import Path
-from typing import TYPE_CHECKING, Self
+from typing import TYPE_CHECKING, Any, Literal, Self
 
 from pydantic import BaseModel
 
@@ -18,6 +19,9 @@ from test_driver.errors import MachineError
 if TYPE_CHECKING:
     from test_driver.machine import BaseMachine, NspawnMachine
 
+
+DisplayBackend = Literal["x11", "wayland"]
+
 # send_key uses QEMU key names, with "\n" as a driver alias for Return.
 # QEMU names: https://www.qemu.org/docs/master/interop/qemu-qmp-ref.html#enum-QKeyCode
 # xdotool names: https://github.com/jordansissel/xdotool/blob/main/xdotool.pod#keyboard-commands
@@ -130,6 +134,56 @@ class X11Display:
         return ppm
 
 
+@dataclass
+class WaylandDisplay:
+    machine: "NspawnMachine"
+
+    def wait_ready(self, timeout: Duration) -> None:
+        self.machine.wait_until_succeeds(
+            'test -S "$XDG_RUNTIME_DIR/$WAYLAND_DISPLAY" && '
+            "swaymsg -t get_inputs -p | grep -q 'Type: Keyboard'",
+            timeout=timeout,
+        )
+
+    def window_names(self) -> list[str]:
+        def walk(node: dict[str, Any]) -> list[str]:
+            names = []
+            if node.get("pid") is not None and node.get("name"):
+                names.append(node["name"])
+
+            for child in node.get("nodes", []) + node.get("floating_nodes", []):
+                names.extend(walk(child))
+            return names
+
+        return walk(json.loads(self.machine.succeed("swaymsg -t get_tree -r")))
+
+    def send_chars(self, chars: str, delay: Duration | None) -> None:
+        milliseconds = round(as_seconds(delay) * 1000) if delay is not None else 0
+        options = ["-d", str(milliseconds)] if milliseconds else []
+        self.machine.succeed(shlex.join(["wtype", *options, "--", chars]))
+
+    def send_key(self, key: str) -> None:
+        if len(key) == 1 and key.isprintable():
+            self.send_chars(key, None)
+            return
+
+        modifiers, keysym = parse_key(key)
+        modifiers = ["logo" if name == "super" else name for name in modifiers]
+        command = ["wtype"]
+        for modifier in modifiers:
+            command.extend(["-M", modifier])
+        command.extend(["-k", keysym])
+        for modifier in reversed(modifiers):
+            command.extend(["-m", modifier])
+        self.machine.succeed(shlex.join(command))
+
+    def screenshot(self, directory: Path) -> Path:
+        ppm = directory / "screen.ppm"
+        target = Path("/tmp/shared") / directory.name / ppm.name
+        self.machine.succeed(shlex.join(["grim", "-t", "ppm", str(target)]))
+        return ppm
+
+
 class NspawnVncConfiguration(BaseModel):
     x11vnc: Path
     tigervnc: Path
diff --git a/nixos/lib/testing/driver-configuration.nix b/nixos/lib/testing/driver-configuration.nix
index 2f30ec0e95db..52ee03f5dac3 100644
--- a/nixos/lib/testing/driver-configuration.nix
+++ b/nixos/lib/testing/driver-configuration.nix
@@ -37,6 +37,13 @@ in
         options = {
           vms = nodeConfigurationAttrs { };
           containers = nodeConfigurationAttrs {
+            display_backend = lib.mkOption {
+              internal = true;
+              type = types.enum [
+                "x11"
+                "wayland"
+              ];
+            };
             vnc = lib.mkOption {
               internal = true;
               default = null;
@@ -90,6 +97,7 @@ in
       containers = lib.mapAttrs (name: value: {
         inherit name;
         start_script = lib.getExe value.system.build.nspawn;
+        display_backend = lib.defaultTo "x11" value.test-support.displayBackend;
       }) config.containers;
       vlans = lib.unique (
         lib.concatMap (
diff --git a/nixos/modules/testing/test-instrumentation.nix b/nixos/modules/testing/test-instrumentation.nix
index bfb0c647b062..8a1ecea49043 100644
--- a/nixos/modules/testing/test-instrumentation.nix
+++ b/nixos/modules/testing/test-instrumentation.nix
@@ -86,6 +86,22 @@ in
 
 {
 
+  options.test-support.displayBackend = mkOption {
+    type = types.nullOr (
+      types.enum [
+        "x11"
+        "wayland"
+      ]
+    );
+    default = if config.services.xserver.enable then "x11" else null;
+    defaultText = lib.literalExpression ''if config.services.xserver.enable then "x11" else null'';
+    description = ''
+      Graphical session for nspawn tests, or null for no interactive display.
+      Wayland requires Sway and WAYLAND_DISPLAY, XDG_RUNTIME_DIR, and SWAYSOCK
+      in the test shell environment.
+    '';
+  };
+
   options.testing = {
     backdoor = lib.mkEnableOption "backdoor service in stage 2" // {
       # See assertion below for why the backdoor doesn't work with containers.
@@ -227,13 +243,19 @@ in
     environment.systemPackages = [
       pkgs.xwininfo
     ]
-    ++ lib.optionals config.boot.isNspawnContainer [
-      # Unlike a QEMU machine, an nspawn container has no monitor that can
-      # capture its display or inject keyboard input, so the test driver uses
-      # `xwd' and `xdotool' inside the container instead.
-      pkgs.xdotool
-      pkgs.xwd
-    ];
+    # Containers need guest tools for keyboard input and screenshots.
+    ++ lib.optionals config.boot.isNspawnContainer (
+      if config.test-support.displayBackend == "wayland" then
+        [
+          pkgs.wtype
+          pkgs.grim
+        ]
+      else
+        [
+          pkgs.xdotool
+          pkgs.xwd
+        ]
+    );
 
     # Log everything to the serial console.
     services.journald.settings.Journal = {
diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 5a752dc1ff57..30fed8276856 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -675,6 +675,13 @@ in
     _module.args.firefoxPackage = pkgs.firefox-esr-153;
   };
   firefox-syncserver = discoverTests (import ./firefox-syncserver.nix);
+  firefox-wayland = runTest {
+    imports = [ ./firefox.nix ];
+    _module.args = {
+      firefoxPackage = pkgs.firefox;
+      wayland = true;
+    };
+  };
   firefox_decrypt = runTest ./firefox_decrypt.nix;
   firefoxpwa = runTest ./firefoxpwa.nix;
   firejail = runTest ./firejail.nix;
diff --git a/nixos/tests/common/wayland.nix b/nixos/tests/common/wayland.nix
new file mode 100644
index 000000000000..3a61b977aa0f
--- /dev/null
+++ b/nixos/tests/common/wayland.nix
@@ -0,0 +1,44 @@
+{ lib, pkgs, ... }:
+let
+  sway = pkgs.sway.override { dbusSupport = false; };
+  runtimeDir = "nixos-test-wayland";
+  session = {
+    XDG_RUNTIME_DIR = "/run/${runtimeDir}";
+    SWAYSOCK = "/run/${runtimeDir}/sway-ipc.sock";
+  };
+  swayConfig = pkgs.writeText "test-sway.conf" ''
+    xwayland disable
+    output HEADLESS-1 mode 1024x768
+
+    # Keep an idle keyboard on the seat between driver commands. Otherwise
+    # clients can miss the first key press while binding a new wl_keyboard.
+    # wtype keeps its keyboard until stdin reaches EOF.
+    exec ${lib.getExe' pkgs.coreutils "sleep"} infinity | ${lib.getExe pkgs.wtype} -
+  '';
+in
+{
+  test-support.displayBackend = "wayland";
+
+  environment.systemPackages = [ sway ];
+  environment.variables = session // {
+    WAYLAND_DISPLAY = "wayland-1";
+  };
+
+  fonts.enableDefaultPackages = true;
+
+  systemd.services.test-wayland = {
+    wantedBy = [ "multi-user.target" ];
+    # Sway runs exec commands through sh.
+    path = [ pkgs.bash ];
+    environment = session // {
+      WLR_BACKENDS = "headless";
+      WLR_RENDERER = "pixman";
+    };
+    serviceConfig = {
+      ExecStart = "${lib.getExe sway} --config ${swayConfig}";
+      RuntimeDirectory = runtimeDir;
+      RuntimeDirectoryMode = "0700";
+      Restart = "on-failure";
+    };
+  };
+}
diff --git a/nixos/tests/firefox.nix b/nixos/tests/firefox.nix
index b54399a30b49..59683bedb60b 100644
--- a/nixos/tests/firefox.nix
+++ b/nixos/tests/firefox.nix
@@ -2,10 +2,13 @@
   lib,
   pkgs,
   firefoxPackage,
+  wayland,
   ...
 }:
 {
-  name = firefoxPackage.pname;
+  _module.args.wayland = lib.mkDefault false;
+
+  name = firefoxPackage.pname + lib.optionalString wayland "-wayland";
 
   meta = with pkgs.lib.maintainers; {
     maintainers = [ shlevy ];
@@ -13,9 +16,27 @@
 
   containers.machine =
     { ... }:
-
+    let
+      busAddress = "unix:path=/run/firefox/bus";
+    in
     {
-      imports = [ ./common/x11.nix ];
+      imports = [ (if wayland then ./common/wayland.nix else ./common/x11.nix) ];
+
+      environment.variables = lib.mkIf wayland {
+        MOZ_ENABLE_WAYLAND = "1";
+        DBUS_SESSION_BUS_ADDRESS = busAddress;
+      };
+
+      # The second Firefox invocation uses D-Bus to open a tab in the first.
+      systemd.services.firefox-session-bus = lib.mkIf wayland {
+        wantedBy = [ "multi-user.target" ];
+        before = [ "test-wayland.service" ];
+        serviceConfig = {
+          RuntimeDirectory = "firefox";
+          Type = "forking";
+          ExecStart = "${lib.getExe' pkgs.dbus "dbus-daemon"} --session --fork --address=${busAddress}";
+        };
+      };
 
       programs.firefox = {
         enable = true;
