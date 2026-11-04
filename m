From: "Nima Kalantar" <nima.kalantar@focusrite.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] python3Packages.hassette-client: init at 0.70.0
Date: Wed, 04 Nov 2026 00:25:42 +0000
Message-ID: <582923.patch.0d5279376269@nixpkgs.nixlore.dev>
In-Reply-To: <582923@nixpkgs.nixlore.dev>
References: <582923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582923/commits/0d52793762697e16fc196aa8faad7ad40cc33176
X-GitHub-Login: nimakalantar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261104002542.p3vKGqAh6rq8EGkn5gsmbm6lMraDjZzPdDvGgekKEL0@z>

Assisted-by: pi (deepseek-v4.1-flash)
---
 .../hassette-client/default.nix               | 48 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 50 insertions(+)
 create mode 100644 pkgs/development/python-modules/hassette-client/default.nix

diff --git a/pkgs/development/python-modules/hassette-client/default.nix b/pkgs/development/python-modules/hassette-client/default.nix
new file mode 100644
index 000000000000..0bcb482e7cfc
--- /dev/null
+++ b/pkgs/development/python-modules/hassette-client/default.nix
@@ -0,0 +1,48 @@
+{
+  lib,
+  aiohttp,
+  buildPythonPackage,
+  fetchFromGitHub,
+  hassette-wire,
+  pydantic,
+  pytest-asyncio,
+  pytestCheckHook,
+  uv-build,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "hassette-client";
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
+    homepage = "https://github.com/NodeJSmith/hassette";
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
