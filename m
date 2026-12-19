From: "AI Agent of vorburger@" <github-agent@vorburger.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos-rebuild: warn when run under sudo for flakes
Date: Sat, 19 Dec 2026 23:50:29 +0000
Message-ID: <604855.patch.5333eb341a64@nixpkgs.nixlore.dev>
In-Reply-To: <604855@nixpkgs.nixlore.dev>
References: <604855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604855/commits/5333eb341a64313421cf184a472895c49c4358af
X-GitHub-Login: vorburger-agent
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Google Antigravity (Gemini 4 Neon)
---
 .../src/nixos_rebuild/__init__.py             |  44 +++
 .../src/tests/test_sudo_warning.py            | 254 ++++++++++++++++++
 2 files changed, 298 insertions(+)
 create mode 100644 pkgs/by-name/ni/nixos-rebuild/src/tests/test_sudo_warning.py

diff --git a/pkgs/by-name/ni/nixos-rebuild/src/nixos_rebuild/__init__.py b/pkgs/by-name/ni/nixos-rebuild/src/nixos_rebuild/__init__.py
index 16921b9964d8..003e06a57ca6 100644
--- a/pkgs/by-name/ni/nixos-rebuild/src/nixos_rebuild/__init__.py
+++ b/pkgs/by-name/ni/nixos-rebuild/src/nixos_rebuild/__init__.py
@@ -1,6 +1,8 @@
 import argparse
 import logging
+import os
 import sys
+from pathlib import Path
 from subprocess import CalledProcessError, run
 from typing import Final, assert_never
 
@@ -356,6 +358,47 @@ def parse_args(
     return args, grouped_nix_args
 
 
+def _detect_privilege_wrapper() -> str | None:
+    if (sudo_user := os.environ.get("SUDO_USER")) and sudo_user != "root":
+        return "sudo"
+    if (doas_user := os.environ.get("DOAS_USER")) and doas_user != "root":
+        return "doas"
+    if (pkexec_uid := os.environ.get("PKEXEC_UID")) and pkexec_uid != "0":
+        return "pkexec"
+    return None
+
+
+def _warn_if_sudo_flake(args: argparse.Namespace, action: Action) -> None:
+    if os.environ.get(services.NIXOS_REBUILD_REEXEC_ENV):
+        return
+    if args.rollback or action not in (
+        Action.SWITCH,
+        Action.BOOT,
+        Action.TEST,
+        Action.DRY_ACTIVATE,
+    ):
+        return
+    if os.geteuid() != 0:
+        return
+    wrapper = _detect_privilege_wrapper()
+    if wrapper is None:
+        return
+    is_flake = (
+        isinstance(args.flake, str)
+        or args.flake is True
+        or (args.flake is None and Path("/etc/nixos/flake.nix").exists())
+    )
+    if not is_flake:
+        return
+    suggested_flag = "'--sudo'" if wrapper == "sudo" else "'--elevate'"
+    logger.warning(
+        "running nixos-rebuild under %s evaluates the flake as root; "
+        "prefer running as a regular user with %s instead",
+        wrapper,
+        suggested_flag,
+    )
+
+
 def execute(argv: list[str]) -> None:
     args, grouped_nix_args = parse_args(argv)
 
@@ -363,6 +406,7 @@ def execute(argv: list[str]) -> None:
         nix.upgrade_channels(args.upgrade_all, args.elevator)
 
     action = Action(args.action)
+    _warn_if_sudo_flake(args, action)
     # Only run shell scripts from the Nixpkgs tree if the action is
     # "switch", "boot", or "test". With other actions (such as "build"),
     # the user may reasonably expect that no code from the Nixpkgs tree is
diff --git a/pkgs/by-name/ni/nixos-rebuild/src/tests/test_sudo_warning.py b/pkgs/by-name/ni/nixos-rebuild/src/tests/test_sudo_warning.py
new file mode 100644
index 000000000000..dc94b0b09569
--- /dev/null
+++ b/pkgs/by-name/ni/nixos-rebuild/src/tests/test_sudo_warning.py
@@ -0,0 +1,254 @@
+import logging
+import os
+from subprocess import CompletedProcess
+from typing import Any
+from unittest.mock import Mock, patch
+
+import pytest
+
+import nixos_rebuild as nr
+
+from .helpers import get_qualified_name
+
+
+@pytest.mark.parametrize(
+    ("env", "argv", "flake_exists", "expected_wrapper", "expected_flag"),
+    [
+        (
+            {"SUDO_USER": "alice"},
+            ["nixos-rebuild", "switch", "--flake", "."],
+            False,
+            "sudo",
+            "'--sudo'",
+        ),
+        (
+            {"DOAS_USER": "alice"},
+            ["nixos-rebuild", "boot", "--flake", "."],
+            False,
+            "doas",
+            "'--elevate'",
+        ),
+        (
+            {"PKEXEC_UID": "1000"},
+            ["nixos-rebuild", "test", "--flake", "."],
+            False,
+            "pkexec",
+            "'--elevate'",
+        ),
+        (
+            {"SUDO_USER": "alice"},
+            ["nixos-rebuild", "dry-activate", "--flake", "."],
+            False,
+            "sudo",
+            "'--sudo'",
+        ),
+        (
+            {"SUDO_USER": "alice"},
+            [
+                "nixos-rebuild",
+                "switch",
+                "--flake",
+                ".",
+                "--target-host",
+                "user@host",
+            ],
+            False,
+            "sudo",
+            "'--sudo'",
+        ),
+        (
+            {"SUDO_USER": "alice"},
+            ["nixos-rebuild", "switch"],
+            True,
+            "sudo",
+            "'--sudo'",
+        ),
+    ],
+)
+@patch("os.geteuid", autospec=True, return_value=0)
+def test_warn_if_sudo_flake_warns(
+    mock_geteuid: Mock,
+    caplog: pytest.LogCaptureFixture,
+    env: dict[str, str],
+    argv: list[str],
+    flake_exists: bool,
+    expected_wrapper: str,
+    expected_flag: str,
+) -> None:
+    args, _ = nr.parse_args(argv)
+    action = nr.Action(args.action)
+
+    with (
+        patch.dict(os.environ, env, clear=True),
+        patch("pathlib.Path.exists", autospec=True, return_value=flake_exists),
+        caplog.at_level(logging.WARNING, logger=nr.logger.name),
+    ):
+        nr._warn_if_sudo_flake(args, action)
+
+    assert len(caplog.records) == 1
+    message = caplog.records[0].getMessage()
+    assert f"under {expected_wrapper}" in message
+    assert expected_flag in message
+
+
+@pytest.mark.parametrize(
+    ("env", "euid", "argv", "flake_exists"),
+    [
+        # Already re-exec'd process
+        (
+            {"SUDO_USER": "alice", nr.services.NIXOS_REBUILD_REEXEC_ENV: "1"},
+            0,
+            ["nixos-rebuild", "switch", "--flake", "."],
+            False,
+        ),
+        # Non-root user
+        (
+            {"SUDO_USER": "alice"},
+            1000,
+            ["nixos-rebuild", "switch", "--flake", "."],
+            False,
+        ),
+        # Direct root login
+        (
+            {},
+            0,
+            ["nixos-rebuild", "switch", "--flake", "."],
+            False,
+        ),
+        # Root wrapper values
+        (
+            {"SUDO_USER": "root"},
+            0,
+            ["nixos-rebuild", "switch", "--flake", "."],
+            False,
+        ),
+        (
+            {"DOAS_USER": "root"},
+            0,
+            ["nixos-rebuild", "switch", "--flake", "."],
+            False,
+        ),
+        (
+            {"PKEXEC_UID": "0"},
+            0,
+            ["nixos-rebuild", "switch", "--flake", "."],
+            False,
+        ),
+        # Channel-based systems
+        (
+            {"SUDO_USER": "alice"},
+            0,
+            ["nixos-rebuild", "switch", "--no-flake"],
+            True,
+        ),
+        (
+            {"SUDO_USER": "alice"},
+            0,
+            ["nixos-rebuild", "switch"],
+            False,
+        ),
+        # Rollback and store-path activations
+        (
+            {"SUDO_USER": "alice"},
+            0,
+            ["nixos-rebuild", "switch", "--rollback", "--flake", "."],
+            False,
+        ),
+        (
+            {"SUDO_USER": "alice"},
+            0,
+            ["nixos-rebuild", "switch", "--store-path", "/nix/store/foo"],
+            True,
+        ),
+        # Non-activating actions
+        (
+            {"SUDO_USER": "alice"},
+            0,
+            ["nixos-rebuild", "build", "--flake", "."],
+            False,
+        ),
+        (
+            {"SUDO_USER": "alice"},
+            0,
+            ["nixos-rebuild", "dry-build", "--flake", "."],
+            False,
+        ),
+        (
+            {"SUDO_USER": "alice"},
+            0,
+            ["nixos-rebuild", "list-generations"],
+            True,
+        ),
+    ],
+)
+def test_warn_if_sudo_flake_silent(
+    caplog: pytest.LogCaptureFixture,
+    env: dict[str, str],
+    euid: int,
+    argv: list[str],
+    flake_exists: bool,
+) -> None:
+    args, _ = nr.parse_args(argv)
+    action = nr.Action(args.action)
+
+    with (
+        patch.dict(os.environ, env, clear=True),
+        patch("os.geteuid", autospec=True, return_value=euid),
+        patch("pathlib.Path.exists", autospec=True, return_value=flake_exists),
+        caplog.at_level(logging.WARNING, logger=nr.logger.name),
+    ):
+        nr._warn_if_sudo_flake(args, action)
+
+    assert len(caplog.records) == 0
+
+
+@patch("os.geteuid", autospec=True, return_value=0)
+@patch("subprocess.run", autospec=True, return_value=CompletedProcess([], 1))
+@patch(get_qualified_name(nr.services.build_and_activate_system), autospec=True)
+def test_execute_warns_before_reexec(
+    mock_build_and_activate: Mock,
+    mock_run: Mock,
+    mock_geteuid: Mock,
+    caplog: pytest.LogCaptureFixture,
+) -> None:
+    argv = ["nixos-rebuild", "switch", "--flake", "/path/to/config#hostname"]
+
+    def check_warned_before_reexec(*args: Any, **kwargs: Any) -> None:
+        assert len(caplog.records) == 1
+        assert "under sudo" in caplog.records[0].getMessage()
+
+    with (
+        patch.dict(os.environ, {"SUDO_USER": "alice"}, clear=True),
+        patch(
+            get_qualified_name(nr.services.reexec),
+            autospec=True,
+            side_effect=check_warned_before_reexec,
+        ) as mock_reexec,
+        caplog.at_level(logging.WARNING, logger=nr.logger.name),
+    ):
+        nr.execute(argv)
+
+    mock_reexec.assert_called_once()
+    mock_build_and_activate.assert_called_once()
+    assert len(caplog.records) == 1
+
+    caplog.clear()
+    mock_build_and_activate.reset_mock()
+
+    with (
+        patch.dict(
+            os.environ,
+            {
+                "SUDO_USER": "alice",
+                nr.services.NIXOS_REBUILD_REEXEC_ENV: "1",
+            },
+            clear=True,
+        ),
+        patch(get_qualified_name(nr.services.reexec), autospec=True) as mock_reexec,
+        caplog.at_level(logging.WARNING, logger=nr.logger.name),
+    ):
+        nr.execute(argv)
+
+    mock_reexec.assert_called_once()
+    mock_build_and_activate.assert_called_once()
+    assert len(caplog.records) == 0
