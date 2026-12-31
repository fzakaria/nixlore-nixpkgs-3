From: "phanirithvij" <phanirithvij2000@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/14] python3Packages.atom-tools: init at 1.1.0
Date: Thu, 31 Dec 2026 09:48:52 +0000
Message-ID: <609763.patch.4e630f2afcda@nixpkgs.nixlore.dev>
In-Reply-To: <609763@nixpkgs.nixlore.dev>
References: <609763@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609763/commits/4e630f2afcdaf8d9e201382c27e3a0a7e054540a
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: phanirithvij <phanirithvij2000@gmail.com>
---
 .../python-modules/atom-tools/default.nix     | 60 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 62 insertions(+)
 create mode 100644 pkgs/development/python-modules/atom-tools/default.nix

diff --git a/pkgs/development/python-modules/atom-tools/default.nix b/pkgs/development/python-modules/atom-tools/default.nix
new file mode 100644
index 000000000000..4e4a9523d552
--- /dev/null
+++ b/pkgs/development/python-modules/atom-tools/default.nix
@@ -0,0 +1,60 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  setuptools,
+  cleo,
+  jmespath,
+  json-flatten,
+  rapidfuzz,
+  rich,
+  mcp,
+  openapi-spec-validator,
+  pytestCheckHook,
+  versionCheckHook,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "atom-tools";
+  version = "1.1.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "AppThreat";
+    repo = "atom-tools";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-pqRWZf3iMnTJDVskbt1d/whrFuGAGcfOWHY/LukkuGo=";
+  };
+
+  build-system = [ setuptools ];
+
+  dependencies = [
+    cleo
+    jmespath
+    json-flatten
+    rapidfuzz
+    rich
+  ];
+
+  optional-dependencies = {
+    mcp = [ mcp ];
+  };
+
+  nativeCheckInputs = [
+    openapi-spec-validator
+    pytestCheckHook
+    versionCheckHook
+  ]
+  ++ finalAttrs.passthru.optional-dependencies.mcp;
+
+  pythonImportsCheck = [ "atom_tools" ];
+
+  meta = {
+    description = "Collection of tools for post-processing AppThreat analysis ecosystem reports";
+    homepage = "https://github.com/AppThreat/atom-tools";
+    changelog = "https://github.com/AppThreat/atom-tools/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.mit;
+    teams = with lib.teams; [ ngi ];
+    mainProgram = "atom-tools";
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index a1c1a8ef3689..65edaf865849 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -1577,6 +1577,8 @@ self: super: with self; {
 
   atom = callPackage ../development/python-modules/atom { };
 
+  atom-tools = callPackage ../development/python-modules/atom-tools { };
+
   atomiclong = callPackage ../development/python-modules/atomiclong { };
 
   atomicwrites = callPackage ../development/python-modules/atomicwrites { };
