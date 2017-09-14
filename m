From: "Samuel Leathers" <sam@appliedtrust.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mdp: disable tests
Date: Thu, 14 Sep 2017 17:17:01 +0000
Message-ID: <29382.patch.b77fcc167a4c@nixpkgs.nixlore.dev>
In-Reply-To: <29382@nixpkgs.nixlore.dev>
References: <29382@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29382/commits/b77fcc167a4c7c957713aa494156714a5ad0a09d
X-GitHub-Login: disassembler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/mdp/default.nix            | 25 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            | 22 +---------------
 2 files changed, 26 insertions(+), 21 deletions(-)
 create mode 100644 pkgs/development/python-modules/mdp/default.nix

diff --git a/pkgs/development/python-modules/mdp/default.nix b/pkgs/development/python-modules/mdp/default.nix
new file mode 100644
index 000000000000..726838b324d2
--- /dev/null
+++ b/pkgs/development/python-modules/mdp/default.nix
@@ -0,0 +1,25 @@
+{ stdenv, buildPythonPackage, fetchPypi, pytest_29, future, numpy }:
+
+buildPythonPackage rec {
+  pname = "MDP";
+  version = "3.5";
+  name  = "${pname}-${version}";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "0aw1zxmyvx6gfmmnixbqmdaah28jl7rmqkzhxv53091asc23iw9k";
+  };
+
+  buildInputs = [ pytest_29 ];
+  propagatedBuildInputs = [ future numpy ];
+
+  # Tests disabled because of missing dependencies not in nix
+  doCheck = false;
+
+  meta = with stdenv.lib; {
+    description = "Library for building complex data processing software by combining widely used machine learning algorithms";
+    homepage = http://mdp-toolkit.sourceforge.net;
+    license = licenses.bsd3;
+    maintainers = with maintainers; [ nico202 ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 73e4e79a4bcf..7cebdca31044 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -3624,27 +3624,7 @@ in {
     };
   };
 
-  MDP = buildPythonPackage rec {
-    version = "3.5";
-    name = "MDP-${version}";
-
-    src = pkgs.fetchurl {
-      url = "https://pypi.python.org/packages/source/M/MDP/${name}.tar.gz";
-      sha256 = "0aw1zxmyvx6gfmmnixbqmdaah28jl7rmqkzhxv53091asc23iw9k";
-    };
-
-    buildInputs = with self; [ pytest_29 ];
-    propagatedBuildInputs = with self; [ future numpy ];
-
-    doCheck = true;
-
-    meta = {
-      description = "Library for building complex data processing software by combining widely used machine learning algorithms";
-      homepage = http://mdp-toolkit.sourceforge.net;
-      license = licenses.bsd3;
-      maintainers = with maintainers; [ nico202 ];
-    };
-  };
+  MDP = callPackage ../development/python-modules/mdp {};
 
   minidb = buildPythonPackage rec {
     name = "minidb-2.0.1";
