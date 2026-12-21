From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/8] python3Packages.kicad-mcp-pro: init at 4.33.1
Date: Mon, 21 Dec 2026 22:05:20 +0000
Message-ID: <605735.patch.49aeaa1ca8c2@nixpkgs.nixlore.dev>
In-Reply-To: <605735@nixpkgs.nixlore.dev>
References: <605735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605735/commits/49aeaa1ca8c26fe663ee88954d85fbed1852ad56
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261221220520.EkoPEt651QwtY1FZK6G48wCO4Yr-DgGR2xJKKas5E9I@z>

Co-Authored-By: Claude Opus 5 <noreply@anthropic.com>
---
 .../python-modules/kicad-mcp-pro/default.nix  | 103 ++++++++++++++++++
 pkgs/top-level/python-packages.nix            |   2 +
 2 files changed, 105 insertions(+)
 create mode 100644 pkgs/development/python-modules/kicad-mcp-pro/default.nix

diff --git a/pkgs/development/python-modules/kicad-mcp-pro/default.nix b/pkgs/development/python-modules/kicad-mcp-pro/default.nix
new file mode 100644
index 000000000000..6c9f9d9b0ea5
--- /dev/null
+++ b/pkgs/development/python-modules/kicad-mcp-pro/default.nix
@@ -0,0 +1,103 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchPypi,
+  hatchling,
+  anyio,
+  authlib,
+  cryptography,
+  defusedxml,
+  idna,
+  jsonschema,
+  kicad-python,
+  kicad-sch-api,
+  mcp,
+  opentelemetry-exporter-otlp,
+  opentelemetry-sdk,
+  packaging,
+  pillow,
+  pydantic,
+  pydantic-settings,
+  pyjwt,
+  python-dotenv,
+  resvg-py,
+  rich,
+  sexpdata,
+  starlette,
+  structlog,
+  typer,
+  urllib3,
+  websockets,
+  versionCheckHook,
+}:
+buildPythonPackage (finalAttrs: {
+  pname = "kicad-mcp-pro";
+  version = "4.33.1";
+  pyproject = true;
+
+  # The sdist holds just the package source, with no test suite, unlike the
+  # tagged repository.
+  src = fetchPypi {
+    pname = "kicad_mcp_pro";
+    inherit (finalAttrs) version;
+    hash = "sha256-bDgn0RwkqU4tWrLZdr4UBSENOB4L5iXulf/kXpy8kKY=";
+  };
+
+  build-system = [ hatchling ];
+
+  dependencies = [
+    anyio
+    authlib
+    cryptography
+    defusedxml
+    idna
+    jsonschema
+    kicad-python
+    kicad-sch-api
+    mcp
+    opentelemetry-exporter-otlp
+    opentelemetry-sdk
+    packaging
+    pillow
+    pydantic
+    pydantic-settings
+    pyjwt
+    python-dotenv
+    resvg-py
+    rich
+    sexpdata
+    starlette
+    structlog
+    typer
+    urllib3
+    websockets
+  ];
+
+  # Upstream's floors are above the versions nixpkgs carries, but it only uses
+  # opentelemetry's exporter, metrics and trace APIs and urllib3's connection
+  # pools, both stable well before those releases - hence the import checks
+  # below.
+  pythonRelaxDeps = [
+    "opentelemetry-exporter-otlp"
+    "opentelemetry-sdk"
+    "urllib3"
+  ];
+
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  versionCheckProgramArg = "--version";
+
+  pythonImportsCheck = [
+    "kicad_mcp"
+    "kicad_mcp.cli_lifecycle"
+    "kicad_mcp.utils.telemetry"
+  ];
+
+  meta = {
+    description = "MCP server for KiCad schematic, PCB, validation and manufacturing workflows";
+    homepage = "https://github.com/oaslananka/kicad-mcp-pro";
+    changelog = "https://github.com/oaslananka/kicad-mcp-pro/blob/main/CHANGELOG.md";
+    license = lib.licenses.agpl3Only;
+    mainProgram = "kicad-mcp-pro";
+    maintainers = with lib.maintainers; [ doronbehar ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index cd3383bdf648..21fec87f0f3b 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -9432,6 +9432,8 @@ self: super: with self; {
 
   kicad = toPythonModule (pkgs.kicad.override { python3 = python; }).src;
 
+  kicad-mcp-pro = callPackage ../development/python-modules/kicad-mcp-pro { };
+
   kicad-python = callPackage ../development/python-modules/kicad-python { };
 
   kicad-sch-api = callPackage ../development/python-modules/kicad-sch-api {
