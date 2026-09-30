From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/22] python3Packages.fastmcp_4: init at 4.1.3
Date: Wed, 30 Sep 2026 16:36:38 +0000
Message-ID: <568727.patch.e43ca57dfb2f@nixpkgs.nixlore.dev>
In-Reply-To: <568727@nixpkgs.nixlore.dev>
References: <568727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568727/commits/e43ca57dfb2fdc88d614521fe5191656f6abd70e
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260930163638.nIhVxX2J0jy5TMmIFjMDIAiTGcevjEUL-Q6452I0NZ8@z>

---
 .../python-modules/fastmcp-slim_4/default.nix | 182 ++++++++++++++++++
 .../python-modules/fastmcp-tasks/default.nix  |  46 +++++
 .../python-modules/fastmcp_4/default.nix      | 160 +++++++++++++++
 pkgs/top-level/python-packages.nix            |   6 +
 4 files changed, 394 insertions(+)
 create mode 100644 pkgs/development/python-modules/fastmcp-slim_4/default.nix
 create mode 100644 pkgs/development/python-modules/fastmcp-tasks/default.nix
 create mode 100644 pkgs/development/python-modules/fastmcp_4/default.nix

diff --git a/pkgs/development/python-modules/fastmcp-slim_4/default.nix b/pkgs/development/python-modules/fastmcp-slim_4/default.nix
new file mode 100644
index 000000000000..2ada39051ba9
--- /dev/null
+++ b/pkgs/development/python-modules/fastmcp-slim_4/default.nix
@@ -0,0 +1,182 @@
+{
+  lib,
+  buildPythonPackage,
+  pythonAtLeast,
+  fastmcp,
+
+  # build-system
+  hatchling,
+  uv-dynamic-versioning,
+
+  # dependencies
+  anthropic,
+  authlib,
+  azure-identity,
+  beartype,
+  certifi,
+  cyclopts,
+  exceptiongroup,
+  google-genai,
+  griffelib,
+  httpx2,
+  joserfc,
+  jsonref,
+  jsonschema-path,
+  mcp,
+  mcp-types,
+  openai,
+  openapi-pydantic,
+  opentelemetry-api,
+  packaging,
+  platformdirs,
+  py-key-value-aio,
+  pydantic,
+  pydantic-monty,
+  pydantic-settings,
+  pyjwt,
+  pyperclip,
+  python-dotenv,
+  python-multipart,
+  pyyaml,
+  rich,
+  starlette,
+  typing-extensions,
+  uncalled-for,
+  uvicorn,
+  watchfiles,
+  websockets,
+
+  # tests
+  anyio,
+}:
+buildPythonPackage (finalAttrs: {
+  pname = "fastmcp-slim";
+  inherit (fastmcp) version src;
+  sourceRoot = "${finalAttrs.src.name}/fastmcp_slim";
+  pyproject = true;
+
+  build-system = [
+    hatchling
+    uv-dynamic-versioning
+  ];
+
+  dependencies = [
+    mcp-types
+    platformdirs
+    pydantic
+    pydantic-settings
+    python-dotenv
+    rich
+    typing-extensions
+  ]
+  ++ pydantic.optional-dependencies.email;
+
+  optional-dependencies = {
+    anthropic = [
+      anthropic
+      certifi
+    ];
+    apps = [
+      # unpackaged prefab-ui
+    ];
+    azure = [
+      azure-identity
+      certifi
+      pyjwt
+    ];
+    client = [
+      authlib
+      py-key-value-aio
+    ]
+    ++ finalAttrs.passthru.optional-dependencies.mcp
+    ++ py-key-value-aio.optional-dependencies.filetree
+    ++ py-key-value-aio.optional-dependencies.keyring
+    ++ py-key-value-aio.optional-dependencies.memory
+    ++ lib.optionals (pythonAtLeast "3.15") [ beartype ];
+    code-mode = [ pydantic-monty ];
+    # not packaged
+    jev = [
+      # typesafe-sdk
+    ];
+    gemini = [
+      certifi
+      google-genai
+      jsonref
+    ];
+    mcp = [
+      exceptiongroup
+      httpx2
+      mcp
+      opentelemetry-api
+      starlette
+    ];
+    openai = [
+      certifi
+      openai
+    ];
+    server = [
+      authlib
+      cyclopts
+      griffelib
+      joserfc
+      jsonref
+      jsonschema-path
+      openapi-pydantic
+      packaging
+      py-key-value-aio
+      pyperclip
+      python-multipart
+      pyyaml
+      uncalled-for
+      uvicorn
+      watchfiles
+      websockets
+    ]
+    ++ finalAttrs.passthru.optional-dependencies.mcp
+    ++ py-key-value-aio.optional-dependencies.filetree
+    ++ py-key-value-aio.optional-dependencies.keyring
+    ++ py-key-value-aio.optional-dependencies.memory
+    ++ lib.optionals (pythonAtLeast "3.15") [ beartype ];
+  };
+
+  pythonImportsCheck = [ "fastmcp" ];
+
+  nativeInstallCheckInputs = [
+    anyio
+    mcp
+  ];
+
+  installCheckPhase = ''
+    runHook preInstallCheck
+
+    cd "$TMPDIR"
+    python - <<'PY'
+    from functools import partial
+
+    from fastmcp.tools.function_tool import _resolve_param_hints
+
+    class Item:
+        pass
+
+    async def base(prefix: str, items: list[Item]) -> str:
+        return prefix
+
+    hints = _resolve_param_hints(partial(base, "bound"))
+    assert hints["items"] == list[Item]
+    assert "prefix" not in hints
+    PY
+
+    runHook postInstallCheck
+  '';
+
+  # upstream tests are done in fastmcp package
+  doCheck = false;
+
+  meta = {
+    description = "Dependency-slim FastMCP package";
+    changelog = "https://github.com/jlowin/fastmcp/releases/tag/${finalAttrs.src.tag}";
+    homepage = "https://github.com/PrefectHQ/fastmcp/tree/main/fastmcp_slim";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ GaetanLepage ];
+  };
+})
diff --git a/pkgs/development/python-modules/fastmcp-tasks/default.nix b/pkgs/development/python-modules/fastmcp-tasks/default.nix
new file mode 100644
index 000000000000..325c9cfa33a8
--- /dev/null
+++ b/pkgs/development/python-modules/fastmcp-tasks/default.nix
@@ -0,0 +1,46 @@
+{
+  lib,
+  buildPythonPackage,
+  fastmcp,
+
+  # build-system
+  hatchling,
+  uv-dynamic-versioning,
+
+  # dependencies
+  cryptography,
+  fastmcp-slim,
+  pydocket,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "fastmcp-tasks";
+  inherit (fastmcp) version src;
+  sourceRoot = "${finalAttrs.src.name}/fastmcp_tasks";
+  pyproject = true;
+
+  build-system = [
+    hatchling
+    uv-dynamic-versioning
+  ];
+
+  dependencies = [
+    cryptography
+    fastmcp-slim
+    pydocket
+  ]
+  ++ fastmcp-slim.optional-dependencies.server;
+
+  pythonImportsCheck = [ "fastmcp_tasks" ];
+
+  # upstream tests are done in the fastmcp package
+  doCheck = false;
+
+  meta = {
+    description = "Background task execution for FastMCP servers";
+    changelog = "https://github.com/PrefectHQ/fastmcp/releases/tag/${finalAttrs.src.tag}";
+    homepage = "https://github.com/PrefectHQ/fastmcp/tree/main/fastmcp_tasks";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ GaetanLepage ];
+  };
+})
diff --git a/pkgs/development/python-modules/fastmcp_4/default.nix b/pkgs/development/python-modules/fastmcp_4/default.nix
new file mode 100644
index 000000000000..43867ab6dfcf
--- /dev/null
+++ b/pkgs/development/python-modules/fastmcp_4/default.nix
@@ -0,0 +1,160 @@
+{
+  lib,
+  stdenv,
+  buildPythonPackage,
+  fetchFromGitHub,
+  writableTmpDirAsHomeHook,
+
+  # build-system
+  hatchling,
+  uv-dynamic-versioning,
+
+  # dependencies
+  fastmcp-slim,
+  fastmcp-tasks,
+
+  # tests
+  dirty-equals,
+  fastapi,
+  inline-snapshot,
+  opentelemetry-sdk,
+  psutil,
+  pytest-asyncio,
+  pytest-examples,
+  pytest-timeout,
+  pytest-xdist,
+  pytestCheckHook,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "fastmcp";
+  version = "4.1.3";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "PrefectHQ";
+    repo = "fastmcp";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-33EHBcZmyWgl+DZLIkVviz5CV2zaexs2lGZVdmsl2nI=";
+  };
+
+  postPatch = ''
+    substituteInPlace pyproject.toml \
+      --replace-fail "timeout = 5" "timeout = 50"
+  '';
+
+  build-system = [
+    hatchling
+    uv-dynamic-versioning
+  ];
+
+  dependencies = [
+    fastmcp-slim
+  ]
+  ++ fastmcp-slim.optional-dependencies.client
+  ++ fastmcp-slim.optional-dependencies.server;
+
+  optional-dependencies = {
+    anthropic = fastmcp-slim.optional-dependencies.anthropic;
+    apps = fastmcp-slim.optional-dependencies.apps;
+    azure = fastmcp-slim.optional-dependencies.azure;
+    code-mode = fastmcp-slim.optional-dependencies.code-mode;
+    jev = fastmcp-slim.optional-dependencies.jev;
+    gemini = fastmcp-slim.optional-dependencies.gemini;
+    openai = fastmcp-slim.optional-dependencies.openai;
+    tasks = [ fastmcp-tasks ];
+  };
+
+  pythonImportsCheck = [ "fastmcp" ];
+
+  nativeCheckInputs = [
+    dirty-equals
+    fastapi
+    inline-snapshot
+    opentelemetry-sdk
+    psutil
+    pytest-asyncio
+    pytest-examples
+    pytest-timeout
+    pytest-xdist
+    pytestCheckHook
+    writableTmpDirAsHomeHook
+  ]
+  ++ finalAttrs.passthru.optional-dependencies.anthropic
+  ++ finalAttrs.passthru.optional-dependencies.apps
+  ++ finalAttrs.passthru.optional-dependencies.azure
+  ++ finalAttrs.passthru.optional-dependencies.code-mode
+  ++ finalAttrs.passthru.optional-dependencies.gemini
+  ++ finalAttrs.passthru.optional-dependencies.openai
+  ++ finalAttrs.passthru.optional-dependencies.tasks
+  ++ inline-snapshot.optional-dependencies.dirty-equals;
+
+  disabledTests = [
+    # Requires internet access
+    "test_github_api_schema_performance"
+
+    # Requires uv
+    "test_uv_transport"
+    "test_uv_transport_module"
+
+    # Requires prefab-ui (optional dependency)
+    # https://github.com/NixOS/nixpkgs/pull/510123 adds the prefab-ui package.
+    "test_doc_examples_quality"
+    "test_run_dev_apps_log_panel_propagation"
+    "test_run_dev_apps_with_host"
+
+    # AssertionError: assert 'INFO' == 'DEBUG'
+    "test_temporary_settings"
+
+    # Spawning servers from an MCP config file does not work in the sandbox
+    "test_run_mcp_config"
+    "test_single_server_config_include_tags_filtering"
+
+    # Subprocess-based multi-client tests fail in the sandbox
+    "test_canonical_multi_client_with_transforms"
+    "test_multi_client"
+    "test_server_starts_without_auth"
+    "test_stdio_advertises_list_changed_for_all_components"
+
+    # Unlike the rest of the module, these spawn a server that does a real
+    # `import fastmcp`, and `stdio_client` does not forward PYTHONPATH to it
+    "TestLogFile"
+
+    # Server startup is flaky when the suite runs with pytest-xdist
+    "test_unauthorized_access"
+
+    # Timing-sensitive and flaky
+    "test_medium_schema_performance"
+    "test_rate_limiting_recovery_over_time"
+    "test_rate_limiting_with_different_operations"
+    "test_timeout"
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isAarch64 [
+    # floating point error
+    "test_index_retrieval[float32-quantization1-1-metric0-3]"
+  ];
+
+  disabledTestPaths = [
+    # Requires prefab-ui (optional dependency)
+    "tests/apps"
+    "tests/cli/test_apps_dev_server.py"
+    "tests/server/test_session_scope.py"
+    "tests/test_apps.py"
+    "tests/test_apps_prefab.py"
+    "tests/test_fastmcp_app.py"
+    # Our anthropic version is to new
+    "tests/client/sampling/handlers/test_anthropic_handler.py"
+    # asserts exact openai patch version
+    "tests/utilities/openapi/test_parser.py::TestOpenAPIParser::test_parse_every_openapi31_patch_version"
+  ];
+
+  __darwinAllowLocalNetworking = true;
+
+  meta = {
+    description = "Fast, Pythonic way to build MCP servers and clients";
+    changelog = "https://github.com/PrefectHQ/fastmcp/releases/tag/${finalAttrs.src.tag}";
+    homepage = "https://github.com/PrefectHQ/fastmcp";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ GaetanLepage ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 8c3cc1f4e487..61f02045235b 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -6138,6 +6138,12 @@ self: super: with self; {
 
   fastmcp-slim = callPackage ../development/python-modules/fastmcp-slim { };
 
+  fastmcp-slim_4 = callPackage ../development/python-modules/fastmcp-slim_4 { };
+
+  fastmcp-tasks = callPackage ../development/python-modules/fastmcp-tasks { };
+
+  fastmcp_4 = callPackage ../development/python-modules/fastmcp_4 { };
+
   fastmri = callPackage ../development/python-modules/fastmri { };
 
   fastnlo-toolkit = toPythonModule (
