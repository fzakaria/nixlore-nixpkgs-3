From: "Leo Vasanko" <git@vasanko.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python3Packages.fastapi-vue: init at 1.8.1
Date: Tue, 29 Dec 2026 02:55:42 +0000
Message-ID: <608785.patch.54ab3a3ab039@nixpkgs.nixlore.dev>
In-Reply-To: <608785@nixpkgs.nixlore.dev>
References: <608785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608785/commits/54ab3a3ab03970c48c6f1f6c96a0e46f227e2582
X-GitHub-Login: LeoVasanko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Kimi Code (Kimi k3.1-pro)
---
 .../python-modules/fastapi-vue/default.nix    | 63 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 65 insertions(+)
 create mode 100644 pkgs/development/python-modules/fastapi-vue/default.nix

diff --git a/pkgs/development/python-modules/fastapi-vue/default.nix b/pkgs/development/python-modules/fastapi-vue/default.nix
new file mode 100644
index 000000000000..d2cba7ddc39c
--- /dev/null
+++ b/pkgs/development/python-modules/fastapi-vue/default.nix
@@ -0,0 +1,63 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  pythonOlder,
+
+  # build-system
+  hatchling,
+  hatch-vcs,
+
+  # dependencies
+  blake3,
+  fastapi,
+  tracerite,
+  uvicorn,
+  zstandard,
+
+  # tests
+  msgspec,
+  pytestCheckHook,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "fastapi-vue";
+  version = "1.8.1";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "LeoVasanko";
+    repo = "fastapi-vue-setup";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-ekQTDiVwEygMX1Il4KmKZd/ieOpnlIc6Z2vvNWnleBo=";
+  };
+
+  sourceRoot = "${finalAttrs.src.name}/fastapi-vue";
+
+  build-system = [
+    hatchling
+    hatch-vcs
+  ];
+
+  dependencies = [
+    blake3
+    fastapi
+    tracerite
+    uvicorn
+    zstandard
+  ];
+
+  nativeCheckInputs = [
+    msgspec
+    pytestCheckHook
+  ];
+
+  pythonImportsCheck = [ "fastapi_vue" ];
+
+  meta = {
+    description = "Runtime support for projects created with fastapi-vue-setup";
+    homepage = "https://vasanko.com/coders/fullstack";
+    license = lib.licenses.publicDomain;
+    maintainers = with lib.maintainers; [ LeoVasanko ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 9d0d2e7f7884..15bc164f07d6 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -6098,6 +6098,8 @@ self: super: with self; {
 
   fastapi-versionizer = callPackage ../development/python-modules/fastapi-versionizer { };
 
+  fastapi-vue = callPackage ../development/python-modules/fastapi-vue { };
+
   fastavro = callPackage ../development/python-modules/fastavro { };
 
   fastbencode = callPackage ../development/python-modules/fastbencode { };
