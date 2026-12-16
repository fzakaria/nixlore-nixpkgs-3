From: "Ihar Hrachyshka" <ihar.hrachyshka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] nixos-test-driver: extract X11Display
Date: Wed, 16 Dec 2026 04:36:26 +0000
Message-ID: <603052.patch.04f19a7772d2@nixpkgs.nixlore.dev>
In-Reply-To: <603052@nixpkgs.nixlore.dev>
References: <603052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603052/commits/04f19a7772d28fe324f988a3b863f604babba01a
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Codex, GPT-6.3-Astra medium
---
 .../src/test_driver/machine/__init__.py       | 151 +++---------------
 .../src/test_driver/machine/nspawn_display.py | 119 +++++++++++++-
 2 files changed, 140 insertions(+), 130 deletions(-)

diff --git a/nixos/lib/test-driver/src/test_driver/machine/__init__.py b/nixos/lib/test-driver/src/test_driver/machine/__init__.py
index 1fc70d722f78..4ec66dba54f6 100644
--- a/nixos/lib/test-driver/src/test_driver/machine/__init__.py
+++ b/nixos/lib/test-driver/src/test_driver/machine/__init__.py
@@ -32,7 +32,12 @@ from test_driver.duration import (
 from test_driver.efi import EfiVariable, EfiVars
 from test_driver.errors import MachineError, RequestedAssertionFailed
 from test_driver.logger import AbstractLogger
-from test_driver.machine.nspawn_display import NspawnVnc, NspawnVncConfiguration
+from test_driver.machine.nspawn_display import (
+    NspawnVnc,
+    NspawnVncConfiguration,
+    X11Display,
+    x11_window_names,
+)
 from test_driver.machine.ocr import (
     perform_ocr_on_screenshot,
     perform_ocr_variants_on_screenshot,
@@ -102,71 +107,6 @@ CHAR_TO_KEY = {
     ")": "shift-0x0B",
 }
 
-# send_key uses QEMU key names, with "\n" as a driver alias for Return.
-# QEMU names: https://www.qemu.org/docs/master/interop/qemu-qmp-ref.html#enum-QKeyCode
-# xdotool names: https://github.com/jordansissel/xdotool/blob/main/xdotool.pod#keyboard-commands
-# QEMU key name (or "\n") -> X11 keysym name.
-XDOTOOL_KEY_ALIASES = {
-    "\n": "Return",
-    "alt": "Alt_L",
-    "alt_r": "Alt_R",
-    "backspace": "BackSpace",
-    "delete": "Delete",
-    "down": "Down",
-    "esc": "Escape",
-    "kp_enter": "KP_Enter",
-    "left": "Left",
-    "meta_l": "Super_L",
-    "meta_r": "Super_R",
-    "ret": "Return",
-    "right": "Right",
-    "shift": "Shift_L",
-    "spc": "space",
-    "tab": "Tab",
-    "up": "Up",
-}
-
-# QEMU modifier name -> xdotool modifier name.
-XDOTOOL_MODIFIER_ALIASES = {
-    "alt": "alt",
-    "ctrl": "ctrl",
-    "meta_l": "super",
-    "meta_r": "super",
-    "shift": "shift",
-}
-
-
-def xdotool_key_sequence(key: str) -> str:
-    """Translate a QEMU-style key chord to xdotool syntax.
-
-    >>> xdotool_key_sequence("ctrl-alt-ret")
-    'ctrl+alt+Return'
-    >>> xdotool_key_sequence("meta_l-x")
-    'super+x'
-    >>> xdotool_key_sequence("alt-f4")
-    'alt+F4'
-
-    A modifier on its own is a regular key:
-
-    >>> xdotool_key_sequence("shift")
-    'Shift_L'
-
-    A "-" that follows a modifier is the key itself, not a separator:
-
-    >>> xdotool_key_sequence("ctrl--")
-    'ctrl+-'
-    """
-    parts = key.split("-")
-    modifiers = []
-    while len(parts) > 1 and parts[0] in XDOTOOL_MODIFIER_ALIASES:
-        modifiers.append(XDOTOOL_MODIFIER_ALIASES[parts.pop(0)])
-
-    base = "-".join(parts)
-    base = XDOTOOL_KEY_ALIASES.get(base, base)
-    if re.fullmatch(r"f\d+", base):
-        base = base.upper()
-    return "+".join([*modifiers, base])
-
 
 def make_command(args: list) -> str:
     """Join arguments into a shell command, quoting each one as a single word.
@@ -717,9 +657,7 @@ class BaseMachine(ABC):
             retry(check_file, as_timedelta(timeout))
 
     def get_window_names(self) -> list[str]:
-        return self.succeed(
-            r"xwininfo -root -tree | sed 's/.*0x[0-9a-f]* \"\([^\"]*\)\".*/\1/; t; d'"
-        ).splitlines()
+        return x11_window_names(self)
 
     @abstractmethod
     def wait_for_display(self, timeout: Duration = dt.timedelta(minutes=15)) -> None:
@@ -1829,6 +1767,7 @@ class NspawnMachine(BaseMachine):
         )
 
         self.start_command = start_command
+        self.display = X11Display(self)
         self.vnc_configuration = vnc
         self.vnc = None
         self.process = None
@@ -1847,42 +1786,13 @@ class NspawnMachine(BaseMachine):
         """
         _warn_if_numeric_duration(timeout, "wait_for_x")
 
-        def check_x(_last_try: bool) -> bool:
-            status, _ = self.execute("xwininfo -root >/dev/null")
-            return status == 0
-
-        with self.nested("waiting for the X11 server"):
-            retry(check_x, as_timedelta(timeout))
+        X11Display(self).wait_ready(as_timedelta(timeout))
 
     def wait_for_display(self, timeout: Duration = dt.timedelta(minutes=15)) -> None:
-        self.wait_for_x(timeout)
-
-    @staticmethod
-    def _xdotool_command(key: str) -> str:
-        """Build the xdotool command that presses a QEMU-style key.
-
-        Literal characters get typed to avoid key syntax, e.g. "+" as a chord
-        separator:
-
-        >>> print(NspawnMachine._xdotool_command("a"))
-        xdotool type --clearmodifiers --delay 0 -- a
-        >>> print(NspawnMachine._xdotool_command("+"))
-        xdotool type --clearmodifiers --delay 0 -- +
+        self.display.wait_ready(timeout)
 
-        Everything else is a key chord:
-
-        >>> print(NspawnMachine._xdotool_command("ctrl-alt-ret"))
-        xdotool key --clearmodifiers ctrl+alt+Return
-        >>> print(NspawnMachine._xdotool_command("\\n"))
-        xdotool key --clearmodifiers Return
-        """
-        if len(key) == 1 and key.isprintable():
-            return make_command(
-                ["xdotool", "type", "--clearmodifiers", "--delay", 0, "--", key]
-            )
-        return make_command(
-            ["xdotool", "key", "--clearmodifiers", xdotool_key_sequence(key)]
-        )
+    def get_window_names(self) -> list[str]:
+        return self.display.window_names()
 
     def send_key(
         self,
@@ -1893,38 +1803,21 @@ class NspawnMachine(BaseMachine):
         _warn_if_numeric_duration(delay, "send_key")
         context = self.nested(f"sending key {repr(key)}") if log else nullcontext()
         with context:
-            self.succeed(self._xdotool_command(key))
+            self.display.send_key(key)
             if delay is not None:
                 time.sleep(as_seconds(delay))
 
+    def send_chars(
+        self, chars: str, delay: Duration | None = dt.timedelta(milliseconds=10)
+    ) -> None:
+        _warn_if_numeric_duration(delay, "send_chars")
+        with self.nested(f"sending keys {repr(chars)}"):
+            self.display.send_chars(chars, delay)
+
     @contextmanager
     def _managed_screenshot(self) -> Generator[Path]:
-        # xwd writes inside the container and xwdtopnm reads on the host, so
-        # the intermediate files must live in their shared directory.
-        with tempfile.TemporaryDirectory(dir=self.shared_dir) as shared_td:
-            shared_path = Path(shared_td)
-            xwd_path = shared_path / "screen.xwd"
-            ppm_path = shared_path / "screen.ppm"
-            machine_xwd_path = Path("/tmp/shared") / shared_path.name / xwd_path.name
-
-            self.succeed(
-                make_command(
-                    [
-                        "xwd",
-                        "-root",
-                        "-silent",
-                        "-out",
-                        machine_xwd_path,
-                    ]
-                )
-            )
-            with ppm_path.open("wb") as ppm:
-                ret = subprocess.run(["xwdtopnm", xwd_path], stdout=ppm)
-            if ret.returncode != 0:
-                raise MachineError(
-                    f"{self.name}: Cannot convert screenshot (xwdtopnm returned code {ret.returncode})"
-                )
-            yield ppm_path
+        with tempfile.TemporaryDirectory(dir=self.shared_dir) as directory:
+            yield self.display.screenshot(Path(directory))
 
     def ssh_backdoor_command(self) -> str:
         # documented in systemd-ssh-generator(8) and https://systemd.io/CONTAINER_INTERFACE/
diff --git a/nixos/lib/test-driver/src/test_driver/machine/nspawn_display.py b/nixos/lib/test-driver/src/test_driver/machine/nspawn_display.py
index bfe082e01036..382f9612d84c 100644
--- a/nixos/lib/test-driver/src/test_driver/machine/nspawn_display.py
+++ b/nixos/lib/test-driver/src/test_driver/machine/nspawn_display.py
@@ -1,16 +1,133 @@
 import datetime as dt
+import re
 import shlex
 import socket
 import subprocess
 import tempfile
 import threading
+import time
+from dataclasses import dataclass
 from pathlib import Path
 from typing import TYPE_CHECKING, Self
 
 from pydantic import BaseModel
 
+from test_driver.duration import Duration, as_seconds
+from test_driver.errors import MachineError
+
 if TYPE_CHECKING:
-    from test_driver.machine import NspawnMachine
+    from test_driver.machine import BaseMachine, NspawnMachine
+
+# send_key uses QEMU key names, with "\n" as a driver alias for Return.
+# QEMU names: https://www.qemu.org/docs/master/interop/qemu-qmp-ref.html#enum-QKeyCode
+# xdotool names: https://github.com/jordansissel/xdotool/blob/main/xdotool.pod#keyboard-commands
+# QEMU key name (or "\n") -> X11 keysym name.
+KEY_ALIASES = {
+    "\n": "Return",
+    "alt": "Alt_L",
+    "alt_r": "Alt_R",
+    "backspace": "BackSpace",
+    "delete": "Delete",
+    "down": "Down",
+    "esc": "Escape",
+    "kp_enter": "KP_Enter",
+    "left": "Left",
+    "meta_l": "Super_L",
+    "meta_r": "Super_R",
+    "ret": "Return",
+    "right": "Right",
+    "shift": "Shift_L",
+    "spc": "space",
+    "tab": "Tab",
+    "up": "Up",
+}
+
+# Map both Meta keys to the same modifier in a chord.
+MODIFIER_ALIASES = {
+    "alt": "alt",
+    "ctrl": "ctrl",
+    "meta_l": "super",
+    "meta_r": "super",
+    "shift": "shift",
+}
+
+
+def parse_key(key: str) -> tuple[list[str], str]:
+    """Split a QEMU key chord into modifiers and a keysym.
+
+    >>> parse_key("ctrl-alt-ret")
+    (['ctrl', 'alt'], 'Return')
+    >>> parse_key("meta_l-x")
+    (['super'], 'x')
+    >>> parse_key("alt-f4")
+    (['alt'], 'F4')
+    >>> parse_key("shift")
+    ([], 'Shift_L')
+    >>> parse_key("ctrl--")
+    (['ctrl'], '-')
+    """
+    parts = key.split("-")
+    modifiers = []
+    while len(parts) > 1 and parts[0] in MODIFIER_ALIASES:
+        modifiers.append(MODIFIER_ALIASES[parts.pop(0)])
+
+    base = "-".join(parts)
+    base = KEY_ALIASES.get(base, base)
+    if re.fullmatch(r"f\d+", base):
+        base = base.upper()
+    return modifiers, base
+
+
+def x11_window_names(machine: "BaseMachine") -> list[str]:
+    return machine.succeed(
+        r"xwininfo -root -tree | sed 's/.*0x[0-9a-f]* \"\([^\"]*\)\".*/\1/; t; d'"
+    ).splitlines()
+
+
+@dataclass
+class X11Display:
+    machine: "NspawnMachine"
+
+    def wait_ready(self, timeout: Duration) -> None:
+        self.machine.wait_until_succeeds("xwininfo -root >/dev/null", timeout=timeout)
+
+    def window_names(self) -> list[str]:
+        return x11_window_names(self.machine)
+
+    def send_chars(self, chars: str, delay: Duration | None) -> None:
+        for char in chars:
+            self.send_key(char)
+            if delay is not None:
+                time.sleep(as_seconds(delay))
+
+    def send_key(self, key: str) -> None:
+        # Type literal characters like "+" to avoid xdotool's chord syntax.
+        if len(key) == 1 and key.isprintable():
+            command = ["xdotool", "type", "--clearmodifiers", "--delay", "0", "--", key]
+        else:
+            modifiers, keysym = parse_key(key)
+            command = [
+                "xdotool",
+                "key",
+                "--clearmodifiers",
+                "+".join([*modifiers, keysym]),
+            ]
+        self.machine.succeed(shlex.join(command))
+
+    def screenshot(self, directory: Path) -> Path:
+        xwd = directory / "screen.xwd"
+        ppm = directory / "screen.ppm"
+        target = Path("/tmp/shared") / directory.name / xwd.name
+        self.machine.succeed(
+            shlex.join(["xwd", "-root", "-silent", "-out", str(target)])
+        )
+        with ppm.open("wb") as output:
+            result = subprocess.run(["xwdtopnm", xwd], stdout=output)
+        if result.returncode != 0:
+            raise MachineError(
+                f"{self.machine.name}: Cannot convert screenshot (xwdtopnm returned code {result.returncode})"
+            )
+        return ppm
 
 
 class NspawnVncConfiguration(BaseModel):
