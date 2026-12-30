From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/7] python3Packages.frostwork: init at 0.2.2
Date: Wed, 30 Dec 2026 08:09:14 +0000
Message-ID: <609331.patch.30848c3b1665@nixpkgs.nixlore.dev>
In-Reply-To: <609331@nixpkgs.nixlore.dev>
References: <609331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609331/commits/30848c3b166512b4fa26010d0f3ae815b6db2284
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261230080914.xR4mYu0UNoR8Z3fxvnfef_htXQMGSlZ_2v5vuXt3yxQ@z>

---
 .../python-modules/frostwork/default.nix      | 58 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 60 insertions(+)
 create mode 100644 pkgs/development/python-modules/frostwork/default.nix

diff --git a/pkgs/development/python-modules/frostwork/default.nix b/pkgs/development/python-modules/frostwork/default.nix
new file mode 100644
index 000000000000..018dc84df6f4
--- /dev/null
+++ b/pkgs/development/python-modules/frostwork/default.nix
@@ -0,0 +1,58 @@
+{
+  buildPythonPackage,
+  fetchFromGitHub,
+  lib,
+  pytestCheckHook,
+  rustPlatform,
+  typing-extensions,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "frostwork";
+  version = "0.2.2";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "scrapy";
+    repo = "frostwork";
+    tag = finalAttrs.version;
+    hash = "sha256-3MSNwwn9VJlGnPk9xKHuedblaDONOEdQ0GualN9Mz6Q=";
+  };
+
+  cargoDeps = rustPlatform.fetchCargoVendor {
+    inherit (finalAttrs) pname version src;
+    hash = "sha256-NmL0U9j5GMuRJdv9EFSSz6Ynlw1Al11YcB7WH8wVVco=";
+  };
+
+  nativeBuildInputs = [
+    rustPlatform.cargoSetupHook
+    rustPlatform.maturinBuildHook
+  ];
+
+  dependencies = [
+    typing-extensions
+  ];
+
+  pythonImportsCheck = [ "frostwork" ];
+
+  nativeCheckInputs = [
+    pytestCheckHook
+  ];
+
+  disabledTestPaths = [
+    # recursive dependency on parsel
+    "tests/test_migration.py"
+    "tests/test_composition.py"
+    # depends on unpackaged web_poet
+    "tests/test_python.py"
+    "tests/test_audit_context.py::test_scan_covers_every_public_field_modifier"
+  ];
+
+  meta = {
+    changelog = "https://github.com/scrapy/frostwork/blob/${finalAttrs.src.tag}/CHANGELOG.md";
+    description = "Streaming HTML parser: CSS/XPath selectors answered in one pass over the page, with no fallback";
+    homepage = "https://github.com/scrapy/frostwork";
+    license = lib.licenses.asl20;
+    maintainers = [ ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index fabd596a4f6b..d515d08a3a42 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -6736,6 +6736,8 @@ self: super: with self; {
 
   fronius-solarapi = callPackage ../development/python-modules/fronius-solarapi { };
 
+  frostwork = callPackage ../development/python-modules/frostwork { };
+
   frozendict = callPackage ../development/python-modules/frozendict { };
 
   frozenlist = callPackage ../development/python-modules/frozenlist { };
