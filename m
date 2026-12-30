From: =?utf-8?q?=C4=B0lkecan_Bozdo=C4=9Fan?= <ilkecan@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/test-driver: limit the duration of Tesseract runs in wait_for_text
Date: Wed, 30 Dec 2026 19:29:39 +0000
Message-ID: <609542.patch.aa67dfd5876d@nixpkgs.nixlore.dev>
In-Reply-To: <609542@nixpkgs.nixlore.dev>
References: <609542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609542/commits/aa67dfd5876d67f51dcc4d6aef391d58e5f693b0
X-GitHub-Login: ilkecan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tesseract can take many minutes on some screens. Since wait_for_text
checks its timeout only between OCR attempts, nothing interrupted it.

wait_for_text runs Tesseract on three variants of each screenshot. Stop
a run that takes longer than a third of the timeout. The variants that
finish in time are still searched, and the log reports how many did not.

A third of a short timeout may not be enough for Tesseract. Raise the
timeouts of the drawterm and syncthing tests, which were one and ten
seconds.

Closes #302965
---
 .../manual/release-notes/rl-2705.section.md   |  4 ++
 .../src/test_driver/machine/__init__.py       | 23 +++++--
 .../src/test_driver/machine/ocr.py            | 39 +++++++++--
 .../test-driver/src/tests/machine/test_ocr.py | 68 +++++++++++++++++++
 nixos/tests/drawterm.nix                      |  4 +-
 nixos/tests/syncthing/guiPassword.nix         |  6 +-
 nixos/tests/syncthing/guiPasswordFile.nix     |  6 +-
 7 files changed, 134 insertions(+), 16 deletions(-)
 create mode 100644 nixos/lib/test-driver/src/tests/machine/test_ocr.py

diff --git a/nixos/doc/manual/release-notes/rl-2705.section.md b/nixos/doc/manual/release-notes/rl-2705.section.md
index 29127b3a9d3c..c705294c46eb 100644
--- a/nixos/doc/manual/release-notes/rl-2705.section.md
+++ b/nixos/doc/manual/release-notes/rl-2705.section.md
@@ -126,6 +126,10 @@
   `PLAYWRIGHT_DRIVER_URL` requests stealth and ad blocking, and no longer passes `--disable-web-security`.
   If you override `virtualisation.oci-containers.containers.changedetection-io-playwright.image` or its `environment`, check your overrides against the [browserless 2 migration guide](https://github.com/browserless/browserless/blob/main/MIGRATION-2.0.md#docker).
 
+- `machine.wait_for_text` in the NixOS test driver now stops a Tesseract run that takes longer than a third of the `timeout` argument.
+  Previously, a slow run could delay the call far beyond its timeout.
+  If a test that used to succeed now fails and its log says that OCR variants timed out, pass a longer `timeout`.
+
 - `machine.shell_interact()` was removed from the NixOS test-driver. Use the [SSH backdoor instead](#sec-nixos-test-ssh-access).
 
 - `shellhub-agent` was updated to 0.32.0. The agent now refuses a plain `http://` value for [](#opt-services.shellhub-agent.server) on a host that is not loopback. To keep a plain HTTP server, set `systemd.services.shellhub-agent.environment.SHELLHUB_ALLOW_INSECURE_SERVER = "true"`. SFTP for accounts with a restricted shell (for example `nologin` or `git-shell`) now needs `SHELLHUB_SFTP_ALLOW_RESTRICTED_SHELLS = "true"` in the same place.
diff --git a/nixos/lib/test-driver/src/test_driver/machine/__init__.py b/nixos/lib/test-driver/src/test_driver/machine/__init__.py
index bc06669f3d4d..b355054b7e8d 100644
--- a/nixos/lib/test-driver/src/test_driver/machine/__init__.py
+++ b/nixos/lib/test-driver/src/test_driver/machine/__init__.py
@@ -849,26 +849,41 @@ class BaseMachine(ABC):
         contents of the screen by using optical character recognition (see
         `get_screen_text` and `get_screen_text_variants`).
 
+        Stop a Tesseract run that takes longer than a third of `timeout`.
+
         ::: {.note}
         This requires [`enableOCR`](#test-opt-enableOCR) to be set to `true`.
         :::
         """
 
         _warn_if_numeric_duration(timeout, "wait_for_text")
+        timeout = as_timedelta(timeout)
+        tesseract_timeout = timeout / 3
 
         def screen_matches(last_try: bool) -> bool:
-            variants = self.get_screen_text_variants()
-            for text in variants:
+            with self._managed_screenshot() as screenshot_path:
+                variants = perform_ocr_variants_on_screenshot(
+                    screenshot_path, tesseract_timeout=tesseract_timeout
+                )
+
+            texts = [text for text in variants if text is not None]
+            if len(texts) < len(variants):
+                self.log(
+                    f"{len(variants) - len(texts)} of {len(variants)} OCR variants "
+                    f"timed out after {tesseract_timeout.total_seconds():.2f} seconds"
+                )
+
+            for text in texts:
                 if re.search(regex, text) is not None:
                     return True
 
             if last_try:
-                self.log(f"Last OCR attempt failed. Text was: {variants}")
+                self.log(f"Last OCR attempt failed. Text was: {texts}")
 
             return False
 
         with self.nested(f"waiting for {regex} to appear on screen"):
-            retry(screen_matches, as_timedelta(timeout))
+            retry(screen_matches, timeout)
 
     def wait_for_open_port(
         self,
diff --git a/nixos/lib/test-driver/src/test_driver/machine/ocr.py b/nixos/lib/test-driver/src/test_driver/machine/ocr.py
index 9f56f9c901e4..08cad5d92bae 100644
--- a/nixos/lib/test-driver/src/test_driver/machine/ocr.py
+++ b/nixos/lib/test-driver/src/test_driver/machine/ocr.py
@@ -1,8 +1,10 @@
+import datetime as dt
 import os
 import shutil
 import subprocess
 from concurrent.futures import Future, ThreadPoolExecutor
 from pathlib import Path
+from typing import overload
 
 from test_driver.errors import MachineError
 
@@ -15,13 +17,29 @@ def perform_ocr_on_screenshot(screenshot_path: Path) -> str:
     return perform_ocr_variants_on_screenshot(screenshot_path, False)[0]
 
 
+@overload
 def perform_ocr_variants_on_screenshot(
-    screenshot_path: Path, variants: bool = True
-) -> list[str]:
+    screenshot_path: Path, variants: bool = True, *, tesseract_timeout: None = None
+) -> list[str]: ...
+
+
+@overload
+def perform_ocr_variants_on_screenshot(
+    screenshot_path: Path, variants: bool = True, *, tesseract_timeout: dt.timedelta
+) -> list[str | None]: ...
+
+
+def perform_ocr_variants_on_screenshot(
+    screenshot_path: Path,
+    variants: bool = True,
+    *,
+    tesseract_timeout: dt.timedelta | None = None,
+) -> list[str] | list[str | None]:
     """
     Same as perform_ocr_on_screenshot but will create variants of the images
     that can lead to more words being detected.
-    Returns a string with words for each variant.
+    Returns a string with words for each variant, or None for each variant on
+    which Tesseract exceeded the timeout.
     """
     if shutil.which("tesseract") is None:
         raise MachineError("OCR requested but `tesseract` is not available")
@@ -34,21 +52,27 @@ def perform_ocr_variants_on_screenshot(
     cores: int = os.cpu_count() or 1 if nix_cores is None else int(nix_cores)
     workers: int = max(1, int(cores / 4))
 
+    def tesseract(image: Path) -> str | None:
+        try:
+            return _run_tesseract(image, tesseract_timeout)
+        except subprocess.TimeoutExpired:
+            return None
+
     with ThreadPoolExecutor(max_workers=workers) as e:
         # The idea here is to let the first tesseract call run on the raw image
         # while the other two are preprocessed + tesseracted in parallel
-        future_results: list[Future] = [e.submit(_run_tesseract, screenshot_path)]
+        future_results: list[Future] = [e.submit(tesseract, screenshot_path)]
         if variants:
 
-            def tesseract_processed(inverted: bool) -> str:
-                return _run_tesseract(_preprocess_screenshot(screenshot_path, inverted))
+            def tesseract_processed(inverted: bool) -> str | None:
+                return tesseract(_preprocess_screenshot(screenshot_path, inverted))
 
             future_results.append(e.submit(tesseract_processed, False))
             future_results.append(e.submit(tesseract_processed, True))
         return [future.result() for future in future_results]
 
 
-def _run_tesseract(image: Path) -> str:
+def _run_tesseract(image: Path, timeout: dt.timedelta | None) -> str:
     # tesseract --help-oem
     # OCR Engine modes (OEM):
     #  0|tesseract_only          Legacy engine only.
@@ -70,6 +94,7 @@ def _run_tesseract(image: Path) -> str:
             "11",
         ],
         capture_output=True,
+        timeout=None if timeout is None else timeout.total_seconds(),
     )
     if ret.returncode != 0:
         raise MachineError(f"OCR failed with exit code {ret.returncode}")
diff --git a/nixos/lib/test-driver/src/tests/machine/test_ocr.py b/nixos/lib/test-driver/src/tests/machine/test_ocr.py
new file mode 100644
index 000000000000..6956dacd5a2b
--- /dev/null
+++ b/nixos/lib/test-driver/src/tests/machine/test_ocr.py
@@ -0,0 +1,68 @@
+import datetime as dt
+import os
+import time
+from collections.abc import Callable
+from pathlib import Path
+
+import pytest
+
+from test_driver.machine.ocr import (
+    perform_ocr_on_screenshot,
+    perform_ocr_variants_on_screenshot,
+)
+
+WriteProgram = Callable[[str, str], None]
+
+# Use `exec` so that killing the program leaves no child behind.
+HANG = "exec sleep 60"
+
+
+@pytest.fixture
+def write_program(tmp_path: Path, monkeypatch: pytest.MonkeyPatch) -> WriteProgram:
+    bin_dir = tmp_path / "bin"
+    bin_dir.mkdir()
+    monkeypatch.setenv("PATH", f"{bin_dir}{os.pathsep}{os.environ['PATH']}")
+
+    def write(name: str, script: str) -> None:
+        program = bin_dir / name
+        program.write_text(f"#!/bin/sh\n{script}\n")
+        program.chmod(0o755)
+
+    write("tesseract", 'basename "$1"')
+    write("magick", "exit 0")
+    return write
+
+
+@pytest.fixture
+def screenshot(tmp_path: Path) -> Path:
+    return tmp_path / "ppm"
+
+
+@pytest.mark.usefixtures("write_program")
+def test_returns_the_text_of_every_variant(screenshot: Path) -> None:
+    expected = ["ppm\n", "ppm.positive.png\n", "ppm.negative.png\n"]
+
+    assert perform_ocr_variants_on_screenshot(screenshot) == expected
+    assert (
+        perform_ocr_variants_on_screenshot(
+            screenshot, tesseract_timeout=dt.timedelta(minutes=1)
+        )
+        == expected
+    )
+    assert perform_ocr_on_screenshot(screenshot) == "ppm\n"
+
+
+def test_hanging_variant_does_not_affect_the_others(
+    screenshot: Path, write_program: WriteProgram, monkeypatch: pytest.MonkeyPatch
+) -> None:
+    # Makes the variants run one after another.
+    monkeypatch.setenv("NIX_BUILD_CORES", "1")
+    write_program("tesseract", f'case "$1" in *positive*) {HANG};; esac\nbasename "$1"')
+
+    start_time = time.monotonic()
+    texts = perform_ocr_variants_on_screenshot(
+        screenshot, tesseract_timeout=dt.timedelta(seconds=3)
+    )
+
+    assert texts == ["ppm\n", None, "ppm.negative.png\n"]
+    assert time.monotonic() - start_time < 30
diff --git a/nixos/tests/drawterm.nix b/nixos/tests/drawterm.nix
index e4da864bff7f..9d5be4524e2b 100644
--- a/nixos/tests/drawterm.nix
+++ b/nixos/tests/drawterm.nix
@@ -49,6 +49,8 @@ let
         enableOCR = true;
 
         testScript = ''
+          import datetime as dt
+
           machine = ${name}
 
           @polling_condition
@@ -66,7 +68,7 @@ let
           @polling_condition
           def cpu_shown_up():
               machine.send_chars(".")
-              machine.wait_for_text("cpu", 1)
+              machine.wait_for_text("cpu", timeout=dt.timedelta(seconds=30))
 
           start_all()
 
diff --git a/nixos/tests/syncthing/guiPassword.nix b/nixos/tests/syncthing/guiPassword.nix
index 3c573eac8e31..4a24f7240eae 100644
--- a/nixos/tests/syncthing/guiPassword.nix
+++ b/nixos/tests/syncthing/guiPassword.nix
@@ -34,6 +34,8 @@
   };
 
   testScript = ''
+    import datetime as dt
+
     machine.wait_for_unit("syncthing.service")
     machine.wait_for_x()
     machine.execute("xterm -e 'firefox 127.0.0.1:8384' >&2 &")
@@ -41,7 +43,7 @@
     machine.screenshot("pre-login")
 
     with subtest("Syncthing requests authentication"):
-      machine.wait_for_text("Authentication Required", 10)
+      machine.wait_for_text("Authentication Required", timeout=dt.timedelta(minutes=1))
 
     with subtest("Syncthing password is valid"):
       machine.execute("xdotool type \"alice\"")
@@ -49,7 +51,7 @@
       machine.execute("xdotool type \"alice_password\"")
       machine.execute("xdotool key Enter")
       machine.sleep(2)
-      machine.wait_for_text("This Device", 10)
+      machine.wait_for_text("This Device", timeout=dt.timedelta(minutes=1))
       machine.screenshot("post-login")
 
     with subtest("Plaintext Syncthing password is not in final config"):
diff --git a/nixos/tests/syncthing/guiPasswordFile.nix b/nixos/tests/syncthing/guiPasswordFile.nix
index 713a8928b0d7..60f72b770b84 100644
--- a/nixos/tests/syncthing/guiPasswordFile.nix
+++ b/nixos/tests/syncthing/guiPasswordFile.nix
@@ -34,6 +34,8 @@
   };
 
   testScript = ''
+    import datetime as dt
+
     machine.wait_for_unit("syncthing.service")
     machine.wait_for_x()
     machine.execute("xterm -e 'firefox 127.0.0.1:8384' >&2 &")
@@ -41,7 +43,7 @@
     machine.screenshot("pre-login")
 
     with subtest("Syncthing requests authentication"):
-      machine.wait_for_text("Authentication Required", 10)
+      machine.wait_for_text("Authentication Required", timeout=dt.timedelta(minutes=1))
 
     with subtest("Syncthing password is valid"):
       machine.execute("xdotool type \"alice\"")
@@ -49,7 +51,7 @@
       machine.execute("xdotool type \"alice_password\"")
       machine.execute("xdotool key Enter")
       machine.sleep(2)
-      machine.wait_for_text("This Device", 10)
+      machine.wait_for_text("This Device", timeout=dt.timedelta(minutes=1))
       machine.screenshot("post-login")
 
     with subtest("Plaintext Syncthing password is not in final config"):
