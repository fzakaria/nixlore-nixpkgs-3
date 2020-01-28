From: "Farkas, Arnold" <arnold.farkas@worldquant.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pythonPackages.pytest-memprof: init at 0.2.0
Date: Tue, 28 Jan 2020 09:47:11 +0000
Message-ID: <78683.patch.ff8c0737c399@nixpkgs.nixlore.dev>
In-Reply-To: <78683@nixpkgs.nixlore.dev>
References: <78683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78683/commits/ff8c0737c3990de3e409c60db8f69c5dd4bdfbc1
X-GitHub-Login: arnoldfarkas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pytest-memprof/default.nix | 20 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 22 insertions(+)
 create mode 100644 pkgs/development/python-modules/pytest-memprof/default.nix

diff --git a/pkgs/development/python-modules/pytest-memprof/default.nix b/pkgs/development/python-modules/pytest-memprof/default.nix
new file mode 100644
index 000000000000..c1d2f7111504
--- /dev/null
+++ b/pkgs/development/python-modules/pytest-memprof/default.nix
@@ -0,0 +1,20 @@
+{ lib, buildPythonPackage, fetchPypi, psutil, pytest }:
+
+buildPythonPackage rec {
+  pname = "pytest-memprof";
+  version = "0.2.0";
+  
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "c9bc9f1edf2ab90dcac4208412d397b19f5ed450f14e0dba8a8951be0606af67";
+  };
+   
+  propagatedBuildInputs = [ psutil pytest ];
+
+  meta = with lib; {
+    description = "Estimates memory consumption of test functions";
+    homepage = "https://sissource.ethz.ch/schmittu/pytest-memprof";
+    license = licenses.bsdOriginal;
+    maintainers = [ maintainers.arnoldfarkas ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index df480391e13d..6816c953e317 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -1222,6 +1222,8 @@ in {
 
   pytest-flask = callPackage ../development/python-modules/pytest-flask { };
 
+  pytest-memprof = callPackage ../development/python-modules/pytest-memprof { };
+
   pytest-mypy = callPackage ../development/python-modules/pytest-mypy { };
 
   pytest-ordering = callPackage ../development/python-modules/pytest-ordering { };
