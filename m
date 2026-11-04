From: "Nima Kalantar" <nima.kalantar@focusrite.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] python3Packages.hassette: init at 0.70.0
Date: Wed, 04 Nov 2026 00:25:43 +0000
Message-ID: <582923.patch.827d9a36ee1c@nixpkgs.nixlore.dev>
In-Reply-To: <582923@nixpkgs.nixlore.dev>
References: <582923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582923/commits/827d9a36ee1cb016033823edc6e6bece9b244439
X-GitHub-Login: nimakalantar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: pi (deepseek-v4.1-flash)
---
 .../python-modules/hassette/default.nix       | 163 ++++++++++++++++++
 pkgs/top-level/python-packages.nix            |   2 +
 2 files changed, 165 insertions(+)
 create mode 100644 pkgs/development/python-modules/hassette/default.nix

diff --git a/pkgs/development/python-modules/hassette/default.nix b/pkgs/development/python-modules/hassette/default.nix
new file mode 100644
index 000000000000..1ec3e0bb59ce
--- /dev/null
+++ b/pkgs/development/python-modules/hassette/default.nix
@@ -0,0 +1,163 @@
+{
+  lib,
+  aiohttp,
+  aiosqlite,
+  anyio,
+  buildPythonPackage,
+  croniter,
+  cyclopts,
+  deepdiff,
+  fair-async-rlock,
+  fastapi,
+  fetchFromGitHub,
+  frozendict,
+  glom,
+  hassette-client,
+  hassette-wire,
+  httpx2,
+  humanize,
+  jsonref,
+  mergedeep,
+  orjson,
+  coverage,
+  flaky,
+  jinja2,
+  packaging,
+  platformdirs,
+  pytest-asyncio,
+  pytest-timeout,
+  pytest-xdist,
+  pytestCheckHook,
+  pydantic,
+  pydantic-settings,
+  python-dotenv,
+  python-slugify,
+  pyyaml,
+  starlette,
+  structlog,
+  tenacity,
+  tomli-w,
+  typing-extensions,
+  uv-build,
+  uvicorn,
+  uuid-utils,
+  watchfiles,
+  whenever,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "hassette";
+  version = "0.70.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "NodeJSmith";
+    repo = "hassette";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-lbl9A3XGX8GzvIJ4m3isboK1rW7DfV5K52sWt7I0XEI=";
+  };
+
+  build-system = [ uv-build ];
+
+  # Upstream's version constraints conflict with the versions nixpkgs ships,
+  # but the packages are compatible.
+  pythonRelaxDeps = [
+    "cyclopts"
+    "typing-extensions"
+    "whenever"
+  ];
+
+  dependencies = [
+    aiohttp
+    aiosqlite
+    anyio
+    croniter
+    cyclopts
+    deepdiff
+    fair-async-rlock
+    fastapi
+    frozendict
+    glom
+    hassette-client
+    hassette-wire
+    httpx2
+    humanize
+    jsonref
+    mergedeep
+    orjson
+    packaging
+    platformdirs
+    pydantic
+    pydantic-settings
+    python-dotenv
+    python-slugify
+    starlette
+    structlog
+    tenacity
+    tomli-w
+    typing-extensions
+    uuid-utils
+    uvicorn
+    watchfiles
+    whenever
+  ]
+  ++ uvicorn.optional-dependencies.standard;
+
+  nativeCheckInputs = [
+    # tests/conftest.py loads tests.coverage_integrity even for non-coverage runs,
+    # and it imports coverage unconditionally.
+    coverage
+    flaky
+    jinja2
+    pytest-asyncio
+    pytest-timeout
+    pytest-xdist
+    pytestCheckHook
+    pyyaml
+  ];
+
+  # The repo's codegen tool is imported by the generating/parity tests.
+  preCheck = ''
+    export PYTHONPATH="$PWD/codegen/src''${PYTHONPATH:+:$PYTHONPATH}"
+  '';
+
+  # The rest of the tree is repo tooling rather than the framework: those tests
+  # shell out to uv, gh and pyright, or need the npm-built SPA, Docker and
+  # mkdocs.
+  disabledTestPaths = [
+    "tests/e2e"
+    "tests/integration/test_coverage_integrity.py"
+    "tests/integration/test_drift_check.py"
+    "tests/integration/test_ha_dev_canary.py"
+    "tests/integration/test_packaging.py"
+    "tests/integration/test_seed_db.py"
+    "tests/integration/web_api/test_spa_base.py"
+    "tests/unit/test_addon_discovery_announce.py"
+    "tests/unit/test_pyright_probe.py"
+    "tests/unit/test_recording_sync_facade_generation.py"
+    "tests/unit/tools"
+  ];
+
+  disabledTests = [
+    # Requires pyright, which the other pyright probes also use.
+    "test_pyright_narrows_numeric_sensor_state_value_but_not_sensor_state"
+  ];
+
+  disabledTestMarks = [
+    "docker"
+    "e2e"
+    "system"
+    "system_destructive"
+  ];
+
+  pythonImportsCheck = [ "hassette" ];
+
+  meta = {
+    changelog = "https://github.com/NodeJSmith/hassette/blob/v${finalAttrs.version}/CHANGELOG.md";
+    description = "Async framework for building Home Assistant automations";
+    homepage = "https://github.com/NodeJSmith/hassette";
+    license = lib.licenses.mit;
+    mainProgram = "hassette";
+    maintainers = with lib.maintainers; [ nimakalantar ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 4afdb58eec49..d4a2ab78ecf6 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -7601,6 +7601,8 @@ self: super: with self; {
 
   hass-splunk = callPackage ../development/python-modules/hass-splunk { };
 
+  hassette = callPackage ../development/python-modules/hassette { };
+
   hassette-client = callPackage ../development/python-modules/hassette-client { };
 
   hassette-wire = callPackage ../development/python-modules/hassette-wire { };
