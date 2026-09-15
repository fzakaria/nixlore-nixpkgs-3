From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/14] python3Packages.fastmcp: 3.4.18 -> 4.1.8
Date: Tue, 15 Sep 2026 07:14:59 +0000
Message-ID: <563493.patch.851f0cb21a62@nixpkgs.nixlore.dev>
In-Reply-To: <563493@nixpkgs.nixlore.dev>
References: <563493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563493/commits/851f0cb21a6221a3ea86758bec2cd0a0ebf0c277
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/PrefectHQ/fastmcp/compare/v3.4.18...v4.1.8
Changelog: https://github.com/PrefectHQ/fastmcp/releases/tag/v4.1.8
Assisted-by: Claude Code (claude-opus-5-5)
Assisted-by: OpenCode (mistral-5-flash)
---
 doc/release-notes/rl-2611.section.md          |   3 +
 .../python-modules/fastmcp-slim/default.nix   |  63 +++---
 .../python-modules/fastmcp-slim_4/default.nix | 182 ------------------
 .../python-modules/fastmcp/default.nix        | 103 +++++-----
 .../python-modules/fastmcp_4/default.nix      | 160 ---------------
 pkgs/top-level/python-packages.nix            |   4 +-
 6 files changed, 98 insertions(+), 417 deletions(-)
 delete mode 100644 pkgs/development/python-modules/fastmcp-slim_4/default.nix
 delete mode 100644 pkgs/development/python-modules/fastmcp_4/default.nix

diff --git a/doc/release-notes/rl-2611.section.md b/doc/release-notes/rl-2611.section.md
index 6e96ac1d0c23..f5ef0e733274 100644
--- a/doc/release-notes/rl-2611.section.md
+++ b/doc/release-notes/rl-2611.section.md
@@ -591,6 +591,9 @@
 - `python3Packages.mcp` was updated to v2, which comes with some [breaking changes](https://py.sdk.modelcontextprotocol.io/whats-new/).
   You can also use `python3Packages.mcp_1`.
 
+- `python3Packages.fastmcp` was updated to v4, which moves to the MCP SDK v2 and comes with some [breaking changes](https://github.com/PrefectHQ/fastmcp/releases/tag/v4.0.0).
+  The previous version remains available as `python3Packages.fastmcp_3`.
+
 - `navidromePlugins.apple-music` now uses a `bundleName` attribute which sets the plugin's name to match the plugin's documentation for easier use. You will need to update your Agent from `apple-music-plugin` to `apple-music` as noted in [their docs](https://github.com/navidrome/apple-music-plugin#installation).
 
 ### Deprecations {#sec-nixpkgs-release-26.11-lib-deprecations}
diff --git a/pkgs/development/python-modules/fastmcp-slim/default.nix b/pkgs/development/python-modules/fastmcp-slim/default.nix
index 1ee2fe6862af..6584f8121924 100644
--- a/pkgs/development/python-modules/fastmcp-slim/default.nix
+++ b/pkgs/development/python-modules/fastmcp-slim/default.nix
@@ -1,7 +1,6 @@
 {
   lib,
   buildPythonPackage,
-  fetchpatch,
   pythonAtLeast,
   fastmcp,
 
@@ -13,15 +12,19 @@
   anthropic,
   authlib,
   azure-identity,
+  beartype,
+  certifi,
   cyclopts,
   exceptiongroup,
   google-genai,
   griffelib,
-  httpx,
+  httpx2,
   joserfc,
   jsonref,
+  jsonschema,
   jsonschema-path,
   mcp,
+  mcp-types,
   openai,
   openapi-pydantic,
   opentelemetry-api,
@@ -29,9 +32,8 @@
   platformdirs,
   py-key-value-aio,
   pydantic,
-  pydantic-monty,
+  pydantic-monty_1,
   pydantic-settings,
-  pydocket,
   pyjwt,
   pyperclip,
   python-dotenv,
@@ -54,23 +56,13 @@ buildPythonPackage (finalAttrs: {
   sourceRoot = "${finalAttrs.src.name}/fastmcp_slim";
   pyproject = true;
 
-  patches = [
-    # Fix python 3.14 compatibility (https://github.com/PrefectHQ/fastmcp/pull/4796)
-    # TODO: remove when updating to the next release
-    (fetchpatch {
-      url = "https://github.com/PrefectHQ/fastmcp/commit/6be0ac8e15d35ff8f5121266855bc34c1158c9a1.patch";
-      includes = [ "fastmcp/tools/function_tool.py" ];
-      stripLen = 1;
-      hash = "sha256-zAWIPAH7q9pIOmqWIup5DIDpVk1hOEDxdqQt7QuU8oI=";
-    })
-  ];
-
   build-system = [
     hatchling
     uv-dynamic-versioning
   ];
 
   dependencies = [
+    mcp-types
     platformdirs
     pydantic
     pydantic-settings
@@ -81,12 +73,16 @@ buildPythonPackage (finalAttrs: {
   ++ pydantic.optional-dependencies.email;
 
   optional-dependencies = {
-    anthropic = [ anthropic ];
+    anthropic = [
+      anthropic
+      certifi
+    ];
     apps = [
       # unpackaged prefab-ui
     ];
     azure = [
       azure-identity
+      certifi
       pyjwt
     ];
     client = [
@@ -95,27 +91,37 @@ buildPythonPackage (finalAttrs: {
     ]
     ++ finalAttrs.passthru.optional-dependencies.mcp
     ++ py-key-value-aio.optional-dependencies.filetree
-    ++ py-key-value-aio.optional-dependencies.keyring
-    ++ py-key-value-aio.optional-dependencies.memory;
-    code-mode = [ pydantic-monty ];
+    ++ py-key-value-aio.optional-dependencies.memory
+    ++ lib.optionals (pythonAtLeast "3.15") [ beartype ];
+    code-mode = [ pydantic-monty_1 ];
+    # not packaged
+    jev = [
+      # typesafe-sdk
+    ];
     gemini = [
+      certifi
       google-genai
       jsonref
     ];
     mcp = [
       exceptiongroup
-      httpx
+      httpx2
       mcp
       opentelemetry-api
       starlette
     ];
-    openai = [ openai ];
+    openai = [
+      certifi
+      openai
+    ];
     server = [
       authlib
+      certifi
       cyclopts
       griffelib
       joserfc
       jsonref
+      jsonschema
       jsonschema-path
       openapi-pydantic
       packaging
@@ -130,13 +136,15 @@ buildPythonPackage (finalAttrs: {
     ]
     ++ finalAttrs.passthru.optional-dependencies.mcp
     ++ py-key-value-aio.optional-dependencies.filetree
-    ++ py-key-value-aio.optional-dependencies.keyring
-    ++ py-key-value-aio.optional-dependencies.memory;
-    tasks = [
-      pydocket
-    ];
+    ++ py-key-value-aio.optional-dependencies.memory
+    ++ lib.optionals (pythonAtLeast "3.15") [ beartype ];
   };
 
+  # Without the `server` extra, this CLI only errors out. The working one is provided by `fastmcp`.
+  postInstall = ''
+    rm -r $out/bin
+  '';
+
   pythonImportsCheck = [ "fastmcp" ];
 
   nativeInstallCheckInputs = [
@@ -173,9 +181,8 @@ buildPythonPackage (finalAttrs: {
   doCheck = pythonAtLeast "3.14";
 
   meta = {
-    broken = lib.versionAtLeast mcp.version "2";
     description = "Dependency-slim FastMCP package";
-    changelog = "https://github.com/jlowin/fastmcp/releases/tag/${finalAttrs.src.tag}";
+    changelog = "https://github.com/PrefectHQ/fastmcp/releases/tag/${finalAttrs.src.tag}";
     homepage = "https://github.com/PrefectHQ/fastmcp/tree/main/fastmcp_slim";
     license = lib.licenses.asl20;
     maintainers = with lib.maintainers; [ GaetanLepage ];
diff --git a/pkgs/development/python-modules/fastmcp-slim_4/default.nix b/pkgs/development/python-modules/fastmcp-slim_4/default.nix
deleted file mode 100644
index 2ada39051ba9..000000000000
--- a/pkgs/development/python-modules/fastmcp-slim_4/default.nix
+++ /dev/null
@@ -1,182 +0,0 @@
-{
-  lib,
-  buildPythonPackage,
-  pythonAtLeast,
-  fastmcp,
-
-  # build-system
-  hatchling,
-  uv-dynamic-versioning,
-
-  # dependencies
-  anthropic,
-  authlib,
-  azure-identity,
-  beartype,
-  certifi,
-  cyclopts,
-  exceptiongroup,
-  google-genai,
-  griffelib,
-  httpx2,
-  joserfc,
-  jsonref,
-  jsonschema-path,
-  mcp,
-  mcp-types,
-  openai,
-  openapi-pydantic,
-  opentelemetry-api,
-  packaging,
-  platformdirs,
-  py-key-value-aio,
-  pydantic,
-  pydantic-monty,
-  pydantic-settings,
-  pyjwt,
-  pyperclip,
-  python-dotenv,
-  python-multipart,
-  pyyaml,
-  rich,
-  starlette,
-  typing-extensions,
-  uncalled-for,
-  uvicorn,
-  watchfiles,
-  websockets,
-
-  # tests
-  anyio,
-}:
-buildPythonPackage (finalAttrs: {
-  pname = "fastmcp-slim";
-  inherit (fastmcp) version src;
-  sourceRoot = "${finalAttrs.src.name}/fastmcp_slim";
-  pyproject = true;
-
-  build-system = [
-    hatchling
-    uv-dynamic-versioning
-  ];
-
-  dependencies = [
-    mcp-types
-    platformdirs
-    pydantic
-    pydantic-settings
-    python-dotenv
-    rich
-    typing-extensions
-  ]
-  ++ pydantic.optional-dependencies.email;
-
-  optional-dependencies = {
-    anthropic = [
-      anthropic
-      certifi
-    ];
-    apps = [
-      # unpackaged prefab-ui
-    ];
-    azure = [
-      azure-identity
-      certifi
-      pyjwt
-    ];
-    client = [
-      authlib
-      py-key-value-aio
-    ]
-    ++ finalAttrs.passthru.optional-dependencies.mcp
-    ++ py-key-value-aio.optional-dependencies.filetree
-    ++ py-key-value-aio.optional-dependencies.keyring
-    ++ py-key-value-aio.optional-dependencies.memory
-    ++ lib.optionals (pythonAtLeast "3.15") [ beartype ];
-    code-mode = [ pydantic-monty ];
-    # not packaged
-    jev = [
-      # typesafe-sdk
-    ];
-    gemini = [
-      certifi
-      google-genai
-      jsonref
-    ];
-    mcp = [
-      exceptiongroup
-      httpx2
-      mcp
-      opentelemetry-api
-      starlette
-    ];
-    openai = [
-      certifi
-      openai
-    ];
-    server = [
-      authlib
-      cyclopts
-      griffelib
-      joserfc
-      jsonref
-      jsonschema-path
-      openapi-pydantic
-      packaging
-      py-key-value-aio
-      pyperclip
-      python-multipart
-      pyyaml
-      uncalled-for
-      uvicorn
-      watchfiles
-      websockets
-    ]
-    ++ finalAttrs.passthru.optional-dependencies.mcp
-    ++ py-key-value-aio.optional-dependencies.filetree
-    ++ py-key-value-aio.optional-dependencies.keyring
-    ++ py-key-value-aio.optional-dependencies.memory
-    ++ lib.optionals (pythonAtLeast "3.15") [ beartype ];
-  };
-
-  pythonImportsCheck = [ "fastmcp" ];
-
-  nativeInstallCheckInputs = [
-    anyio
-    mcp
-  ];
-
-  installCheckPhase = ''
-    runHook preInstallCheck
-
-    cd "$TMPDIR"
-    python - <<'PY'
-    from functools import partial
-
-    from fastmcp.tools.function_tool import _resolve_param_hints
-
-    class Item:
-        pass
-
-    async def base(prefix: str, items: list[Item]) -> str:
-        return prefix
-
-    hints = _resolve_param_hints(partial(base, "bound"))
-    assert hints["items"] == list[Item]
-    assert "prefix" not in hints
-    PY
-
-    runHook postInstallCheck
-  '';
-
-  # upstream tests are done in fastmcp package
-  doCheck = false;
-
-  meta = {
-    description = "Dependency-slim FastMCP package";
-    changelog = "https://github.com/jlowin/fastmcp/releases/tag/${finalAttrs.src.tag}";
-    homepage = "https://github.com/PrefectHQ/fastmcp/tree/main/fastmcp_slim";
-    license = lib.licenses.asl20;
-    maintainers = with lib.maintainers; [ GaetanLepage ];
-  };
-})
diff --git a/pkgs/development/python-modules/fastmcp/default.nix b/pkgs/development/python-modules/fastmcp/default.nix
index 5051685252b2..96d0a02a3dae 100644
--- a/pkgs/development/python-modules/fastmcp/default.nix
+++ b/pkgs/development/python-modules/fastmcp/default.nix
@@ -3,7 +3,7 @@
   stdenv,
   buildPythonPackage,
   fetchFromGitHub,
-  fetchpatch,
+  python,
   writableTmpDirAsHomeHook,
 
   # build-system
@@ -12,6 +12,7 @@
 
   # dependencies
   fastmcp-slim,
+  fastmcp-tasks,
 
   # tests
   dirty-equals,
@@ -20,36 +21,27 @@
   opentelemetry-sdk,
   psutil,
   pytest-asyncio,
+  pytest-env,
   pytest-examples,
-  pytest-httpx,
-  pytest-rerunfailures,
+  pytest-retry,
   pytest-timeout,
   pytest-xdist,
   pytestCheckHook,
+  versionCheckHook,
 }:
 
 buildPythonPackage (finalAttrs: {
   pname = "fastmcp";
-  version = "3.4.18";
+  version = "4.1.8";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "PrefectHQ";
     repo = "fastmcp";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-iNoXwka9GNKQ/zEQO9K2BGh3yB322JRfYwgsUtVWo0E=";
+    hash = "sha256-KtPRZK92/D1x0hoVtnddrjXB8k3p28FgZtN55a35XeU=";
   };
 
-  patches = [
-    # Fix python 3.14 compatibility (https://github.com/PrefectHQ/fastmcp/pull/4796)
-    # TODO: remove when updating to a release that includes this fix
-    (fetchpatch {
-      url = "https://github.com/PrefectHQ/fastmcp/commit/6be0ac8e15d35ff8f5121266855bc34c1158c9a1.patch";
-      includes = [ "fastmcp_slim/fastmcp/tools/function_tool.py" ];
-      hash = "sha256-7N86b5sslWLgoB2dS2Xh3JfZX3oTHeXfeSJOaWKI5b0=";
-    })
-  ];
-
   postPatch = ''
     substituteInPlace pyproject.toml \
       --replace-fail "timeout = 5" "timeout = 50"
@@ -71,11 +63,25 @@ buildPythonPackage (finalAttrs: {
     apps = fastmcp-slim.optional-dependencies.apps;
     azure = fastmcp-slim.optional-dependencies.azure;
     code-mode = fastmcp-slim.optional-dependencies.code-mode;
+    jev = fastmcp-slim.optional-dependencies.jev;
     gemini = fastmcp-slim.optional-dependencies.gemini;
     openai = fastmcp-slim.optional-dependencies.openai;
-    tasks = fastmcp-slim.optional-dependencies.tasks;
+    tasks = [ fastmcp-tasks ];
   };
 
+  # Upstream declares the `fastmcp` script in fastmcp-slim, but the CLI needs its `server` extra.
+  # Install it here so that it gets wrapped with all of the required dependencies.
+  postInstall = ''
+    mkdir -p $out/bin
+    cat > $out/bin/fastmcp <<EOF
+    #!${python.interpreter}
+    import sys
+    from fastmcp.cli import app
+    sys.exit(app())
+    EOF
+    chmod +x $out/bin/fastmcp
+  '';
+
   pythonImportsCheck = [ "fastmcp" ];
 
   nativeCheckInputs = [
@@ -85,12 +91,13 @@ buildPythonPackage (finalAttrs: {
     opentelemetry-sdk
     psutil
     pytest-asyncio
+    pytest-env
     pytest-examples
-    pytest-httpx
-    pytest-rerunfailures
+    pytest-retry
     pytest-timeout
     pytest-xdist
     pytestCheckHook
+    versionCheckHook
     writableTmpDirAsHomeHook
   ]
   ++ finalAttrs.passthru.optional-dependencies.anthropic
@@ -98,44 +105,50 @@ buildPythonPackage (finalAttrs: {
   ++ finalAttrs.passthru.optional-dependencies.azure
   ++ finalAttrs.passthru.optional-dependencies.code-mode
   ++ finalAttrs.passthru.optional-dependencies.gemini
+  ++ finalAttrs.passthru.optional-dependencies.jev
   ++ finalAttrs.passthru.optional-dependencies.openai
   ++ finalAttrs.passthru.optional-dependencies.tasks
   ++ inline-snapshot.optional-dependencies.dirty-equals;
 
+  # Some tests spawn the `fastmcp` CLI
+  preCheck = ''
+    export PATH="$out/bin:$PATH"
+  '';
+
   disabledTests = [
-    # requires internet
+    # Requires internet access
     "test_github_api_schema_performance"
 
-    # RuntimeError: Client failed to connect: Connection closed
-    "test_single_server_config_include_tags_filtering"
-    "test_run_mcp_config"
-
-    # requires uv
+    # Requires uv
     "test_uv_transport"
     "test_uv_transport_module"
 
-    # Hang forever
-    "test_nested_streamable_http_server_resolves_correctly"
-
     # Requires prefab-ui (optional dependency)
     # https://github.com/NixOS/nixpkgs/pull/510123 adds the prefab-ui package.
-    "TestPickerForm"
-    "TestPrefabAppConfig"
     "test_doc_examples_quality"
-    "test_run_dev_apps_with_host"
     "test_run_dev_apps_log_panel_propagation"
-
-    # AssertionError: extra 'issuer': None field with mcp_1 1.30.0
-    "test_storage_data_structure"
+    "test_run_dev_apps_with_host"
 
     # AssertionError: assert 'INFO' == 'DEBUG'
     "test_temporary_settings"
 
-    # Subprocess-based multi-client tests fail in sandbox
+    # Asserts an exact OpenAI patch version
+    "test_parse_every_openapi31_patch_version"
+
+    # Spawning servers from an MCP config file does not work in the sandbox
+    "test_run_mcp_config"
+    "test_single_server_config_include_tags_filtering"
+
+    # Subprocess-based multi-client tests fail in the sandbox
+    "test_canonical_multi_client_with_transforms"
     "test_multi_client"
-    "test_multi_server"
     "test_server_starts_without_auth"
-    "test_canonical_multi_client_with_transforms"
+
+    # These spawn a server that does a real `import fastmcp`, but the
+    # subprocess does not inherit PYTHONPATH in the sandbox
+    "TestLogFile"
+    "test_single_server_config_transform_added_tags_filtering"
+    "test_stdio_advertises_list_changed_for_all_components"
 
     # Server startup is flaky when the suite runs with pytest-xdist
     "test_unauthorized_access"
@@ -145,13 +158,6 @@ buildPythonPackage (finalAttrs: {
     "test_rate_limiting_recovery_over_time"
     "test_rate_limiting_with_different_operations"
     "test_timeout"
-
-    # TypeError: 'typing.Union' object is not callable
-    "test_convert_messages_with_tool_use_content"
-    "test_convert_sampling_messages_to_anthropic_messages"
-    "test_convert_single_image_content_to_anthropic_message"
-    "test_convert_list_content_with_image_and_text"
-    "test_convert_messages_with_tool_result_content"
   ]
   ++ lib.optionals stdenv.hostPlatform.isAarch64 [
     # floating point error
@@ -161,10 +167,16 @@ buildPythonPackage (finalAttrs: {
   disabledTestPaths = [
     # Requires prefab-ui (optional dependency)
     "tests/apps"
+    "tests/cli/test_apps_dev_server.py"
+    "tests/server/test_session_scope.py"
+    "tests/test_apps.py"
     "tests/test_apps_prefab.py"
     "tests/test_fastmcp_app.py"
-    # Subprocess crash recovery tests are flaky in sandbox
-    "tests/client/test_stdio.py"
+    # Our anthropic version is too new
+    "tests/client/sampling/handlers/test_anthropic_handler.py"
+
+    # Subprocesses do not inherit PYTHONPATH in the sandbox
+    "tests/client/test_stdio_session_kwargs.py"
   ];
 
   __darwinAllowLocalNetworking = true;
@@ -175,5 +187,6 @@ buildPythonPackage (finalAttrs: {
     homepage = "https://github.com/PrefectHQ/fastmcp";
     license = lib.licenses.asl20;
     maintainers = with lib.maintainers; [ GaetanLepage ];
+    mainProgram = "fastmcp";
   };
 })
diff --git a/pkgs/development/python-modules/fastmcp_4/default.nix b/pkgs/development/python-modules/fastmcp_4/default.nix
deleted file mode 100644
index e963729e5544..000000000000
--- a/pkgs/development/python-modules/fastmcp_4/default.nix
+++ /dev/null
@@ -1,160 +0,0 @@
-{
-  lib,
-  stdenv,
-  buildPythonPackage,
-  fetchFromGitHub,
-  writableTmpDirAsHomeHook,
-
-  # build-system
-  hatchling,
-  uv-dynamic-versioning,
-
-  # dependencies
-  fastmcp-slim,
-  fastmcp-tasks,
-
-  # tests
-  dirty-equals,
-  fastapi,
-  inline-snapshot,
-  opentelemetry-sdk,
-  psutil,
-  pytest-asyncio,
-  pytest-examples,
-  pytest-timeout,
-  pytest-xdist,
-  pytestCheckHook,
-}:
-
-buildPythonPackage (finalAttrs: {
-  pname = "fastmcp";
-  version = "4.1.8";
-  pyproject = true;
-
-  src = fetchFromGitHub {
-    owner = "PrefectHQ";
-    repo = "fastmcp";
-    tag = "v${finalAttrs.version}";
-    hash = "sha256-KtPRZK92/D1x0hoVtnddrjXB8k3p28FgZtN55a35XeU=";
-  };
-
-  postPatch = ''
-    substituteInPlace pyproject.toml \
-      --replace-fail "timeout = 5" "timeout = 50"
-  '';
-
-  build-system = [
-    hatchling
-    uv-dynamic-versioning
-  ];
-
-  dependencies = [
-    fastmcp-slim
-  ]
-  ++ fastmcp-slim.optional-dependencies.client
-  ++ fastmcp-slim.optional-dependencies.server;
-
-  optional-dependencies = {
-    anthropic = fastmcp-slim.optional-dependencies.anthropic;
-    apps = fastmcp-slim.optional-dependencies.apps;
-    azure = fastmcp-slim.optional-dependencies.azure;
-    code-mode = fastmcp-slim.optional-dependencies.code-mode;
-    jev = fastmcp-slim.optional-dependencies.jev;
-    gemini = fastmcp-slim.optional-dependencies.gemini;
-    openai = fastmcp-slim.optional-dependencies.openai;
-    tasks = [ fastmcp-tasks ];
-  };
-
-  pythonImportsCheck = [ "fastmcp" ];
-
-  nativeCheckInputs = [
-    dirty-equals
-    fastapi
-    inline-snapshot
-    opentelemetry-sdk
-    psutil
-    pytest-asyncio
-    pytest-examples
-    pytest-timeout
-    pytest-xdist
-    pytestCheckHook
-    writableTmpDirAsHomeHook
-  ]
-  ++ finalAttrs.passthru.optional-dependencies.anthropic
-  ++ finalAttrs.passthru.optional-dependencies.apps
-  ++ finalAttrs.passthru.optional-dependencies.azure
-  ++ finalAttrs.passthru.optional-dependencies.code-mode
-  ++ finalAttrs.passthru.optional-dependencies.gemini
-  ++ finalAttrs.passthru.optional-dependencies.openai
-  ++ finalAttrs.passthru.optional-dependencies.tasks
-  ++ inline-snapshot.optional-dependencies.dirty-equals;
-
-  disabledTests = [
-    # Requires internet access
-    "test_github_api_schema_performance"
-
-    # Requires uv
-    "test_uv_transport"
-    "test_uv_transport_module"
-
-    # Requires prefab-ui (optional dependency)
-    # https://github.com/NixOS/nixpkgs/pull/510123 adds the prefab-ui package.
-    "test_doc_examples_quality"
-    "test_run_dev_apps_log_panel_propagation"
-    "test_run_dev_apps_with_host"
-
-    # AssertionError: assert 'INFO' == 'DEBUG'
-    "test_temporary_settings"
-
-    # Spawning servers from an MCP config file does not work in the sandbox
-    "test_run_mcp_config"
-    "test_single_server_config_include_tags_filtering"
-
-    # Subprocess-based multi-client tests fail in the sandbox
-    "test_canonical_multi_client_with_transforms"
-    "test_multi_client"
-    "test_server_starts_without_auth"
-    "test_stdio_advertises_list_changed_for_all_components"
-
-    # Unlike the rest of the module, these spawn a server that does a real
-    # `import fastmcp`, and `stdio_client` does not forward PYTHONPATH to it
-    "TestLogFile"
-
-    # Server startup is flaky when the suite runs with pytest-xdist
-    "test_unauthorized_access"
-
-    # Timing-sensitive and flaky
-    "test_medium_schema_performance"
-    "test_rate_limiting_recovery_over_time"
-    "test_rate_limiting_with_different_operations"
-    "test_timeout"
-  ]
-  ++ lib.optionals stdenv.hostPlatform.isAarch64 [
-    # floating point error
-    "test_index_retrieval[float32-quantization1-1-metric0-3]"
-  ];
-
-  disabledTestPaths = [
-    # Requires prefab-ui (optional dependency)
-    "tests/apps"
-    "tests/cli/test_apps_dev_server.py"
-    "tests/server/test_session_scope.py"
-    "tests/test_apps.py"
-    "tests/test_apps_prefab.py"
-    "tests/test_fastmcp_app.py"
-    # Our anthropic version is to new
-    "tests/client/sampling/handlers/test_anthropic_handler.py"
-    # asserts exact openai patch version
-    "tests/utilities/openapi/test_parser.py::TestOpenAPIParser::test_parse_every_openapi31_patch_version"
-  ];
-
-  __darwinAllowLocalNetworking = true;
-
-  meta = {
-    description = "Fast, Pythonic way to build MCP servers and clients";
-    changelog = "https://github.com/PrefectHQ/fastmcp/releases/tag/${finalAttrs.src.tag}";
-    homepage = "https://github.com/PrefectHQ/fastmcp";
-    license = lib.licenses.asl20;
-    maintainers = with lib.maintainers; [ GaetanLepage ];
-  };
-})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 6f5005c6fb04..845a10abb242 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -6150,13 +6150,13 @@ self: super: with self; {
     mcp = mcp_1;
   };
 
-  fastmcp-slim_4 = callPackage ../development/python-modules/fastmcp-slim_4 { };
+  fastmcp-slim_4 = callPackage ../development/python-modules/fastmcp-slim { };
 
   fastmcp-tasks = callPackage ../development/python-modules/fastmcp-tasks { };
 
   fastmcp_3 = callPackage ../development/python-modules/fastmcp/3.nix { };
 
-  fastmcp_4 = callPackage ../development/python-modules/fastmcp_4 { };
+  fastmcp_4 = callPackage ../development/python-modules/fastmcp { };
 
   fastmri = callPackage ../development/python-modules/fastmri { };
 
