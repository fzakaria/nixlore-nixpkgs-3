From: =?utf-8?q?Attila_Ol=C3=A1h?= <attila@dorn.haus>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python3Packages.ultralytics-platform: init at 0.2.28
Date: Fri, 01 Jan 2027 00:24:00 +0000
Message-ID: <609992.patch.b015588949ef@nixpkgs.nixlore.dev>
In-Reply-To: <609992@nixpkgs.nixlore.dev>
References: <609992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609992/commits/b015588949efc1c5ad852267b51ec83147b073fc
X-GitHub-Login: attilaolah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Antigravity (Gemini Neon)
---
 .../ultralytics-platform/default.nix          | 59 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 61 insertions(+)
 create mode 100644 pkgs/development/python-modules/ultralytics-platform/default.nix

diff --git a/pkgs/development/python-modules/ultralytics-platform/default.nix b/pkgs/development/python-modules/ultralytics-platform/default.nix
new file mode 100644
index 000000000000..2fd13106b7e5
--- /dev/null
+++ b/pkgs/development/python-modules/ultralytics-platform/default.nix
@@ -0,0 +1,59 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  pythonOlder,
+
+  # build-system
+  uv-build,
+
+  # dependencies
+  httpx2,
+
+  # tests
+  pytestCheckHook,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "ultralytics-platform";
+  version = "0.2.28";
+  pyproject = true;
+
+  disabled = pythonOlder "3.11";
+
+  src = fetchFromGitHub {
+    owner = "ultralytics";
+    repo = "sdk";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-gMvq8RQMCvPw7LP7M9/+8Q3cxt/AWsD9gmwIiPw/vcs=";
+  };
+
+  postPatch = ''
+    substituteInPlace sdk/python/pyproject.toml \
+      --replace-fail "uv_build>=0.12.3,<0.13" "uv_build"
+    pushd sdk/python
+  '';
+
+  build-system = [ uv-build ];
+
+  dependencies = [ httpx2 ];
+
+  pythonImportsCheck = [ "ultralytics_platform" ];
+
+  preCheck = ''
+    popd
+  '';
+
+  nativeCheckInputs = [ pytestCheckHook ];
+
+  __darwinAllowLocalNetworking = true;
+
+  meta = {
+    description = "Typed Python SDK for the Ultralytics Platform API";
+    homepage = "https://github.com/ultralytics/sdk";
+    changelog = "https://github.com/ultralytics/sdk/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.agpl3Only;
+    maintainers = with lib.maintainers; [ attila ];
+    mainProgram = "ul";
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 093585a6c842..60ef6df562a3 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -22519,6 +22519,8 @@ self: super: with self; {
 
   ultralytics = callPackage ../development/python-modules/ultralytics { };
 
+  ultralytics-platform = callPackage ../development/python-modules/ultralytics-platform { };
+
   ultralytics-thop = callPackage ../development/python-modules/ultralytics-thop { };
 
   umalqurra = callPackage ../development/python-modules/umalqurra { };
