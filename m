From: "Philip White" <philip@0xfff.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 082/100] backblaze-b2: 4.7.1 -> 5.0.4
Date: Sun, 11 Jan 2026 05:18:39 +0000
Message-ID: <478929.patch.3a4104abc63c@nixpkgs.nixlore.dev>
In-Reply-To: <478929@nixpkgs.nixlore.dev>
References: <478929@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478929/commits/3a4104abc63c30d42cce849d5b9f3d2b239ca079
X-GitHub-Login: DeimElias
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Auto-updating was not working for this because some unit tests were failing.

Also, change `pname` to `b2`, because staging-next has a more strict
pythonMetadataCheckPhase, which expects pname to match pyproject.toml.

Assisted-by: DeepSeek 4.1 Flash on Neuralwatt
---
 .../backblaze-b2/fix-pythonpath-tests.patch   | 29 +++++++++++++++++++
 pkgs/by-name/ba/backblaze-b2/package.nix      | 17 +++++++++--
 2 files changed, 43 insertions(+), 3 deletions(-)
 create mode 100644 pkgs/by-name/ba/backblaze-b2/fix-pythonpath-tests.patch

diff --git a/pkgs/by-name/ba/backblaze-b2/fix-pythonpath-tests.patch b/pkgs/by-name/ba/backblaze-b2/fix-pythonpath-tests.patch
new file mode 100644
index 000000000000..d9389918b912
--- /dev/null
+++ b/pkgs/by-name/ba/backblaze-b2/fix-pythonpath-tests.patch
@@ -0,0 +1,29 @@
+--- a/test/unit/test_known_defect.py	2026-12-19 23:35:30.480554447 -0800
++++ b/test/unit/test_known_defect.py	2026-12-19 23:35:30.507876721 -0800
+@@ -92,7 +92,11 @@
+     module = tmp_path / 'test_case.py'
+     module.write_text(source)
+     env = {key: value for key, value in os.environ.items() if not key.startswith('B2_')}
+-    env.update(PYTHONPATH=str(ROOT), PYTEST_DISABLE_PLUGIN_AUTOLOAD='1', PYTEST_ADDOPTS='')
++    env.update(
++        PYTHONPATH=os.pathsep.join(filter(None, (str(ROOT), env.get('PYTHONPATH')))),
++        PYTEST_DISABLE_PLUGIN_AUTOLOAD='1',
++        PYTEST_ADDOPTS='',
++    )
+     result = subprocess.run(
+         [
+             sys.executable,
+--- a/test/unit/_cli/test_autocomplete_cache_per_version.py	2026-12-19 23:35:30.482088905 -0800
++++ b/test/unit/_cli/test_autocomplete_cache_per_version.py	2026-12-19 23:35:30.507939595 -0800
+@@ -92,7 +92,10 @@
+     other_cache = tmp_path / 'other-cache'
+     isolated_cache = tmp_path / 'isolated-cache'
+     isolated_cache.mkdir()
+-    monkeypatch.setenv('PYTHONPATH', str(fake_site))
++    monkeypatch.setenv(
++        'PYTHONPATH',
++        os.pathsep.join(filter(None, (str(fake_site), os.environ.get('PYTHONPATH')))),
++    )
+     monkeypatch.setenv('TEST_OTHER_CACHE', str(other_cache))
+ 
+     assert complete('b2v5', isolated_cache).strip() == ''
diff --git a/pkgs/by-name/ba/backblaze-b2/package.nix b/pkgs/by-name/ba/backblaze-b2/package.nix
index 6275d26ac54b..537dc68dbb06 100644
--- a/pkgs/by-name/ba/backblaze-b2/package.nix
+++ b/pkgs/by-name/ba/backblaze-b2/package.nix
@@ -11,17 +11,19 @@
 }:
 
 python3Packages.buildPythonApplication (finalAttrs: {
-  pname = "backblaze-b2";
-  version = "4.7.1";
+  pname = "b2";
+  version = "5.0.4";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "Backblaze";
     repo = "B2_Command_Line_Tool";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-vAz+gCNiEyobrjl2tnQRALkw7nTZUDZIx3GG57iSUAs=";
+    hash = "sha256-FRC4qiDLs3eoIu6pAEGJU1AQJ8en0XJghWRKYO1f2VQ=";
   };
 
+  patches = [ ./fix-pythonpath-tests.patch ];
+
   nativeBuildInputs = with python3Packages; [
     installShellFiles
     argcomplete
@@ -55,6 +57,7 @@ python3Packages.buildPythonApplication (finalAttrs: {
     pexpect
     pytestCheckHook
     pytest-xdist
+    pyyaml
     tenacity
     writableTmpDirAsHomeHook
   ];
@@ -68,6 +71,8 @@ python3Packages.buildPythonApplication (finalAttrs: {
     "test/unit/test_console_tool.py"
     # this one causes successive tests to fail
     "test/unit/_cli/test_autocomplete_cache.py"
+    # Requires git history and release tooling
+    "test/release/test_changelog.py"
   ];
 
   disabledTests = [
@@ -75,6 +80,12 @@ python3Packages.buildPythonApplication (finalAttrs: {
     "test_autocomplete_installer"
     "test_help"
     "test_install_autocomplete"
+    # The sandbox filesystem does not support user extended attributes
+    "test_add_or_update_shell_section_preserves_extended_attributes"
+    # Require a git checkout
+    "test_contract_points_to_tracked_executable"
+    "test_contract_rows_point_to_one_tracked_executable"
+    "test_contract_is_simulator_only_and_points_to_the_executable"
   ];
 
   postInstall =
