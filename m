From: "Aman Verma" <code@averms.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pypyp: rename from pyp
Date: Fri, 25 Dec 2026 22:21:23 +0000
Message-ID: <607419.patch.3bb6445ab0cc@nixpkgs.nixlore.dev>
In-Reply-To: <607419@nixpkgs.nixlore.dev>
References: <607419@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607419/commits/3bb6445ab0cc580649e6248576710663ae77674d
X-GitHub-Login: averms
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

See #608011.

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/by-name/py/pyp/package.nix   | 61 -------------------------------
 pkgs/by-name/py/pypyp/package.nix | 61 +++++++++++++++++++++++++++++++
 pkgs/top-level/aliases.nix        |  1 +
 3 files changed, 62 insertions(+), 61 deletions(-)
 delete mode 100644 pkgs/by-name/py/pyp/package.nix
 create mode 100644 pkgs/by-name/py/pypyp/package.nix

diff --git a/pkgs/by-name/py/pyp/package.nix b/pkgs/by-name/py/pyp/package.nix
deleted file mode 100644
index 59d25253a9f6..000000000000
--- a/pkgs/by-name/py/pyp/package.nix
+++ /dev/null
@@ -1,61 +0,0 @@
-{
-  lib,
-  python3Packages,
-  fetchFromGitHub,
-  fetchpatch,
-
-  # tests
-  addBinToPathHook,
-  bc,
-  jq,
-  versionCheckHook,
-}:
-
-python3Packages.buildPythonApplication (finalAttrs: {
-  pname = "pyp";
-  version = "1.3.0";
-  pyproject = true;
-
-  src = fetchFromGitHub {
-    owner = "hauntsaninja";
-    repo = "pyp";
-    tag = "v${finalAttrs.version}";
-    hash = "sha256-u9yxjYNQrtYtFtUh5tTJ1mGmGB+Ry+FRupli8RzRu3c=";
-  };
-
-  patches = [
-    # Fix test_find_names on Python 3.14
-    (fetchpatch {
-      url = "https://github.com/hauntsaninja/pyp/commit/536464aad4752aac3d43d253139c7761bda076d3.patch";
-      hash = "sha256-TUXTkpBTrlns/ItLxTQvkssTEtbCwaAQMh5NfIjrTeE=";
-    })
-  ];
-
-  build-system = with python3Packages; [
-    flit-core
-  ];
-
-  nativeCheckInputs =
-    (with python3Packages; [
-      pytestCheckHook
-    ])
-    ++ [
-      addBinToPathHook
-      bc
-      jq
-      versionCheckHook
-    ];
-
-  pythonImportsCheck = [ "pyp" ];
-
-  meta = {
-    homepage = "https://github.com/hauntsaninja/pyp";
-    description = "Easily run Python at the shell";
-    changelog = "https://github.com/hauntsaninja/pyp/blob/v${finalAttrs.version}/CHANGELOG.md";
-    license = lib.licenses.mit;
-    mainProgram = "pyp";
-    maintainers = with lib.maintainers; [
-      rmcgibbo
-    ];
-  };
-})
diff --git a/pkgs/by-name/py/pypyp/package.nix b/pkgs/by-name/py/pypyp/package.nix
new file mode 100644
index 000000000000..3f85f4cdfc23
--- /dev/null
+++ b/pkgs/by-name/py/pypyp/package.nix
@@ -0,0 +1,61 @@
+{
+  lib,
+  python3Packages,
+  fetchFromGitHub,
+  fetchpatch,
+
+  # tests
+  addBinToPathHook,
+  bc,
+  jq,
+  versionCheckHook,
+}:
+
+python3Packages.buildPythonApplication (finalAttrs: {
+  pname = "pypyp";
+  version = "1.3.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "hauntsaninja";
+    repo = "pyp";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-u9yxjYNQrtYtFtUh5tTJ1mGmGB+Ry+FRupli8RzRu3c=";
+  };
+
+  patches = [
+    # Fix test_find_names on Python 3.14
+    (fetchpatch {
+      url = "https://github.com/hauntsaninja/pyp/commit/536464aad4752aac3d43d253139c7761bda076d3.patch";
+      hash = "sha256-TUXTkpBTrlns/ItLxTQvkssTEtbCwaAQMh5NfIjrTeE=";
+    })
+  ];
+
+  build-system = with python3Packages; [
+    flit-core
+  ];
+
+  nativeCheckInputs =
+    (with python3Packages; [
+      pytestCheckHook
+    ])
+    ++ [
+      addBinToPathHook
+      bc
+      jq
+      versionCheckHook
+    ];
+
+  pythonImportsCheck = [ "pyp" ];
+
+  meta = {
+    homepage = "https://github.com/hauntsaninja/pyp";
+    description = "Easily run Python at the shell";
+    changelog = "https://github.com/hauntsaninja/pyp/blob/v${finalAttrs.version}/CHANGELOG.md";
+    license = lib.licenses.mit;
+    mainProgram = "pyp";
+    maintainers = with lib.maintainers; [
+      rmcgibbo
+    ];
+  };
+})
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 66062bea27c6..898eae3e6759 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -2326,6 +2326,7 @@ mapAliases {
   pyload-ng = throw "'pyload-ng' has been removed due to vulnerabilities and being unmaintained"; # Added 2026-03-21
   pyo3-pack = throw "'pyo3-pack' has been renamed to/replaced by 'maturin'"; # Converted to throw 2025-10-27
   pyotherside = warnAlias "'pyotherside' has been renamed to 'libsForQt5.pyotherside'. A Qt6 build is available at 'qt6Packages.pyotherside'."; # Added 2026-03-27
+  pyp = pypyp; # Added 2026-12-27
   pypolicyd-spf = throw "'pypolicyd-spf' has been renamed to/replaced by 'spf-engine'"; # Converted to throw 2025-10-27
   python2 = throw "python2 has been removed; Python 2 is end-of-life. Use `python3` instead."; # Added 2026-05-03
   python2Full = throw "python2Full has been removed; Python 2 is end-of-life. Use `python3` instead."; # Added 2026-05-03
