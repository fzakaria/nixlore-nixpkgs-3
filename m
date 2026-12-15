From: "hensoko" <hensoko@gssws.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.bydhvs: init at 0.4.14
Date: Tue, 15 Dec 2026 20:27:14 +0000
Message-ID: <602940.patch.f3bbbf5d91b8@nixpkgs.nixlore.dev>
In-Reply-To: <602940@nixpkgs.nixlore.dev>
References: <602940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602940/commits/f3bbbf5d91b8072ae5a89d7115c3c98d536596a0
X-GitHub-Login: hensoko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/bydhvs/default.nix         | 53 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 55 insertions(+)
 create mode 100644 pkgs/development/python-modules/bydhvs/default.nix

diff --git a/pkgs/development/python-modules/bydhvs/default.nix b/pkgs/development/python-modules/bydhvs/default.nix
new file mode 100644
index 000000000000..51fe7abf2dd3
--- /dev/null
+++ b/pkgs/development/python-modules/bydhvs/default.nix
@@ -0,0 +1,53 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+
+  # build system
+  setuptools-scm,
+
+  # dependencies
+  crcmod,
+
+  # test dependencies
+  pytestCheckHook,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "bydhvs";
+  version = "0.4.14";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "bbr111";
+    repo = "python-bydhvs";
+    tag = finalAttrs.version;
+    hash = "sha256-0j2WrFpEtEfnCZyYoFupxNIIvEaboOXLnHLTQvlCCBU=";
+  };
+
+  build-system = [
+    setuptools-scm
+  ];
+
+  dependencies = [
+    crcmod
+  ];
+
+  nativeCheckInputs = [
+    pytestCheckHook
+  ];
+
+  pythonImportsCheck = [
+    "bydhvs"
+  ];
+
+  meta = {
+    description = "Library to communicate with byd hvs / hvm lvs battery systems";
+    homepage = "https://github.com/bbr111/python-bydhvs";
+    changelog = "https://github.com/bbr111/python-bydhvs/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [
+      hensoko
+    ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 02eb2203c948..9eeab366e186 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -2868,6 +2868,8 @@ self: super: with self; {
 
   bx-python = callPackage ../development/python-modules/bx-python { };
 
+  bydhvs = callPackage ../development/python-modules/bydhvs { };
+
   bytecode = callPackage ../development/python-modules/bytecode { };
 
   bytesize = toPythonModule (pkgs.libbytesize.override { python3Packages = self; });
