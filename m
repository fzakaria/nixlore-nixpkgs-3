From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.respx2: init at 2.0.0
Date: Tue, 29 Dec 2026 17:58:42 +0000
Message-ID: <609042.patch.9e5becf6109e@nixpkgs.nixlore.dev>
In-Reply-To: <609042@nixpkgs.nixlore.dev>
References: <609042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609042/commits/9e5becf6109e85909b2fef73733f2fc2dbd8cbd2
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/respx2/default.nix         | 53 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 55 insertions(+)
 create mode 100644 pkgs/development/python-modules/respx2/default.nix

diff --git a/pkgs/development/python-modules/respx2/default.nix b/pkgs/development/python-modules/respx2/default.nix
new file mode 100644
index 000000000000..b79c05a5457d
--- /dev/null
+++ b/pkgs/development/python-modules/respx2/default.nix
@@ -0,0 +1,53 @@
+{
+  buildPythonPackage,
+  fetchFromGitHub,
+  flask,
+  httpcore2,
+  httpx2,
+  lib,
+  pytest-asyncio,
+  pytest-cov-stub,
+  pytestCheckHook,
+  setuptools,
+  starlette,
+  trio,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "respx2";
+  version = "2.0.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "ods";
+    repo = "respx2";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-0yMwpBl55ZmYs5UZpztsaZ9dBhlbbltTa5vHpDGy8HQ=";
+  };
+
+  build-system = [ setuptools ];
+
+  dependencies = [
+    httpcore2
+    httpx2
+  ];
+
+  pythonImportsCheck = [ "respx2" ];
+
+  nativeCheckInputs = [
+    flask
+    pytest-asyncio
+    pytest-cov-stub
+    pytestCheckHook
+    starlette
+    trio
+  ];
+
+  meta = {
+    changelog = "https://github.com/ods/respx2/blob/${finalAttrs.src.tag}/CHANGELOG.md";
+    description = "Utility for mocking out the Python HTTPX2 and HTTP Core libraries";
+    homepage = "https://github.com/ods/respx2";
+    license = lib.licenses.bsd3;
+    maintainers = [ lib.maintainers.dotlambda ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 5001b8069b8e..6572dcad86ab 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -18661,6 +18661,8 @@ self: super: with self; {
 
   respx = callPackage ../development/python-modules/respx { };
 
+  respx2 = callPackage ../development/python-modules/respx2 { };
+
   restfly = callPackage ../development/python-modules/restfly { };
 
   restrictedpython = callPackage ../development/python-modules/restrictedpython { };
