From: "kraftnix" <kraftnix@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] deezer-python-gql: init at 0.25.1
Date: Sun, 20 Dec 2026 07:33:23 +0000
Message-ID: <604964.patch.90b1373c3ec8@nixpkgs.nixlore.dev>
In-Reply-To: <604964@nixpkgs.nixlore.dev>
References: <604964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604964/commits/90b1373c3ec88bca2505fd23c9968b44a0b09c04
X-GitHub-Login: kraftnix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../deezer-python-gql/default.nix             | 71 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 73 insertions(+)
 create mode 100644 pkgs/development/python-modules/deezer-python-gql/default.nix

diff --git a/pkgs/development/python-modules/deezer-python-gql/default.nix b/pkgs/development/python-modules/deezer-python-gql/default.nix
new file mode 100644
index 000000000000..379fafd54376
--- /dev/null
+++ b/pkgs/development/python-modules/deezer-python-gql/default.nix
@@ -0,0 +1,71 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  pyprojectVersionPatchHook,
+  setuptools,
+  aiohttp,
+  pydantic,
+  yarl,
+  codespell,
+  mypy,
+  pre-commit,
+  pre-commit-hooks,
+  pytest,
+  pytest-asyncio,
+  pytest-cov,
+  ruff,
+  nix-update-script,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "deezer-python-gql";
+  version = "0.25.1";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "music-assistant";
+    repo = "deezer-python-gql";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-D0F6mXoL4xjEUOoyo0BNecnfmJt+QNFadFSks0f5apE=";
+  };
+
+  build-system = [
+    setuptools
+  ];
+
+  dependencies = [
+    aiohttp
+    pydantic
+    yarl
+  ];
+
+  optional-dependencies = {
+    test = [
+      codespell
+      mypy
+      pre-commit
+      pre-commit-hooks
+      pytest
+      pytest-asyncio
+      pytest-cov
+      ruff
+    ];
+  };
+
+  pythonImportsCheck = [
+    "deezer_python_gql"
+  ];
+
+  nativeBuildInputs = [ pyprojectVersionPatchHook ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Unofficial python library for the Deezer GraphQL based API";
+    homepage = "https://github.com/music-assistant/deezer-python-gql";
+    changelog = "https://github.com/music-assistant/deezer-python-gql/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ kraftnix ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 0700e08fcf22..34f7314d4e61 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -4350,6 +4350,8 @@ self: super: with self; {
 
   deezer-python = callPackage ../development/python-modules/deezer-python { };
 
+  deezer-python-gql = callPackage ../development/python-modules/deezer-python-gql { };
+
   defang = callPackage ../development/python-modules/defang { };
 
   defcon = callPackage ../development/python-modules/defcon { };
