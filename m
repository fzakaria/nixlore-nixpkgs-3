From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cve-mcp-server: init at 0.2.0
Date: Wed, 30 Dec 2026 19:44:40 +0000
Message-ID: <609550.patch.7c1b4e322453@nixpkgs.nixlore.dev>
In-Reply-To: <609550@nixpkgs.nixlore.dev>
References: <609550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609550/commits/7c1b4e32245392ca5921aac8eed84c82fe4a464b
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

MCP server giving Claude security intelligence tools across multiple
sources

https://github.com/mukul975/cve-mcp-server
---
 pkgs/by-name/cv/cve-mcp-server/package.nix | 56 ++++++++++++++++++++++
 1 file changed, 56 insertions(+)
 create mode 100644 pkgs/by-name/cv/cve-mcp-server/package.nix

diff --git a/pkgs/by-name/cv/cve-mcp-server/package.nix b/pkgs/by-name/cv/cve-mcp-server/package.nix
new file mode 100644
index 000000000000..f0a87c7d1e07
--- /dev/null
+++ b/pkgs/by-name/cv/cve-mcp-server/package.nix
@@ -0,0 +1,56 @@
+{
+  lib,
+  python3Packages,
+  fetchFromGitHub,
+  nix-update-script,
+}:
+
+python3Packages.buildPythonApplication (finalAttrs: {
+  pname = "cve-mcp-server";
+  version = "0.2.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "mukul975";
+    repo = "cve-mcp-server";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-PoPSveI3bgsTVn2WS4LlSMBan3YZfsr1agUlEeFMrAo=";
+  };
+
+  build-system = with python3Packages; [ hatchling ];
+
+  dependencies = with python3Packages; [
+    aiosqlite
+    cvss
+    defusedxml
+    httpx
+    mcp
+    pydantic
+    pydantic-settings
+    python-dotenv
+  ];
+
+  nativeCheckInputs = with python3Packages; [
+    anyio
+    pytestCheckHook
+    pytest-asyncio
+    pytest-httpx
+    respx
+  ];
+
+  disabledTestPaths = [
+    # Tests require network access
+    "tests/test_tools.py"
+  ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "MCP server giving Claude security intelligence tools across multiple sources";
+    homepage = "https://github.com/mukul975/cve-mcp-server";
+    changelog = "https://github.com/mukul975/cve-mcp-server/blob/${finalAttrs.src.rev}/CHANGELOG.md";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ fab ];
+    mainProgram = "cve-mcp-server";
+  };
+})
