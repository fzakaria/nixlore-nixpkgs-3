From: "Tyler Benster" <tbenst@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pythonPackages.seqnmf: init at 0.1.2
Date: Fri, 17 Jan 2020 06:37:05 +0000
Message-ID: <77874.patch.73f96037c749@nixpkgs.nixlore.dev>
In-Reply-To: <77874@nixpkgs.nixlore.dev>
References: <77874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77874/commits/73f96037c7494acf2ea4bf5e6a68449e5194fc47
X-GitHub-Login: tbenst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/seqnmf/default.nix         | 35 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 37 insertions(+)
 create mode 100644 pkgs/development/python-modules/seqnmf/default.nix

diff --git a/pkgs/development/python-modules/seqnmf/default.nix b/pkgs/development/python-modules/seqnmf/default.nix
new file mode 100644
index 000000000000..aac767cd07ba
--- /dev/null
+++ b/pkgs/development/python-modules/seqnmf/default.nix
@@ -0,0 +1,35 @@
+{ lib
+, buildPythonPackage
+, fetchPypi
+, numpy
+, matplotlib
+, scipy
+, seaborn
+}:
+
+buildPythonPackage rec {
+  pname = "seqnmf";
+  version = "0.1.2";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "75a7bdb5f23de6345625f0d36bb0e42399f270ebe0d411d5a6ee64f6e7325f51";
+  };
+
+  propagatedBuildInputs = [
+    numpy
+    matplotlib
+    scipy
+    seaborn
+  ];
+
+  # no tests
+  doCheck=false;
+
+  meta = with lib; {
+    description = "Python implementation of seqNMF";
+    homepage = https://www.context-lab.com;
+    license = licenses.mit;
+    maintainers = [ maintainers.tbenst ];
+  };
+}
\ No newline at end of file
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index ec8df2017414..c26235ca670f 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -1133,6 +1133,8 @@ in {
     inherit (pkgs) cmake qt5 llvmPackages;
   });
 
+  seqnmf = callPackage ../development/python-modules/seqnmf { };
+
   simplefix = callPackage ../development/python-modules/simplefix { };
 
   pyside2-tools = toPythonModule (callPackage ../development/python-modules/pyside2-tools {
