From: "Anthony Roussel" <anthony@roussel.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/9] python3Packages.gramps-object-query-language: init at 0.5.26
Date: Thu, 24 Sep 2026 10:48:24 +0000
Message-ID: <566475.patch.d1c3952d1327@nixpkgs.nixlore.dev>
In-Reply-To: <566475@nixpkgs.nixlore.dev>
References: <566475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566475/commits/d1c3952d1327f05677887dab0202f3c399b45592
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/dsblank/gramps-object-query-language
---
 .../gramps-object-query-language/default.nix  | 45 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  4 ++
 2 files changed, 49 insertions(+)
 create mode 100644 pkgs/development/python-modules/gramps-object-query-language/default.nix

diff --git a/pkgs/development/python-modules/gramps-object-query-language/default.nix b/pkgs/development/python-modules/gramps-object-query-language/default.nix
new file mode 100644
index 000000000000..1c2b7b2ffa42
--- /dev/null
+++ b/pkgs/development/python-modules/gramps-object-query-language/default.nix
@@ -0,0 +1,45 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  gramps,
+  pytestCheckHook,
+  setuptools,
+  writableTmpDirAsHomeHook,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "gramps-object-query-language";
+  version = "0.5.26";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "dsblank";
+    repo = "gramps-object-query-language";
+    tag = finalAttrs.version;
+    hash = "sha256-6kWS9beiPW3mg2RogZEbAyQLz//Yy8cFPRYykmr5qKU=";
+  };
+
+  build-system = [
+    setuptools
+  ];
+
+  dependencies = [
+    gramps
+  ];
+
+  nativeCheckInputs = [
+    pytestCheckHook
+    writableTmpDirAsHomeHook
+  ];
+
+  pythonImportsCheck = [ "gramps_object_query_language" ];
+
+  meta = {
+    description = "Gramps query language and compiler to SQL for gramps-web-api";
+    homepage = "https://github.com/dsblank/gramps-object-query-language";
+    changelog = "https://github.com/dsblank/gramps-object-query-language/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.agpl3Plus;
+    maintainers = with lib.maintainers; [ anthonyroussel ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 0e0093174303..c2261118a6bf 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -7440,6 +7440,10 @@ self: super: with self; {
 
   gramps-gedcom7 = callPackage ../development/python-modules/gramps-gedcom7 { };
 
+  gramps-object-query-language =
+    callPackage ../development/python-modules/gramps-object-query-language
+      { };
+
   grandalf = callPackage ../development/python-modules/grandalf { };
 
   grandstream-home-api = callPackage ../development/python-modules/grandstream-home-api { };
