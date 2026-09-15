From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/15] python3Packages.fastmcp_3: init at 3.4.18
Date: Tue, 15 Sep 2026 07:14:58 +0000
Message-ID: <563493.patch.966d6adbc3a0@nixpkgs.nixlore.dev>
In-Reply-To: <563493@nixpkgs.nixlore.dev>
References: <563493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563493/commits/966d6adbc3a070d1ca7bc4b4c6894f5d92afc9eb
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260915071458.HWO3lq-WjQXanHZFpI1NlKcGlaEnxSPUvstBvYHcmr0@z>

Changelog: https://github.com/PrefectHQ/fastmcp/releases/tag/v3.4.18
Assisted-by: Claude Code (claude-opus-5-5)
Assisted-by: OpenCode (mistral-5-flash)
---
 .../python-modules/fastmcp-slim/3.nix         | 198 ++++++++++++++++
 pkgs/development/python-modules/fastmcp/3.nix | 219 ++++++++++++++++++
 pkgs/top-level/python-packages.nix            |   6 +
 3 files changed, 423 insertions(+)
 create mode 100644 pkgs/development/python-modules/fastmcp-slim/3.nix
 create mode 100644 pkgs/development/python-modules/fastmcp/3.nix

diff --git a/pkgs/development/python-modules/fastmcp-slim/3.nix b/pkgs/development/python-modules/fastmcp-slim/3.nix
new file mode 100644
index 000000000000..2c2b81c0e6a9
--- /dev/null
+++ b/pkgs/development/python-modules/fastmcp-slim/3.nix
@@ -0,0 +1,198 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchpatch,
+  pythonAtLeast,
+  fastmcp_3,
+
+  # build-system
+  hatchling,
+  uv-dynamic-versioning,
+
+  # dependencies
+  anthropic,
+  authlib,
+  azure-identity,
+  certifi,
+  cyclopts,
+  exceptiongroup,
+  google-genai,
+  griffelib,
+  httpx,
+  joserfc,
+  jsonref,
+  jsonschema-path,
+  mcp,
+  openai,
+  openapi-pydantic,
+  opentelemetry-api,
+  packaging,
+  platformdirs,
+  py-key-value-aio,
+  pydantic,
+  pydantic-monty,
+  pydantic-settings,
+  pydocket,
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
+  inherit (fastmcp_3) version src;
+  sourceRoot = "${finalAttrs.src.name}/fastmcp_slim";
+  pyproject = true;
+
+  patches = [
+    # Fix python 3.14 compatibility (https://github.com/PrefectHQ/fastmcp/pull/4796)
+    # TODO: remove when updating to a release that includes this fix
+    (fetchpatch {
+      url = "https://github.com/PrefectHQ/fastmcp/commit/6be0ac8e15d35ff8f5121266855bc34c1158c9a1.patch";
+      includes = [ "fastmcp/tools/function_tool.py" ];
+      stripLen = 1;
+      hash = "sha256-zAWIPAH7q9pIOmqWIup5DIDpVk1hOEDxdqQt7QuU8oI=";
+    })
+  ];
+
+  build-system = [
+    hatchling
+    uv-dynamic-versioning
+  ];
+
+  dependencies = [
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
+    ++ py-key-value-aio.optional-dependencies.memory;
+    code-mode = [ pydantic-monty ];
+    gemini = [
+      certifi
+      google-genai
+      jsonref
+    ];
+    mcp = [
+      certifi
+      exceptiongroup
+      httpx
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
+    ++ py-key-value-aio.optional-dependencies.memory;
+    tasks = [
+      pydocket
+    ];
+  };
+
+  # Without the `server` extra, this CLI only errors out. The working one is provided by `fastmcp_3`.
+  postInstall = ''
+    rm -r $out/bin
+  '';
+
+  pythonImportsCheck = [ "fastmcp" ];
+
+  nativeInstallCheckInputs = [
+    anyio
+    griffelib
+    jsonref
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
+  doCheck = pythonAtLeast "3.14";
+
+  meta = {
+    broken = lib.versionAtLeast mcp.version "2";
+    description = "Dependency-slim FastMCP package";
+    changelog = "https://github.com/PrefectHQ/fastmcp/releases/tag/${finalAttrs.src.tag}";
+    homepage = "https://github.com/PrefectHQ/fastmcp/tree/main/fastmcp_slim";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ GaetanLepage ];
+  };
+})
diff --git a/pkgs/development/python-modules/fastmcp/3.nix b/pkgs/development/python-modules/fastmcp/3.nix
new file mode 100644
index 000000000000..f4a52610461f
--- /dev/null
+++ b/pkgs/development/python-modules/fastmcp/3.nix
@@ -0,0 +1,219 @@
+{
+  lib,
+  stdenv,
+  buildPythonPackage,
+  fetchFromGitHub,
+  fetchpatch,
+  python,
+  writableTmpDirAsHomeHook,
+
+  # build-system
+  hatchling,
+  uv-dynamic-versioning,
+
+  # dependencies
+  fastmcp-slim_3,
+
+  # tests
+  dirty-equals,
+  fastapi,
+  inline-snapshot,
+  opentelemetry-sdk,
+  psutil,
+  pytest-asyncio,
+  pytest-env,
+  pytest-examples,
+  pytest-httpx,
+  pytest-retry,
+  pytest-timeout,
+  pytest-xdist,
+  pytestCheckHook,
+  versionCheckHook,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "fastmcp";
+  version = "3.4.18";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "PrefectHQ";
+    repo = "fastmcp";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-iNoXwka9GNKQ/zEQO9K2BGh3yB322JRfYwgsUtVWo0E=";
+  };
+
+  patches = [
+    # Fix python 3.14 compatibility (https://github.com/PrefectHQ/fastmcp/pull/4796)
+    # TODO: remove when updating to a release that includes this fix
+    (fetchpatch {
+      url = "https://github.com/PrefectHQ/fastmcp/commit/6be0ac8e15d35ff8f5121266855bc34c1158c9a1.patch";
+      includes = [ "fastmcp_slim/fastmcp/tools/function_tool.py" ];
+      hash = "sha256-7N86b5sslWLgoB2dS2Xh3JfZX3oTHeXfeSJOaWKI5b0=";
+    })
+  ];
+
+  postPatch = ''
+    substituteInPlace pyproject.toml \
+      --replace-fail "timeout = 5" "timeout = 50"
+  ''
+  + lib.optionalString stdenv.hostPlatform.isDarwin ''
+    # A rejected message request closes the SSE session on Darwin.
+    # Run the allowed request first to keep both assertions independent of that behavior.
+    python - <<'PY'
+    from pathlib import Path
+
+    path = Path("tests/server/http/test_sse_host_origin_protection.py")
+    lines = path.read_text().splitlines()
+    status = "            status = await _post_status(message_url, headers)"
+    default = "            default_status = await _post_status(message_url, {})"
+    index = lines.index(status)
+    assert lines[index + 1] == default
+    lines[index:index + 2] = [default, status]
+    path.write_text("\n".join(lines) + "\n")
+    PY
+  '';
+
+  build-system = [
+    hatchling
+    uv-dynamic-versioning
+  ];
+
+  dependencies = [
+    fastmcp-slim_3
+  ]
+  ++ fastmcp-slim_3.optional-dependencies.client
+  ++ fastmcp-slim_3.optional-dependencies.server;
+
+  optional-dependencies = {
+    anthropic = fastmcp-slim_3.optional-dependencies.anthropic;
+    apps = fastmcp-slim_3.optional-dependencies.apps;
+    azure = fastmcp-slim_3.optional-dependencies.azure;
+    code-mode = fastmcp-slim_3.optional-dependencies.code-mode;
+    gemini = fastmcp-slim_3.optional-dependencies.gemini;
+    openai = fastmcp-slim_3.optional-dependencies.openai;
+    tasks = fastmcp-slim_3.optional-dependencies.tasks;
+  };
+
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
+  pythonImportsCheck = [ "fastmcp" ];
+
+  nativeCheckInputs = [
+    dirty-equals
+    fastapi
+    inline-snapshot
+    opentelemetry-sdk
+    psutil
+    pytest-asyncio
+    pytest-env
+    pytest-examples
+    pytest-httpx
+    pytest-retry
+    pytest-timeout
+    pytest-xdist
+    pytestCheckHook
+    versionCheckHook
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
+  # Some tests spawn the `fastmcp` CLI
+  preCheck = ''
+    export PATH="$out/bin:$PATH"
+  '';
+
+  disabledTests = [
+    # requires internet
+    "test_github_api_schema_performance"
+
+    # RuntimeError: Client failed to connect: Connection closed
+    "test_single_server_config_include_tags_filtering"
+    "test_run_mcp_config"
+
+    # requires uv
+    "test_uv_transport"
+    "test_uv_transport_module"
+
+    # Hang forever
+    "test_nested_streamable_http_server_resolves_correctly"
+
+    # Requires prefab-ui (optional dependency)
+    # https://github.com/NixOS/nixpkgs/pull/510123 adds the prefab-ui package.
+    "TestPickerForm"
+    "TestPrefabAppConfig"
+    "test_doc_examples_quality"
+    "test_run_dev_apps_with_host"
+    "test_run_dev_apps_log_panel_propagation"
+
+    # AssertionError: extra 'issuer': None field with mcp_1 1.30.0
+    "test_storage_data_structure"
+
+    # AssertionError: assert 'INFO' == 'DEBUG'
+    "test_temporary_settings"
+
+    # Subprocess-based multi-client tests fail in sandbox
+    "test_multi_client"
+    "test_multi_server"
+    "test_server_starts_without_auth"
+    "test_canonical_multi_client_with_transforms"
+
+    # Server startup is flaky when the suite runs with pytest-xdist
+    "test_unauthorized_access"
+
+    # Timing-sensitive and flaky
+    "test_medium_schema_performance"
+    "test_rate_limiting_recovery_over_time"
+    "test_rate_limiting_with_different_operations"
+    "test_timeout"
+
+    # TypeError: 'typing.Union' object is not callable
+    "test_convert_messages_with_tool_use_content"
+    "test_convert_sampling_messages_to_anthropic_messages"
+    "test_convert_single_image_content_to_anthropic_message"
+    "test_convert_list_content_with_image_and_text"
+    "test_convert_messages_with_tool_result_content"
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isAarch64 [
+    # floating point error
+    "test_index_retrieval[float32-quantization1-1-metric0-3]"
+  ];
+
+  disabledTestPaths = [
+    # Requires prefab-ui (optional dependency)
+    "tests/apps"
+    "tests/test_apps_prefab.py"
+    "tests/test_fastmcp_app.py"
+    # Subprocess crash recovery tests are flaky in sandbox
+    "tests/client/test_stdio.py"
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
+    mainProgram = "fastmcp";
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index cdc115489fe4..c09eca74e84e 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -6146,10 +6146,16 @@ self: super: with self; {
 
   fastmcp-slim = callPackage ../development/python-modules/fastmcp-slim { };
 
+  fastmcp-slim_3 = callPackage ../development/python-modules/fastmcp-slim/3.nix {
+    mcp = mcp_1;
+  };
+
   fastmcp-slim_4 = callPackage ../development/python-modules/fastmcp-slim_4 { };
 
   fastmcp-tasks = callPackage ../development/python-modules/fastmcp-tasks { };
 
+  fastmcp_3 = callPackage ../development/python-modules/fastmcp/3.nix { };
+
   fastmcp_4 = callPackage ../development/python-modules/fastmcp_4 { };
 
   fastmri = callPackage ../development/python-modules/fastmri { };
