From: "Alex Epelde" <alex@epelde.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python3Packages.lrcalc: rename from lrcalc-python, make pythonMetadataCheckHook pass
Date: Fri, 25 Dec 2026 20:31:50 +0000
Message-ID: <607369.patch.993ee9f22ce5@nixpkgs.nixlore.dev>
In-Reply-To: <607369@nixpkgs.nixlore.dev>
References: <607369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607369/commits/993ee9f22ce544bca1438b446c8ac21c8f57a5bb
X-GitHub-Login: alejo7797
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sa/sage/sagelib.nix              |  6 ++--
 .../python-modules/lrcalc-python/default.nix  | 36 -------------------
 .../python-modules/lrcalc/default.nix         | 36 +++++++++++++++++++
 pkgs/top-level/python-aliases.nix             |  1 +
 pkgs/top-level/python-packages.nix            |  4 ++-
 5 files changed, 42 insertions(+), 41 deletions(-)
 delete mode 100644 pkgs/development/python-modules/lrcalc-python/default.nix
 create mode 100644 pkgs/development/python-modules/lrcalc/default.nix

diff --git a/pkgs/by-name/sa/sage/sagelib.nix b/pkgs/by-name/sa/sage/sagelib.nix
index 5777a379e421..c2c58cba67a8 100644
--- a/pkgs/by-name/sa/sage/sagelib.nix
+++ b/pkgs/by-name/sa/sage/sagelib.nix
@@ -33,7 +33,6 @@
   libmpc,
   linbox,
   lisp-compiler,
-  lrcalc,
   m4ri,
   m4rie,
   mpfi,
@@ -60,7 +59,7 @@
   ipywidgets,
   jupyter-client,
   jupyter-core,
-  lrcalc-python,
+  lrcalc,
   matplotlib,
   memory-allocator,
   meson-python,
@@ -147,7 +146,6 @@ buildPythonPackage rec {
     libmpc
     linbox
     lisp-compiler
-    lrcalc
     m4ri
     m4rie
     mpfi
@@ -176,7 +174,7 @@ buildPythonPackage rec {
     ipywidgets
     jupyter-client
     jupyter-core
-    lrcalc-python
+    lrcalc
     matplotlib
     memory-allocator
     mpmath
diff --git a/pkgs/development/python-modules/lrcalc-python/default.nix b/pkgs/development/python-modules/lrcalc-python/default.nix
deleted file mode 100644
index 73a0a68082b9..000000000000
--- a/pkgs/development/python-modules/lrcalc-python/default.nix
+++ /dev/null
@@ -1,36 +0,0 @@
-{
-  lib,
-  fetchPypi,
-  buildPythonPackage,
-  cython,
-  pkg-config,
-  lrcalc,
-}:
-
-buildPythonPackage rec {
-  pname = "lrcalc-python";
-  version = "2.1";
-  format = "setuptools";
-
-  src = fetchPypi {
-    inherit version;
-    pname = "lrcalc";
-    hash = "sha256-46BQmu2kh7QSs5GlLoF8o2tcBjqDBeCf1U1TJZ3Wqqk=";
-  };
-
-  nativeBuildInputs = [
-    cython
-    pkg-config
-  ];
-
-  buildInputs = [ lrcalc ];
-
-  pythonImportsCheck = [ "lrcalc" ];
-
-  meta = {
-    description = "Littlewood-Richardson Calculator bindings";
-    homepage = "https://sites.math.rutgers.edu/~asbuch/lrcalc/";
-    teams = [ lib.teams.sage ];
-    license = lib.licenses.gpl3;
-  };
-}
diff --git a/pkgs/development/python-modules/lrcalc/default.nix b/pkgs/development/python-modules/lrcalc/default.nix
new file mode 100644
index 000000000000..9c916f3994ad
--- /dev/null
+++ b/pkgs/development/python-modules/lrcalc/default.nix
@@ -0,0 +1,36 @@
+{
+  lib,
+  fetchPypi,
+  buildPythonPackage,
+  cython,
+  pkg-config,
+  lrcalc,
+}:
+
+buildPythonPackage rec {
+  pname = "lrcalc";
+  version = "2.1";
+  format = "setuptools";
+
+  src = fetchPypi {
+    inherit version;
+    pname = "lrcalc";
+    hash = "sha256-46BQmu2kh7QSs5GlLoF8o2tcBjqDBeCf1U1TJZ3Wqqk=";
+  };
+
+  nativeBuildInputs = [
+    cython
+    pkg-config
+  ];
+
+  buildInputs = [ lrcalc ];
+
+  pythonImportsCheck = [ "lrcalc" ];
+
+  meta = {
+    description = "Littlewood-Richardson Calculator bindings";
+    homepage = "https://sites.math.rutgers.edu/~asbuch/lrcalc/";
+    teams = [ lib.teams.sage ];
+    license = lib.licenses.gpl3;
+  };
+}
diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
index 10997c983be5..260c6850c7b8 100644
--- a/pkgs/top-level/python-aliases.nix
+++ b/pkgs/top-level/python-aliases.nix
@@ -436,6 +436,7 @@ mapAliases {
   lmcloud = throw "'lmcloud' has been renamed to/replaced by 'pylamarzocco'"; # Converted to throw 2025-10-29
   logilab_common = throw "'logilab_common' has been renamed to/replaced by 'logilab-common'"; # Converted to throw 2025-10-29
   loo-py = throw "'loo-py' has been renamed to/replaced by 'loopy'"; # Converted to throw 2025-10-29
+  lrcalc-python = warnAlias "'lrcalc-python' has been renamed to 'lrcalc'" lrcalc; # Added 2026-12-26
   lsprotocol_2025 = lsprotocol; # added 2026-01-05
   lxml-stubs = throw "'lxml-stubs' has been removed as it was broken and unmaintained upstream. Consider using 'types-lxml' instead."; # Converted to throw 2025-11-07
   lzstring = throw "'lzstring' has been removed as it was unmaintained upstream"; # Added 2025-11-22
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 00cf4bbc65b3..d1c43a826251 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -10606,7 +10606,9 @@ self: super: with self; {
 
   lpips = callPackage ../development/python-modules/lpips { };
 
-  lrcalc-python = callPackage ../development/python-modules/lrcalc-python { };
+  lrcalc = callPackage ../development/python-modules/lrcalc {
+    inherit (pkgs) lrcalc;
+  };
 
   lrclibapi = callPackage ../development/python-modules/lrclibapi { };
 
