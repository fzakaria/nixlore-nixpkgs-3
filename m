From: =?utf-8?q?J=C3=B6rg_Thalheim?= <joerg@thalheim.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/7] mypy: make it usuable as a library
Date: Thu, 24 May 2018 23:32:10 +0000
Message-ID: <41061.patch.b76177a625e5@nixpkgs.nixlore.dev>
In-Reply-To: <41061@nixpkgs.nixlore.dev>
References: <41061@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41061/commits/b76177a625e589bd44df28a5fef4cc5a58f10326
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/mypy/default.nix           | 25 +++++++++++++++++++
 pkgs/development/tools/mypy/default.nix       | 23 -----------------
 pkgs/top-level/all-packages.nix               |  2 +-
 pkgs/top-level/python-packages.nix            |  2 ++
 4 files changed, 28 insertions(+), 24 deletions(-)
 create mode 100644 pkgs/development/python-modules/mypy/default.nix
 delete mode 100644 pkgs/development/tools/mypy/default.nix

diff --git a/pkgs/development/python-modules/mypy/default.nix b/pkgs/development/python-modules/mypy/default.nix
new file mode 100644
index 000000000000..5ce05b7938f5
--- /dev/null
+++ b/pkgs/development/python-modules/mypy/default.nix
@@ -0,0 +1,25 @@
+{ stdenv, fetchPypi, buildPythonPackage, lxml, typed-ast, psutil, isPy3k }:
+
+buildPythonPackage rec {
+  pname = "mypy";
+  version = "0.600";
+
+  # Tests not included in pip package.
+  doCheck = false;
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "1pd3kkz435wlvi9fwqbi3xag5zs59jcjqi6c9gzdjdn23friq9dw";
+  };
+
+  disabled = !isPy3k;
+
+  propagatedBuildInputs = [ lxml typed-ast psutil ];
+
+  meta = with stdenv.lib; {
+    description = "Optional static typing for Python";
+    homepage    = "http://www.mypy-lang.org";
+    license     = licenses.mit;
+    maintainers = with maintainers; [ martingms lnl7 ];
+  };
+}
diff --git a/pkgs/development/tools/mypy/default.nix b/pkgs/development/tools/mypy/default.nix
deleted file mode 100644
index d021f994e491..000000000000
--- a/pkgs/development/tools/mypy/default.nix
+++ /dev/null
@@ -1,23 +0,0 @@
-{ stdenv, fetchPypi, buildPythonApplication, lxml, typed-ast, psutil }:
-
-buildPythonApplication rec {
-  pname = "mypy";
-  version = "0.600";
-
-  # Tests not included in pip package.
-  doCheck = false;
-
-  src = fetchPypi {
-    inherit pname version;
-    sha256 = "1pd3kkz435wlvi9fwqbi3xag5zs59jcjqi6c9gzdjdn23friq9dw";
-  };
-
-  propagatedBuildInputs = [ lxml typed-ast psutil ];
-
-  meta = with stdenv.lib; {
-    description = "Optional static typing for Python";
-    homepage    = "http://www.mypy-lang.org";
-    license     = licenses.mit;
-    maintainers = with maintainers; [ martingms lnl7 ];
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 2f729c0942fb..2791e379e8a8 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -8492,7 +8492,7 @@ with pkgs;
 
   grabserial = callPackage ../development/tools/grabserial { };
 
-  mypy = python3Packages.callPackage ../development/tools/mypy { };
+  mypy = python3Packages.mypy;
 
   ### DEVELOPMENT / LIBRARIES
 
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 739c40b2d630..27195dc68696 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -8088,6 +8088,8 @@ in {
 
   mysqlclient = callPackage ../development/python-modules/mysqlclient { };
 
+  mypy = callPackage ../development/python-modules/mypy { };
+
   mwclient = buildPythonPackage rec {
     version = "0.8.3";
     pname = "mwclient";
