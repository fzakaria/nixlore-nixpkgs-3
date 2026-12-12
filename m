From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 097/100] python3Packages.opentype-sanitizer: rename from ots-python
Date: Sat, 12 Dec 2026 15:20:49 +0000
Message-ID: <601400.patch.9987b8d76fed@nixpkgs.nixlore.dev>
In-Reply-To: <601400@nixpkgs.nixlore.dev>
References: <601400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601400/commits/9987b8d76fed3438d3a2f6f59fd942ba7cfe6b8f
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261212152049.vVXOuNcAS0hcxcjJq-u_ytKVZ1nB4lBwHxfbcWlajz8@z>

---
 .../python-modules/fontbakery/default.nix     |  4 +-
 .../python-modules/gftools/default.nix        |  4 +-
 .../0001-use-packaged-ots.patch               | 34 +++++++++++++++
 .../opentype-sanitizer/default.nix            | 42 +++++++++++++++++++
 .../ots-python/0001-use-packaged-ots.patch    | 34 ---------------
 .../python-modules/ots-python/default.nix     | 42 -------------------
 pkgs/top-level/python-aliases.nix             |  1 +
 pkgs/top-level/python-packages.nix            |  6 ++-
 8 files changed, 85 insertions(+), 82 deletions(-)
 create mode 100644 pkgs/development/python-modules/opentype-sanitizer/0001-use-packaged-ots.patch
 create mode 100644 pkgs/development/python-modules/opentype-sanitizer/default.nix
 delete mode 100644 pkgs/development/python-modules/ots-python/0001-use-packaged-ots.patch
 delete mode 100644 pkgs/development/python-modules/ots-python/default.nix

diff --git a/pkgs/development/python-modules/fontbakery/default.nix b/pkgs/development/python-modules/fontbakery/default.nix
index 5ba5c7c180a0..f46b9c7e14e8 100644
--- a/pkgs/development/python-modules/fontbakery/default.nix
+++ b/pkgs/development/python-modules/fontbakery/default.nix
@@ -20,7 +20,7 @@
   lxml,
   munkres,
   opentypespec,
-  ots-python,
+  opentype-sanitizer,
   packaging,
   pip-api,
   protobuf,
@@ -88,7 +88,7 @@ buildPythonPackage (finalAttrs: {
     jinja2
     munkres
     opentypespec
-    ots-python
+    opentype-sanitizer
     packaging
     pip-api
     pyyaml
diff --git a/pkgs/development/python-modules/gftools/default.nix b/pkgs/development/python-modules/gftools/default.nix
index bf2f44a93caf..00c8d949b954 100644
--- a/pkgs/development/python-modules/gftools/default.nix
+++ b/pkgs/development/python-modules/gftools/default.nix
@@ -28,7 +28,7 @@
   networkx,
   ninja,
   opentype-feature-freezer,
-  ots-python,
+  opentype-sanitizer,
   packaging,
   paintcompiler,
   pillow,
@@ -144,7 +144,7 @@ buildPythonPackage rec {
     nanoemoji
     networkx
     ninja
-    ots-python
+    opentype-sanitizer
     packaging
     pillow
     protobuf
diff --git a/pkgs/development/python-modules/opentype-sanitizer/0001-use-packaged-ots.patch b/pkgs/development/python-modules/opentype-sanitizer/0001-use-packaged-ots.patch
new file mode 100644
index 000000000000..233e97d7b4b8
--- /dev/null
+++ b/pkgs/development/python-modules/opentype-sanitizer/0001-use-packaged-ots.patch
@@ -0,0 +1,34 @@
+From 6ba3b97253cf540fdf4b36672f290def72386096 Mon Sep 17 00:00:00 2001
+From: Dan Callaghan <djc@djc.id.au>
+Date: Sun, 23 Apr 2023 21:26:53 +1000
+Subject: [PATCH] use packaged ots
+
+
+diff --git a/setup.py b/setup.py
+index 6c3ccae..ca021da 100755
+--- a/setup.py
++++ b/setup.py
+@@ -248,7 +248,6 @@ def run(self):
+     platforms=["posix", "nt"],
+     package_dir={"": "src/python"},
+     packages=find_packages("src/python"),
+-    ext_modules=[ots_sanitize],
+     zip_safe=False,
+     cmdclass=cmdclass,
+     setup_requires=["setuptools_scm"],
+diff --git a/src/python/ots/__init__.py b/src/python/ots/__init__.py
+index 5fc1724..db9d21e 100644
+--- a/src/python/ots/__init__.py
++++ b/src/python/ots/__init__.py
+@@ -3,7 +3,7 @@
+ import sys
+ import os
+ 
+-OTS_SANITIZE = os.path.join(os.path.dirname(__file__), "ots-sanitize")
++OTS_SANITIZE = "@ots_sanitize@"
+ 
+ __all__ = ["sanitize", "OTSError", "CalledProcessError"]
+ 
+-- 
+2.38.4
+
diff --git a/pkgs/development/python-modules/opentype-sanitizer/default.nix b/pkgs/development/python-modules/opentype-sanitizer/default.nix
new file mode 100644
index 000000000000..da37b457f48e
--- /dev/null
+++ b/pkgs/development/python-modules/opentype-sanitizer/default.nix
@@ -0,0 +1,42 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchPypi,
+  replaceVars,
+  opentype-sanitizer,
+  setuptools-scm,
+  pytestCheckHook,
+}:
+
+buildPythonPackage rec {
+  pname = "opentype-sanitizer";
+  version = "9.1.0";
+  format = "setuptools";
+
+  src = fetchPypi {
+    pname = "opentype-sanitizer";
+    inherit version;
+    hash = "sha256-1Zdd+eRECimZl8L8CCkm7pCjN0TafSsc5i2Y6/oH88I=";
+  };
+
+  patches = [
+    # Invoke ots-sanitize from the opentype-sanitizer package instead of
+    # downloading precompiled binaries from the internet.
+    # (nixpkgs-specific, not upstreamable)
+    (replaceVars ./0001-use-packaged-ots.patch {
+      ots_sanitize = "${opentype-sanitizer}/bin/ots-sanitize";
+    })
+  ];
+
+  propagatedBuildInputs = [ opentype-sanitizer ];
+  nativeBuildInputs = [ setuptools-scm ];
+
+  nativeCheckInputs = [ pytestCheckHook ];
+
+  meta = {
+    description = "Python wrapper for ots (OpenType Sanitizer)";
+    homepage = "https://github.com/googlefonts/ots-python";
+    license = lib.licenses.bsd3;
+    maintainers = with lib.maintainers; [ danc86 ];
+  };
+}
diff --git a/pkgs/development/python-modules/ots-python/0001-use-packaged-ots.patch b/pkgs/development/python-modules/ots-python/0001-use-packaged-ots.patch
deleted file mode 100644
index 233e97d7b4b8..000000000000
--- a/pkgs/development/python-modules/ots-python/0001-use-packaged-ots.patch
+++ /dev/null
@@ -1,34 +0,0 @@
-From 6ba3b97253cf540fdf4b36672f290def72386096 Mon Sep 17 00:00:00 2001
-From: Dan Callaghan <djc@djc.id.au>
-Date: Sun, 23 Apr 2023 21:26:53 +1000
-Subject: [PATCH] use packaged ots
-
-
-diff --git a/setup.py b/setup.py
-index 6c3ccae..ca021da 100755
---- a/setup.py
-+++ b/setup.py
-@@ -248,7 +248,6 @@ def run(self):
-     platforms=["posix", "nt"],
-     package_dir={"": "src/python"},
-     packages=find_packages("src/python"),
--    ext_modules=[ots_sanitize],
-     zip_safe=False,
-     cmdclass=cmdclass,
-     setup_requires=["setuptools_scm"],
-diff --git a/src/python/ots/__init__.py b/src/python/ots/__init__.py
-index 5fc1724..db9d21e 100644
---- a/src/python/ots/__init__.py
-+++ b/src/python/ots/__init__.py
-@@ -3,7 +3,7 @@
- import sys
- import os
- 
--OTS_SANITIZE = os.path.join(os.path.dirname(__file__), "ots-sanitize")
-+OTS_SANITIZE = "@ots_sanitize@"
- 
- __all__ = ["sanitize", "OTSError", "CalledProcessError"]
- 
--- 
-2.38.4
-
diff --git a/pkgs/development/python-modules/ots-python/default.nix b/pkgs/development/python-modules/ots-python/default.nix
deleted file mode 100644
index 6171b5ed7d9b..000000000000
--- a/pkgs/development/python-modules/ots-python/default.nix
+++ /dev/null
@@ -1,42 +0,0 @@
-{
-  lib,
-  buildPythonPackage,
-  fetchPypi,
-  replaceVars,
-  opentype-sanitizer,
-  setuptools-scm,
-  pytestCheckHook,
-}:
-
-buildPythonPackage rec {
-  pname = "ots-python";
-  version = "9.1.0";
-  format = "setuptools";
-
-  src = fetchPypi {
-    pname = "opentype-sanitizer";
-    inherit version;
-    hash = "sha256-1Zdd+eRECimZl8L8CCkm7pCjN0TafSsc5i2Y6/oH88I=";
-  };
-
-  patches = [
-    # Invoke ots-sanitize from the opentype-sanitizer package instead of
-    # downloading precompiled binaries from the internet.
-    # (nixpkgs-specific, not upstreamable)
-    (replaceVars ./0001-use-packaged-ots.patch {
-      ots_sanitize = "${opentype-sanitizer}/bin/ots-sanitize";
-    })
-  ];
-
-  propagatedBuildInputs = [ opentype-sanitizer ];
-  nativeBuildInputs = [ setuptools-scm ];
-
-  nativeCheckInputs = [ pytestCheckHook ];
-
-  meta = {
-    description = "Python wrapper for ots (OpenType Sanitizer)";
-    homepage = "https://github.com/googlefonts/ots-python";
-    license = lib.licenses.bsd3;
-    maintainers = with lib.maintainers; [ danc86 ];
-  };
-}
diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
index 8451cf344342..4b2cb7408953 100644
--- a/pkgs/top-level/python-aliases.nix
+++ b/pkgs/top-level/python-aliases.nix
@@ -529,6 +529,7 @@ mapAliases {
   orderedset = throw "orderedset has been removed because it has been marked as broken since at least November 2024."; # Added 2025-10-04
   orm = throw "orm has been removed as it is unmaintained"; # added 2025-08-27
   otr = warnAlias "otr has been renamed to python3-otr" python3-otr; # Added 2026-07-26
+  ots-python = opentype-sanitizer; # added 2026-12-15
   paho-mqtt_1 = throw "'paho-mqtt_1' has been removed, as it was unused"; # Added 2026-11-19
   paho-mqtt_2 = throw "'paho-mqtt_2' has been renamed to/replaced by 'paho-mqtt'"; # Converted to throw 2025-10-29
   pam = throw "'pam' has been renamed to/replaced by 'python-pam'"; # Converted to throw 2025-10-29
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index d130aad5b79c..b4765dc10f0a 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -13209,6 +13209,10 @@ self: super: with self; {
 
   opentype-feature-freezer = callPackage ../development/python-modules/opentype-feature-freezer { };
 
+  opentype-sanitizer = callPackage ../development/python-modules/opentype-sanitizer {
+    inherit (pkgs) opentype-sanitizer;
+  };
+
   opentypespec = callPackage ../development/python-modules/opentypespec { };
 
   openusd = callPackage ../development/python-modules/openusd { alembic = pkgs.alembic; };
@@ -13375,8 +13379,6 @@ self: super: with self; {
 
   otpauth = callPackage ../development/python-modules/otpauth { };
 
-  ots-python = callPackage ../development/python-modules/ots-python { };
-
   otter-grader = callPackage ../development/python-modules/otter-grader { };
 
   otxv2 = callPackage ../development/python-modules/otxv2 { };
