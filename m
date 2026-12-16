From: "Ihar Hrachyshka" <ihar.hrachyshka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] nixos-test-driver: add wait_for_display
Date: Wed, 16 Dec 2026 04:36:25 +0000
Message-ID: <603052.patch.8cb459c4be57@nixpkgs.nixlore.dev>
In-Reply-To: <603052@nixpkgs.nixlore.dev>
References: <603052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603052/commits/8cb459c4be57b7cf66cd29bbdfd7cb60e8a5d8a1
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Codex, GPT-6.3-Astra medium
---
 .../test-driver/src/test_driver/machine/__init__.py | 13 ++++++++++++-
 .../src/test_driver/machine/nspawn_display.py       |  2 +-
 nixos/tests/firefox.nix                             |  6 +++---
 3 files changed, 16 insertions(+), 5 deletions(-)

diff --git a/nixos/lib/test-driver/src/test_driver/machine/__init__.py b/nixos/lib/test-driver/src/test_driver/machine/__init__.py
index 93d2c42e2e29..1fc70d722f78 100644
--- a/nixos/lib/test-driver/src/test_driver/machine/__init__.py
+++ b/nixos/lib/test-driver/src/test_driver/machine/__init__.py
@@ -721,11 +721,16 @@ class BaseMachine(ABC):
             r"xwininfo -root -tree | sed 's/.*0x[0-9a-f]* \"\([^\"]*\)\".*/\1/; t; d'"
         ).splitlines()
 
+    @abstractmethod
+    def wait_for_display(self, timeout: Duration = dt.timedelta(minutes=15)) -> None:
+        """Wait until the configured graphical session accepts connections."""
+        ...
+
     def wait_for_window(
         self, regexp: str, timeout: Duration = dt.timedelta(minutes=15)
     ) -> None:
         """
-        Wait until an X11 window has appeared whose name matches the given
+        Wait until a window has appeared whose name matches the given
         regular expression, e.g., `wait_for_window("Terminal")`.
         """
         _warn_if_numeric_duration(timeout, "wait_for_window")
@@ -1687,6 +1692,9 @@ class QemuMachine(BaseMachine):
         with self.nested("waiting for the X11 server"):
             retry(check_x, as_timedelta(timeout))
 
+    def wait_for_display(self, timeout: Duration = dt.timedelta(minutes=15)) -> None:
+        self.wait_for_x(timeout)
+
     def forward_port(self, host_port: int = 8080, guest_port: int = 80) -> None:
         """
         Forward a TCP port on the host to a TCP port on the guest.
@@ -1846,6 +1854,9 @@ class NspawnMachine(BaseMachine):
         with self.nested("waiting for the X11 server"):
             retry(check_x, as_timedelta(timeout))
 
+    def wait_for_display(self, timeout: Duration = dt.timedelta(minutes=15)) -> None:
+        self.wait_for_x(timeout)
+
     @staticmethod
     def _xdotool_command(key: str) -> str:
         """Build the xdotool command that presses a QEMU-style key.
diff --git a/nixos/lib/test-driver/src/test_driver/machine/nspawn_display.py b/nixos/lib/test-driver/src/test_driver/machine/nspawn_display.py
index d751eaf0cbfa..bfe082e01036 100644
--- a/nixos/lib/test-driver/src/test_driver/machine/nspawn_display.py
+++ b/nixos/lib/test-driver/src/test_driver/machine/nspawn_display.py
@@ -174,7 +174,7 @@ class NspawnVnc:
 
     def _run(self) -> None:
         try:
-            self.machine.wait_for_x()
+            self.machine.wait_for_display()
             if self.stop_event.is_set():
                 return
 
diff --git a/nixos/tests/firefox.nix b/nixos/tests/firefox.nix
index 33d406567984..b54399a30b49 100644
--- a/nixos/tests/firefox.nix
+++ b/nixos/tests/firefox.nix
@@ -96,11 +96,11 @@
               machine.sleep(duration=timedelta(seconds=2))
 
 
-      machine.wait_for_x()
+      machine.wait_for_display()
 
       with subtest("Wait until Firefox has finished loading the Valgrind docs page"):
           machine.execute(
-              "xterm -e '${exe} file://${pkgs.valgrind.doc}/share/doc/valgrind/html/index.html' >&2 &"
+              "${exe} file://${pkgs.valgrind.doc}/share/doc/valgrind/html/index.html >&2 &"
           )
           machine.wait_for_window("Valgrind")
           machine.sleep(duration=timedelta(seconds=40))
@@ -121,7 +121,7 @@
 
       with subtest("Wait until Firefox draws the developer tool panel"):
           machine.sleep(duration=timedelta(seconds=10))
-          machine.succeed("xwininfo -root -tree | grep Valgrind")
+          machine.wait_for_window("Valgrind")
           machine.screenshot("screen")
     '';
 
