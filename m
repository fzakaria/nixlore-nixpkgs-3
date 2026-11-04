From: "Nima Kalantar" <nima.kalantar@focusrite.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] python3Packages.hassette-client: init at 0.70.0
Date: Wed, 04 Nov 2026 00:25:42 +0000
Message-ID: <582923.patch.b63895a6983c@nixpkgs.nixlore.dev>
In-Reply-To: <582923@nixpkgs.nixlore.dev>
References: <582923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582923/commits/b63895a6983c3016faa9ca79e5903636520a05d6
X-GitHub-Login: nimakalantar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: pi (deepseek-v4.1-flash)
---
 .../hassette-client/default.nix               | 42 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 44 insertions(+)
 create mode 100644 pkgs/development/python-modules/hassette-client/default.nix

diff --git a/pkgs/development/python-modules/hassette-client/default.nix b/pkgs/development/python-modules/hassette-client/default.nix
new file mode 100644
index 000000000000..d71b84dccb45
--- /dev/null
+++ b/pkgs/development/python-modules/hassette-client/default.nix
@@ -0,0 +1,42 @@
+{
+  lib,
+  aiohttp,
+  buildPythonPackage,
+  hassette,
+  hassette-wire,
+  pydantic,
+  pytest-asyncio,
+  pytestCheckHook,
+  uv-build,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "hassette-client";
+  inherit (hassette) version src;
+  pyproject = true;
+
+  sourceRoot = "${finalAttrs.src.name}/client";
+
+  build-system = [ uv-build ];
+
+  dependencies = [
+    aiohttp
+    hassette-wire
+    pydantic
+  ];
+
+  nativeCheckInputs = [
+    pytest-asyncio
+    pytestCheckHook
+  ];
+
+  pythonImportsCheck = [ "hassette_client" ];
+
+  meta = {
+    description = "Client for the hassette web API";
+    homepage = "https://github.com/NodeJSmith/hassette/tree/main/client";
+    changelog = "https://github.com/NodeJSmith/hassette/blob/v${finalAttrs.version}/CHANGELOG.md";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ nimakalantar ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 530a237380c6..4afdb58eec49 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -7601,6 +7601,8 @@ self: super: with self; {
 
   hass-splunk = callPackage ../development/python-modules/hass-splunk { };
 
+  hassette-client = callPackage ../development/python-modules/hassette-client { };
+
   hassette-wire = callPackage ../development/python-modules/hassette-wire { };
 
   hassil = callPackage ../development/python-modules/hassil { };
