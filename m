From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 36/45] cve-mcp-server: init at 0.2.0
Date: Sat, 08 Aug 2026 19:58:45 +0000
Message-ID: <550583.patch.23db5212a33a@nixpkgs.nixlore.dev>
In-Reply-To: <550583@nixpkgs.nixlore.dev>
References: <550583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550583/commits/23db5212a33a00f03c7a65901f256eb9c36a412c
X-GitHub-Login: ninelore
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
index 000000000000..83f0a19a063c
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
+    mcp_1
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
+    mainProgram = "cve-mcp";
+  };
+})
