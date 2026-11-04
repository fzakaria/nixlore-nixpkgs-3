From: "Nima Kalantar" <nima.kalantar@focusrite.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] hassette: address review comments
Date: Wed, 04 Nov 2026 00:25:45 +0000
Message-ID: <582923.patch.1b9e2e2d65f4@nixpkgs.nixlore.dev>
In-Reply-To: <582923@nixpkgs.nixlore.dev>
References: <582923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582923/commits/1b9e2e2d65f48bf6150af48d3d7b9280548bd20c
X-GitHub-Login: nimakalantar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- fetch fair-async-rlock from PyPI instead of a commit
- share the hassette checkout's version and src across the monorepo packages
- add meta.changelog to the hassette packages
- use disabledTestMarks and drop the redundant pytest flags
- use pytest-cov-stub in the HA integration test inputs

Assisted-by: pi (deepseek-v4.1-flash)
---
 .../fair-async-rlock/default.nix              | 13 ++++------
 .../hassette-client/default.nix               | 14 ++++-------
 .../python-modules/hassette-wire/default.nix  | 14 ++++-------
 .../python-modules/hassette/default.nix       | 24 +++++++------------
 .../custom-components/hassette/package.nix    | 12 ++++++----
 5 files changed, 28 insertions(+), 49 deletions(-)

diff --git a/pkgs/development/python-modules/fair-async-rlock/default.nix b/pkgs/development/python-modules/fair-async-rlock/default.nix
index 7a8290b738e4..a8ccc25bc864 100644
--- a/pkgs/development/python-modules/fair-async-rlock/default.nix
+++ b/pkgs/development/python-modules/fair-async-rlock/default.nix
@@ -1,7 +1,7 @@
 {
   lib,
   buildPythonPackage,
-  fetchFromGitHub,
+  fetchPypi,
   pytest-asyncio,
   pytestCheckHook,
   setuptools,
@@ -12,13 +12,10 @@ buildPythonPackage (finalAttrs: {
   version = "1.0.7";
   pyproject = true;
 
-  # Upstream publishes no tags; this is the commit that `setup.py` reports as
-  # 1.0.7.
-  src = fetchFromGitHub {
-    owner = "Joshuaalbert";
-    repo = "FairAsyncRLock";
-    rev = "7c3ed4e08892638dba262eaf0b1a7b1fad4b2608";
-    hash = "sha256-4Iln4WSQUPfiLRbjNx7mruP8mchVZT8fNXtpEJPJNn4=";
+  src = fetchPypi {
+    pname = "fair_async_rlock";
+    inherit (finalAttrs) version;
+    hash = "sha256-5GrTJwiUYsfPEaoSozg3agFAlqxClxwabTmKLSatuFI=";
   };
 
   build-system = [ setuptools ];
diff --git a/pkgs/development/python-modules/hassette-client/default.nix b/pkgs/development/python-modules/hassette-client/default.nix
index 0bcb482e7cfc..d71b84dccb45 100644
--- a/pkgs/development/python-modules/hassette-client/default.nix
+++ b/pkgs/development/python-modules/hassette-client/default.nix
@@ -2,7 +2,7 @@
   lib,
   aiohttp,
   buildPythonPackage,
-  fetchFromGitHub,
+  hassette,
   hassette-wire,
   pydantic,
   pytest-asyncio,
@@ -12,16 +12,9 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "hassette-client";
-  version = "0.70.0";
+  inherit (hassette) version src;
   pyproject = true;
 
-  src = fetchFromGitHub {
-    owner = "NodeJSmith";
-    repo = "hassette";
-    tag = "v${finalAttrs.version}";
-    hash = "sha256-lbl9A3XGX8GzvIJ4m3isboK1rW7DfV5K52sWt7I0XEI=";
-  };
-
   sourceRoot = "${finalAttrs.src.name}/client";
 
   build-system = [ uv-build ];
@@ -41,7 +34,8 @@ buildPythonPackage (finalAttrs: {
 
   meta = {
     description = "Client for the hassette web API";
-    homepage = "https://github.com/NodeJSmith/hassette";
+    homepage = "https://github.com/NodeJSmith/hassette/tree/main/client";
+    changelog = "https://github.com/NodeJSmith/hassette/blob/v${finalAttrs.version}/CHANGELOG.md";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ nimakalantar ];
   };
diff --git a/pkgs/development/python-modules/hassette-wire/default.nix b/pkgs/development/python-modules/hassette-wire/default.nix
index 36b1f4819fb9..d46cc13e6383 100644
--- a/pkgs/development/python-modules/hassette-wire/default.nix
+++ b/pkgs/development/python-modules/hassette-wire/default.nix
@@ -1,7 +1,7 @@
 {
   lib,
   buildPythonPackage,
-  fetchFromGitHub,
+  hassette,
   pydantic,
   pytest-asyncio,
   pytestCheckHook,
@@ -10,16 +10,9 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "hassette-wire";
-  version = "0.70.0";
+  inherit (hassette) version src;
   pyproject = true;
 
-  src = fetchFromGitHub {
-    owner = "NodeJSmith";
-    repo = "hassette";
-    tag = "v${finalAttrs.version}";
-    hash = "sha256-lbl9A3XGX8GzvIJ4m3isboK1rW7DfV5K52sWt7I0XEI=";
-  };
-
   sourceRoot = "${finalAttrs.src.name}/wire";
 
   build-system = [ uv-build ];
@@ -35,7 +28,8 @@ buildPythonPackage (finalAttrs: {
 
   meta = {
     description = "Wire types shared between hassette and its client";
-    homepage = "https://github.com/NodeJSmith/hassette";
+    homepage = "https://github.com/NodeJSmith/hassette/tree/main/wire";
+    changelog = "https://github.com/NodeJSmith/hassette/blob/v${finalAttrs.version}/CHANGELOG.md";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ nimakalantar ];
   };
diff --git a/pkgs/development/python-modules/hassette/default.nix b/pkgs/development/python-modules/hassette/default.nix
index fbe252d17f37..f96774e82227 100644
--- a/pkgs/development/python-modules/hassette/default.nix
+++ b/pkgs/development/python-modules/hassette/default.nix
@@ -33,7 +33,6 @@
   python-dotenv,
   python-slugify,
   pyyaml,
-  ruff,
   starlette,
   structlog,
   tenacity,
@@ -100,6 +99,8 @@ buildPythonPackage (finalAttrs: {
   ++ uvicorn.optional-dependencies.standard;
 
   nativeCheckInputs = [
+    # tests/conftest.py loads tests.coverage_integrity even for non-coverage runs,
+    # and it imports coverage unconditionally.
     coverage
     flaky
     jinja2
@@ -108,7 +109,6 @@ buildPythonPackage (finalAttrs: {
     pytest-xdist
     pytestCheckHook
     pyyaml
-    ruff
   ];
 
   # The repo's codegen tool is imported by the generating/parity tests.
@@ -138,25 +138,17 @@ buildPythonPackage (finalAttrs: {
     "test_pyright_narrows_numeric_sensor_state_value_but_not_sensor_state"
   ];
 
-  # The suites that need Docker, the built frontend SPA or a live Home Assistant
-  # are skipped, and the rest runs with four workers and a per-test timeout, as
-  # upstream does in noxfile.py.
-  pytestFlags = [
-    "-m"
-    "not docker and not e2e and not system and not system_destructive"
-    "-n"
-    "4"
-    "--dist"
-    "loadscope"
-    "--timeout"
-    "60"
-    "--timeout-method"
-    "thread"
+  disabledTestMarks = [
+    "docker"
+    "e2e"
+    "system"
+    "system_destructive"
   ];
 
   pythonImportsCheck = [ "hassette" ];
 
   meta = {
+    changelog = "https://github.com/NodeJSmith/hassette/blob/v${finalAttrs.version}/CHANGELOG.md";
     description = "Async framework for building Home Assistant automations";
     homepage = "https://github.com/NodeJSmith/hassette";
     license = lib.licenses.mit;
diff --git a/pkgs/servers/home-assistant/custom-components/hassette/package.nix b/pkgs/servers/home-assistant/custom-components/hassette/package.nix
index b6c31e5ac3e6..f44f9dbc9772 100644
--- a/pkgs/servers/home-assistant/custom-components/hassette/package.nix
+++ b/pkgs/servers/home-assistant/custom-components/hassette/package.nix
@@ -4,7 +4,7 @@
   fetchFromGitHub,
   home-assistant,
   hassette-client,
-  pytest-cov,
+  pytest-cov-stub,
   pytest-freezer,
   pytest-homeassistant,
   pytestCheckHook,
@@ -25,14 +25,16 @@ buildHomeAssistantComponent (finalAttrs: {
   dependencies = [ hassette-client ];
 
   # The manifest pins the client release the integration was built against, but
-  # the server and this integration release independently.
+  # the integration and client release independently, and the newer client
+  # passes the full suite.
   ignoreVersionRequirement = [ "hassette-client" ];
 
-  # Upstream's addopts carry a `--cov-fail-under=95` gate, so pytest-cov is
-  # needed as a check input. The repo-tooling tests want a git checkout.
+  # Upstream's addopts pass coverage flags and a coverage gate; pytest-cov-stub
+  # accepts them without measuring coverage. The repo-tooling tests want a git
+  # checkout.
   nativeCheckInputs = [
     home-assistant
-    pytest-cov
+    pytest-cov-stub
     pytest-freezer
     pytest-homeassistant
     pytestCheckHook
