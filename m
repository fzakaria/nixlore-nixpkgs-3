From: =?utf-8?q?Na=C3=AFm_Camille_Favier?= <n@monade.li>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos-rebuild: don't resolve nixos-system when using flakes
Date: Wed, 30 Dec 2026 20:16:12 +0000
Message-ID: <609560.patch.1ed7460bbc3b@nixpkgs.nixlore.dev>
In-Reply-To: <609560@nixpkgs.nixlore.dev>
References: <609560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609560/commits/1ed7460bbc3b4bb72707d5437c1bfe6fe154ed94
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Avoid doing unnecessary work (and polluting debug output) when using
flakes by not initialising a `BuildAttr` object.
---
 .../src/nixos_rebuild/__init__.py             |  2 +-
 .../ni/nixos-rebuild/src/tests/test_main.py   | 56 -------------------
 2 files changed, 1 insertion(+), 57 deletions(-)

diff --git a/pkgs/by-name/ni/nixos-rebuild/src/nixos_rebuild/__init__.py b/pkgs/by-name/ni/nixos-rebuild/src/nixos_rebuild/__init__.py
index 16921b9964d8..91e71e39ab5f 100644
--- a/pkgs/by-name/ni/nixos-rebuild/src/nixos_rebuild/__init__.py
+++ b/pkgs/by-name/ni/nixos-rebuild/src/nixos_rebuild/__init__.py
@@ -384,8 +384,8 @@ def execute(argv: list[str]) -> None:
         ask=args.ask_elevate_password,
         host_label=target_host.host if target_host else "localhost",
     )
-    build_attr = BuildAttr.from_arg(args.attr, args.file)
     flake = Flake.from_arg(args.flake, target_host)
+    build_attr = BuildAttr.from_arg(args.attr, args.file) if not flake else None
 
     if flake and (args.upgrade or args.upgrade_all):
         logger.warning("'--upgrade(-all)' flag has no effect for flake-based systems")
diff --git a/pkgs/by-name/ni/nixos-rebuild/src/tests/test_main.py b/pkgs/by-name/ni/nixos-rebuild/src/tests/test_main.py
index ff6f9862a200..c41c020c7052 100644
--- a/pkgs/by-name/ni/nixos-rebuild/src/tests/test_main.py
+++ b/pkgs/by-name/ni/nixos-rebuild/src/tests/test_main.py
@@ -322,12 +322,6 @@ def test_execute_nix_build(mock_run: Mock, tmp_path: Path) -> None:
     )
 
     assert mock_run.mock_calls == [
-        call(
-            ["nix-instantiate", "--find-file", "nixos-system"],
-            check=False,
-            capture_output=True,
-            **DEFAULT_RUN_KWARGS,
-        ),
         call(
             [
                 "nix",
@@ -646,12 +640,6 @@ def test_execute_nix_build_image_flake(mock_run: Mock, tmp_path: Path) -> None:
     )
 
     assert mock_run.mock_calls == [
-        call(
-            ["nix-instantiate", "--find-file", "nixos-system"],
-            check=False,
-            capture_output=True,
-            **DEFAULT_RUN_KWARGS,
-        ),
         call(
             [
                 "nix",
@@ -734,12 +722,6 @@ def test_execute_nix_build_image_flake_and_specialisation(
     )
 
     assert mock_run.mock_calls == [
-        call(
-            ["nix-instantiate", "--find-file", "nixos-system"],
-            check=False,
-            capture_output=True,
-            **DEFAULT_RUN_KWARGS,
-        ),
         call(
             [
                 "nix",
@@ -824,12 +806,6 @@ def test_execute_nix_switch_flake(mock_run: Mock, tmp_path: Path) -> None:
     )
 
     assert mock_run.mock_calls == [
-        call(
-            ["nix-instantiate", "--find-file", "nixos-system"],
-            check=False,
-            capture_output=True,
-            **DEFAULT_RUN_KWARGS,
-        ),
         call(
             [
                 "nix",
@@ -1202,12 +1178,6 @@ def test_execute_nix_switch_flake_target_host(
     )
 
     assert mock_run.mock_calls == [
-        call(
-            ["nix-instantiate", "--find-file", "nixos-system"],
-            check=False,
-            capture_output=True,
-            **DEFAULT_RUN_KWARGS,
-        ),
         call(
             [
                 "nix",
@@ -1346,12 +1316,6 @@ def test_execute_nix_switch_flake_build_host(
     )
 
     assert mock_run.mock_calls == [
-        call(
-            ["nix-instantiate", "--find-file", "nixos-system"],
-            check=False,
-            capture_output=True,
-            **DEFAULT_RUN_KWARGS,
-        ),
         call(
             [
                 "nix",
@@ -1538,8 +1502,6 @@ def test_execute_build_dry_run_build_and_target_remote(
     config_path = tmp_path / "test"
     config_path.touch()
     mock_run.side_effect = [
-        # nix-instantiate --find-file nixos-system
-        CompletedProcess([], 1),
         CompletedProcess([], 0, str(config_path)),
         CompletedProcess([], 0),
         CompletedProcess([], 0, str(config_path)),
@@ -1559,12 +1521,6 @@ def test_execute_build_dry_run_build_and_target_remote(
     )
 
     assert mock_run.mock_calls == [
-        call(
-            ["nix-instantiate", "--find-file", "nixos-system"],
-            capture_output=True,
-            check=False,
-            **DEFAULT_RUN_KWARGS,
-        ),
         call(
             [
                 "nix",
@@ -1628,12 +1584,6 @@ def test_execute_test_flake(mock_run: Mock, tmp_path: Path) -> None:
     )
 
     assert mock_run.mock_calls == [
-        call(
-            ["nix-instantiate", "--find-file", "nixos-system"],
-            capture_output=True,
-            check=False,
-            **DEFAULT_RUN_KWARGS,
-        ),
         call(
             [
                 "nix",
@@ -1695,12 +1645,6 @@ def test_execute_test_rollback(
     )
 
     assert mock_run.mock_calls == [
-        call(
-            ["nix-instantiate", "--find-file", "nixos-system"],
-            check=False,
-            capture_output=True,
-            **DEFAULT_RUN_KWARGS,
-        ),
         call(
             [
                 "nix-env",
