From: "Thane Gill" <me@thanegill.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python3Packages.pyppeteer-ng: 2.0.0rc13 -> 2.0.1
Date: Wed, 23 Dec 2026 22:13:07 +0000
Message-ID: <606669.patch.711e8d853f5d@nixpkgs.nixlore.dev>
In-Reply-To: <606669@nixpkgs.nixlore.dev>
References: <606669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606669/commits/711e8d853f5d34d97ff529feb101d4699658c565
X-GitHub-Login: thanegill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261223221307.0O4s4JtqBC9J4Bj_3JQ4RzOS23N7fFFASX_YIl0FIH4@z>

Changelog: https://github.com/dgtlmoon/pyppeteer-ng/blob/2.0.1/CHANGELOG.md
Assisted-by: Claude Code (Claude Opus 5.6)
---
 .../python-modules/pyppeteer-ng/default.nix   | 40 +++++++++----------
 1 file changed, 19 insertions(+), 21 deletions(-)

diff --git a/pkgs/development/python-modules/pyppeteer-ng/default.nix b/pkgs/development/python-modules/pyppeteer-ng/default.nix
index 4f3250419b03..882552523efd 100644
--- a/pkgs/development/python-modules/pyppeteer-ng/default.nix
+++ b/pkgs/development/python-modules/pyppeteer-ng/default.nix
@@ -4,11 +4,10 @@
   aiohttp,
   appdirs,
   buildPythonPackage,
-  gitUpdater,
+  nix-update-script,
   certifi,
   diff-match-patch,
   fetchFromGitHub,
-  importlib-metadata,
   ordered-set,
   pillow,
   pixelmatch,
@@ -25,34 +24,34 @@
 
 buildPythonPackage rec {
   pname = "pyppeteer-ng";
-  version = "2.0.0rc13";
+  version = "2.0.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "dgtlmoon";
     repo = "pyppeteer-ng";
     tag = version;
-    hash = "sha256-zx3uzD0y5FIw2ZWU3fPzY3nmnuhLRo7Ml+rTY1HUA9Q=";
+    hash = "sha256-whCTTpQGT5GtXSS42HHmucNOq9rcZsKKxge3GD0OT/I=";
   };
 
   postPatch = ''
     substituteInPlace pyproject.toml \
-      --replace-fail 'aenum = "^2.2.3"' 'aenum = "*"' \
-      --replace-fail 'typing_inspect = { version ="^0.5.0"' 'typing_inspect = { version ="*"' \
-      --replace-fail 'urllib3 = "^1.25.8"' 'urllib3 = "*"' \
-      --replace-fail 'websockets = "^10.1"' 'websockets = "*"' \
       --replace-fail 'requires = ["poetry>=0.12"]' 'requires = ["poetry-core"]' \
       --replace-fail 'build-backend = "poetry.masonry.api"' 'build-backend = "poetry.core.masonry.api"'
 
+    # conftest.py picks a free localhost port on import, which fails in the Darwin
+    # sandbox. Nothing uses the port.
     substituteInPlace tests/conftest.py \
       --replace-fail '_port = get_free_port()' ""
-
-    substituteInPlace tests/utils/server.py \
-      --replace-fail '_Middleware' '_Middlewares'
   '';
 
   nativeBuildInputs = [ poetry-core ];
 
+  pythonRelaxDeps = [
+    "aenum"
+    "typing_inspect"
+  ];
+
   propagatedBuildInputs = [
     aenum
     appdirs
@@ -76,15 +75,19 @@ buildPythonPackage rec {
   ];
 
   disabledTestPaths = [
-    # Requires network access
+    # Requires a browser
     "tests/test_abnormal_crash.py"
     "tests/test_accessibility.py"
     "tests/test_browser.py"
     "tests/test_browser_context.py"
     "tests/test_browser_fetcher.py"
+    "tests/test_bugs_and_leaks.py"
     "tests/test_click.py"
     "tests/test_connection.py"
+    "tests/test_console_cost.py"
+    "tests/test_context_manager.py"
     "tests/test_coverage.py"
+    "tests/test_demanding_pages.py"
     "tests/test_dialog.py"
     "tests/test_element_handle.py"
     "tests/test_emulation.py"
@@ -93,31 +96,26 @@ buildPythonPackage rec {
     "tests/test_input.py"
     "tests/test_jshandle.py"
     "tests/test_keyboard.py"
+    "tests/test_keyboard_layout.py"
     "tests/test_launcher.py"
     "tests/test_mouse.py"
     "tests/test_navigation.py"
     "tests/test_page.py"
+    "tests/test_protocol_timeout.py"
     "tests/test_pyppeteer.py"
     "tests/test_queryselector.py"
     "tests/test_requestinterception.py"
     "tests/test_screenshot.py"
+    "tests/test_screenshot_options.py"
     "tests/test_target.py"
     "tests/test_touchscreen.py"
     "tests/test_tracing.py"
     "tests/test_worker.py"
-
-    # Failing
-    "pyee12-compat/connection_stability_test.py"
-    "pyee12-compat/pyee_compatibility_test.py"
-    "pyee12-compat/real_websocket_test.py"
-    "pyee12-compat/simple_connection_test.py"
-    "pyee12-compat/simplified_test.py"
-    "tests/test_misc.py"
   ];
 
   pythonImportsCheck = [ "pyppeteer" ];
 
-  passthru.updateScript = gitUpdater { };
+  passthru.updateScript = nix-update-script { };
 
   meta = {
     description = "Headless chrome/chromium automation library (unofficial port of puppeteer)";
