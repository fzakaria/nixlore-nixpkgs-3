From: "sephi" <sephi@nibelheim.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos-rebuild: check specialisation existence on the target host
Date: Wed, 30 Dec 2026 19:54:10 +0000
Message-ID: <609554.patch.19f81bc3ce38@nixpkgs.nixlore.dev>
In-Reply-To: <609554@nixpkgs.nixlore.dev>
References: <609554@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609554/commits/19f81bc3ce389b9eec4c6be2a9dc7e2eb5b800da
X-GitHub-Login: sephii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes #603183.
---
 .../ni/nixos-rebuild/src/nixos_rebuild/nix.py |  4 +-
 .../ni/nixos-rebuild/src/tests/test_nix.py    | 69 ++++++++++++++-----
 2 files changed, 54 insertions(+), 19 deletions(-)

diff --git a/pkgs/by-name/ni/nixos-rebuild/src/nixos_rebuild/nix.py b/pkgs/by-name/ni/nixos-rebuild/src/nixos_rebuild/nix.py
index 126bd38dc66b..a29a95c67131 100644
--- a/pkgs/by-name/ni/nixos-rebuild/src/nixos_rebuild/nix.py
+++ b/pkgs/by-name/ni/nixos-rebuild/src/nixos_rebuild/nix.py
@@ -699,7 +699,9 @@ def switch_to_configuration(
             )
         path_to_config = path_to_config / f"specialisation/{specialisation}"
 
-        if not path_to_config.exists():
+        r = run_wrapper(["test", "-d", path_to_config], remote=target_host, check=False)
+
+        if r.returncode:
             raise NixOSRebuildError(f"specialisation not found: {specialisation}")
 
     r = run_wrapper(
diff --git a/pkgs/by-name/ni/nixos-rebuild/src/tests/test_nix.py b/pkgs/by-name/ni/nixos-rebuild/src/tests/test_nix.py
index 5f79e194050d..1a6311863ada 100644
--- a/pkgs/by-name/ni/nixos-rebuild/src/tests/test_nix.py
+++ b/pkgs/by-name/ni/nixos-rebuild/src/tests/test_nix.py
@@ -57,8 +57,8 @@ def test_build(mock_run: Mock) -> None:
     autospec=True,
     return_value=CompletedProcess([], 0, stdout=" \n/path/to/file\n "),
 )
-def test_build_flake(mock_run: Mock, monkeypatch: MonkeyPatch, tmpdir: Path) -> None:
-    monkeypatch.chdir(tmpdir)
+def test_build_flake(mock_run: Mock, monkeypatch: MonkeyPatch, tmp_path: Path) -> None:
+    monkeypatch.chdir(tmp_path)
     flake = m.Flake.parse("/flake.nix#hostname")
 
     assert n.build_flake(
@@ -175,9 +175,9 @@ def test_build_remote(
 def test_build_remote_flake(
     mock_run: Mock,
     monkeypatch: MonkeyPatch,
-    tmpdir: Path,
+    tmp_path: Path,
 ) -> None:
-    monkeypatch.chdir(tmpdir)
+    monkeypatch.chdir(tmp_path)
     flake = m.Flake.parse("/flake.nix#hostname")
     build_host = m.Remote("user@host", [], "ssh")
     monkeypatch.setenv("NIX_SSHOPTS", "--ssh opts")
@@ -343,12 +343,12 @@ def test_copy_closure(monkeypatch: MonkeyPatch) -> None:
 
 
 @patch(get_qualified_name(n.run_wrapper, n), autospec=True)
-def test_edit(mock_run: Mock, monkeypatch: MonkeyPatch, tmpdir: Path) -> None:
+def test_edit(mock_run: Mock, monkeypatch: MonkeyPatch, tmp_path: Path) -> None:
     with monkeypatch.context() as mp:
-        default_nix = tmpdir / "default.nix"
+        default_nix = tmp_path / "default.nix"
         default_nix.write_text("{}", encoding="utf-8")
 
-        mp.setenv("NIXOS_CONFIG", str(tmpdir))
+        mp.setenv("NIXOS_CONFIG", str(tmp_path))
         mp.setenv("EDITOR", "editor")
 
         n.edit()
@@ -849,12 +849,15 @@ def test_set_profile(mock_run: Mock) -> None:
 
 @patch(get_qualified_name(n.run_wrapper, n), autospec=True)
 def test_switch_to_configuration_without_systemd_run(
-    mock_run: Any, monkeypatch: MonkeyPatch
+    mock_run: Any, monkeypatch: MonkeyPatch, tmp_path: Path
 ) -> None:
     profile_path = Path("/path/to/profile")
-    config_path = Path("/path/to/config")
+    config_path = tmp_path / "config"
+    specialisation_path = config_path / "specialisation/special"
     mock_run.return_value = CompletedProcess([], 1)
 
+    specialisation_path.mkdir(parents=True)
+
     with monkeypatch.context() as mp:
         mp.setenv("LOCALE_ARCHIVE", "")
 
@@ -895,10 +898,17 @@ def test_switch_to_configuration_without_systemd_run(
     with monkeypatch.context() as mp:
         mp.setenv("LOCALE_ARCHIVE", "/path/to/locale")
         mp.setenv("PATH", "/path/to/bin")
-        mp.setattr(Path, Path.exists.__name__, lambda self: True)
+        mock_run.side_effect = [
+            # run_wrapper(["test", "-d", path_to_config])
+            CompletedProcess([], 0),
+            # run_wrapper(["test", "-d", "/run/systemd/system"])
+            CompletedProcess([], 1),
+            # run_wrapper([*cmd, path_to_config / "bin/switch-to-configuration", str(action)])
+            CompletedProcess([], 1),
+        ]
 
         n.switch_to_configuration(
-            Path("/path/to/config"),
+            config_path,
             m.Action.TEST,
             elevate=SUDO,
             target_host=target_host,
@@ -921,6 +931,28 @@ def test_switch_to_configuration_without_systemd_run(
     )
 
 
+@patch(get_qualified_name(n.run_wrapper, n), autospec=True)
+def test_inexistent_specialisation_raises_error(
+    mock_run: Any, monkeypatch: MonkeyPatch, tmp_path: Path
+) -> None:
+    config_path = tmp_path / "config"
+    # This will cause the call to `run_wrapper(["test", "-d", path_to_config])`,
+    # which tests if the specialisation exists, to fail
+    mock_run.return_value = CompletedProcess([], 1)
+
+    with pytest.raises(m.NixOSRebuildError) as exc:
+        n.switch_to_configuration(
+            config_path,
+            m.Action.SWITCH,
+            elevate=e.NO_ELEVATOR,
+            target_host=None,
+            specialisation="special",
+            install_bootloader=False,
+        )
+
+        assert str(exc.value) == "specialisation not found: special"
+
+
 @patch(get_qualified_name(n.run_wrapper, n), autospec=True)
 def test_switch_to_configuration_without_systemd_run_env_var(
     mock_run: Any, monkeypatch: MonkeyPatch
@@ -963,11 +995,15 @@ def test_switch_to_configuration_with_systemd_run(
     mock_run: Mock,
     mock_supports_output_cat: Mock,
     monkeypatch: MonkeyPatch,
+    tmp_path: Path,
 ) -> None:
     profile_path = Path("/path/to/profile")
-    config_path = Path("/path/to/config")
+    config_path = tmp_path / "config"
+    specialisation_path = config_path / "specialisation/special"
     mock_run.return_value = CompletedProcess([], 0)
 
+    specialisation_path.mkdir(parents=True)
+
     with monkeypatch.context() as mp:
         mp.setenv("LOCALE_ARCHIVE", "")
 
@@ -1003,10 +1039,9 @@ def test_switch_to_configuration_with_systemd_run(
     with monkeypatch.context() as mp:
         mp.setenv("LOCALE_ARCHIVE", "/path/to/locale")
         mp.setenv("PATH", "/path/to/bin")
-        mp.setattr(Path, Path.exists.__name__, lambda self: True)
 
         n.switch_to_configuration(
-            Path("/path/to/config"),
+            config_path,
             m.Action.TEST,
             elevate=SUDO,
             target_host=target_host,
@@ -1017,7 +1052,7 @@ def test_switch_to_configuration_with_systemd_run(
         [
             *n.SWITCH_TO_CONFIGURATION_CMD_PREFIX,
             "--pipe",
-            config_path / "specialisation/special/bin/switch-to-configuration",
+            specialisation_path / "bin/switch-to-configuration",
             "test",
         ],
         env={
@@ -1060,9 +1095,7 @@ def test_systemd_run_supports_output_cat(
 
 @patch("os.geteuid", autospec=True, return_value=1000)
 @patch(get_qualified_name(n.run_wrapper, n), autospec=True)
-def test_upgrade_channels(mock_run: Mock, mock_geteuid: Mock, tmpdir: Path) -> None:
-    tmp_path = Path(tmpdir)
-
+def test_upgrade_channels(mock_run: Mock, mock_geteuid: Mock, tmp_path: Path) -> None:
     with pytest.raises(m.NixOSRebuildError) as exc:
         n.upgrade_channels(
             all_channels=False, elevate=e.NO_ELEVATOR, channels_dir=tmp_path
