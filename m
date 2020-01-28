From: "Farkas, Arnold" <arnold.farkas@worldquant.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pythonPackages.commentjson: init at 0.8.2
Date: Tue, 28 Jan 2020 09:39:13 +0000
Message-ID: <78673.patch.1323b7f29127@nixpkgs.nixlore.dev>
In-Reply-To: <78673@nixpkgs.nixlore.dev>
References: <78673@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78673/commits/1323b7f291271499c6b8073edb1d9da18245ba6f
X-GitHub-Login: arnoldfarkas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/commentjson/default.nix    | 29 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 31 insertions(+)
 create mode 100644 pkgs/development/python-modules/commentjson/default.nix

diff --git a/pkgs/development/python-modules/commentjson/default.nix b/pkgs/development/python-modules/commentjson/default.nix
new file mode 100644
index 000000000000..4664430a25a9
--- /dev/null
+++ b/pkgs/development/python-modules/commentjson/default.nix
@@ -0,0 +1,29 @@
+{ lib, buildPythonPackage, fetchPypi, lark-parser, python, six }:
+
+buildPythonPackage rec {
+  pname = "commentjson";
+  version = "0.8.2";
+  
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "db57d6e219140dd7ff2b8bc11a83cca73b317a0ae82d3d447814ed16fd4d2b55";
+  };
+  
+  propagatedBuildInputs = [ lark-parser ];
+
+  checkInputs = [ six ];
+  
+  checkPhase = ''
+    ${python.interpreter} setup.py test
+  '';
+
+  # Test is broken
+  doCheck = false;
+  
+  meta = with lib; {
+    description = "Helps creating JSON files with Python and JavaScript style inline comments";
+    homepage = "https://github.com/vaidik/commentjson";
+    license = licenses.mit;
+    maintainers = [ maintainers.arnoldfarkas ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index df480391e13d..d1c3fe991ddb 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -550,6 +550,8 @@ in {
 
   cocotb = callPackage ../development/python-modules/cocotb { };
 
+  commentjson = callPackage ../development/python-modules/commentjson { };
+
   compiledb = callPackage ../development/python-modules/compiledb { };
 
   connexion = callPackage ../development/python-modules/connexion { };
