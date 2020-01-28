From: "Farkas, Arnold" <arnold.farkas@worldquant.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pythonPackages.thriftpy2: init at 0.4.10
Date: Tue, 28 Jan 2020 10:01:11 +0000
Message-ID: <78699.patch.c6da5e8a0720@nixpkgs.nixlore.dev>
In-Reply-To: <78699@nixpkgs.nixlore.dev>
References: <78699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78699/commits/c6da5e8a0720ecdac6fe6e3bd656f12025951fb9
X-GitHub-Login: arnoldfarkas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/thriftpy2/default.nix      | 22 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 24 insertions(+)
 create mode 100755 pkgs/development/python-modules/thriftpy2/default.nix

diff --git a/pkgs/development/python-modules/thriftpy2/default.nix b/pkgs/development/python-modules/thriftpy2/default.nix
new file mode 100755
index 000000000000..923bc60c836b
--- /dev/null
+++ b/pkgs/development/python-modules/thriftpy2/default.nix
@@ -0,0 +1,22 @@
+{ lib, buildPythonPackage, fetchPypi, ply, tornado }:
+
+buildPythonPackage rec {
+  pname = "thriftpy2";
+  version = "0.4.10";
+  
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "0bd98580bdb1d1184338e5f105b685f55f3fd60e6335c72d9bb7634ed284cc57";
+  };
+  
+  propagatedBuildInputs = [ ply ];
+  
+  checkInputs = [ tornado ];
+    
+  meta = with lib; {
+    description = "Pure python implementation of Apache Thrift";
+    homepage = "https://thriftpy2.readthedocs.io/";
+    license = licenses.mit;
+    maintainers = [ maintainers.arnoldfarkas ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index df480391e13d..aeb2806123f4 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -1432,6 +1432,8 @@ in {
 
   tesserocr = callPackage ../development/python-modules/tesserocr { };
 
+  thriftpy2 = callPackage ../development/python-modules/thriftpy2 { };
+
   trueskill = callPackage ../development/python-modules/trueskill { };
 
   trustme = callPackage ../development/python-modules/trustme {};
