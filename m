From: =?utf-8?q?Attila_Ol=C3=A1h?= <attila@dorn.haus>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] mcp-atlassian: init at 0.25.2
Date: Sun, 27 Sep 2026 18:36:04 +0000
Message-ID: <567590.patch.cc7ac4bef708@nixpkgs.nixlore.dev>
In-Reply-To: <567590@nixpkgs.nixlore.dev>
References: <567590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567590/commits/cc7ac4bef70869596d3e391e1d2eb42b77216218
X-GitHub-Login: attilaolah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260927183604.spXZT1Ut6g80keznCZujmngzB-f3LhwnyFjEVQx20Wc@z>

---
 pkgs/by-name/mc/mcp-atlassian/package.nix | 116 ++++++++++++++++++++++
 1 file changed, 116 insertions(+)
 create mode 100644 pkgs/by-name/mc/mcp-atlassian/package.nix

diff --git a/pkgs/by-name/mc/mcp-atlassian/package.nix b/pkgs/by-name/mc/mcp-atlassian/package.nix
new file mode 100644
index 000000000000..f95a951e28a3
--- /dev/null
+++ b/pkgs/by-name/mc/mcp-atlassian/package.nix
@@ -0,0 +1,116 @@
+{
+  fetchFromGitHub,
+  lib,
+  python3Packages,
+  versionCheckHook,
+  writableTmpDirAsHomeHook,
+}:
+let
+  pythonPackages = python3Packages.overrideScope (
+    final: prev: {
+      # mcp v2 breaks fastmcp-slim
+      # https://github.com/NixOS/nixpkgs/pull/563493
+      mcp = final.mcp_1;
+    }
+  );
+in
+pythonPackages.buildPythonApplication (finalAttrs: {
+  pname = "mcp-atlassian";
+  version = "0.25.2";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "sooperset";
+    repo = "mcp-atlassian";
+    tag = "v${finalAttrs.version}";
+    sha256 = "sha256-fhLcIQlX762h15gEUJPVtEeFRiLaqu15vIlHx7YoWNM=";
+  };
+
+  build-system = with pythonPackages; [
+    hatchling
+    uv-dynamic-versioning
+  ];
+
+  dependencies =
+    with pythonPackages;
+    [
+      anyio
+      atlassian-python-api
+      beautifulsoup4
+      cachetools
+      click
+      cryptography
+      fakeredis
+      fastmcp
+      httpx
+      keyring
+      markdown
+      markdown-to-confluence
+      markdownify
+      mcp
+      pydantic
+      pymdown-extensions
+      python-dateutil
+      python-dotenv
+      requests
+      starlette
+      thefuzz
+      trio
+      truststore
+      types-python-dateutil
+      unidecode
+      urllib3
+      uvicorn
+    ]
+    ++ requests.optional-dependencies.socks;
+
+  pythonRelaxDeps = [
+    "fakeredis" # nixpkgs version too new
+    "pymdown-extensions" # https://github.com/NixOS/nixpkgs/pull/571450
+  ];
+
+  # types-cachetools is obsolete for cachetools >=7.1.
+  pythonRemoveDeps = [ "types-cachetools" ];
+
+  nativeCheckInputs = with pythonPackages; [
+    jinja2
+    pypac
+    pytest-asyncio
+    pytestCheckHook
+    pyyaml
+    versionCheckHook
+    writableTmpDirAsHomeHook
+  ];
+
+  enabledTestPaths = [ "tests/unit" ];
+
+  disabledTests = [
+    # markdown-to-confluence >= 0.6.7 collapses soft line breaks and continuation
+    # indentation into a single space rather than three spaces.
+    "test_multiline_list_items_keep_inline_formatting"
+    # assert 405 == 421
+    "test_operator_credential_mode_refuses_foreign_host_and_origin[asyncio-ALLOW_GLOBAL_CRED_FALLBACK-sse]"
+    "test_operator_credential_mode_refuses_foreign_host_and_origin[asyncio-IGNORE_HEADER_AUTH-sse]"
+    # assert 405 == 403
+    "test_operator_credential_mode_refuses_foreign_origin_on_any_address[asyncio-sse]"
+  ];
+
+  disabledTestPaths = [
+    # Timing sensitive tests that often fail unless run in isolation.
+    "tests/unit/preprocessing/test_conversion_growth.py"
+    "tests/unit/preprocessing/test_linear_time.py"
+    # Invokes uv to manage a separate development environment.
+    "tests/unit/test_stdio_lifecycle.py"
+  ];
+
+  pythonImportsCheck = [ "mcp_atlassian" ];
+
+  meta = {
+    description = "MCP server for Atlassian products";
+    homepage = "https://github.com/sooperset/mcp-atlassian";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ attila ];
+    mainProgram = "mcp-atlassian";
+    sourceProvenance = [ lib.sourceTypes.fromSource ];
+  };
+})
