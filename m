From: "Wael M. Nasreddine" <wael.nasreddine@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pythonPackages.pykalman: init at 0.9.5
Date: Fri, 16 Aug 2019 21:59:10 +0000
Message-ID: <66734.patch.a33cccbb3cc7@nixpkgs.nixlore.dev>
In-Reply-To: <66734@nixpkgs.nixlore.dev>
References: <66734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66734/commits/a33cccbb3cc79ea4585ebbf34b432b0c706b7802
X-GitHub-Login: kalbasit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pykalman/default.nix       | 34 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 36 insertions(+)
 create mode 100644 pkgs/development/python-modules/pykalman/default.nix

diff --git a/pkgs/development/python-modules/pykalman/default.nix b/pkgs/development/python-modules/pykalman/default.nix
new file mode 100644
index 000000000000..c923bb80fe7b
--- /dev/null
+++ b/pkgs/development/python-modules/pykalman/default.nix
@@ -0,0 +1,34 @@
+{ lib
+, buildPythonPackage
+, fetchPypi
+, numpy
+, scipy
+, nose
+, fetchpatch
+}:
+
+buildPythonPackage rec {
+  pname = "pykalman";
+  version = "0.9.5";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "0f7v0y71wx514b1r65nr11d1c8cc5jg4p9vg073a896r41vz8sl1";
+  };
+
+  patches = [
+    (fetchpatch {
+      url = "https://github.com/everling/pykalman/commit/644c85c3fbd9f957f6fef862a77dfb672b20b46a.patch";
+      sha256 = "052qq2lbz9fk7zq689chniv1c5j6rx9d6s6dy7sqw78bj5z0mkgd";
+    })
+  ];
+
+  propagatedBuildInputs = [ numpy scipy ];
+  checkInputs = [ nose ];
+
+  meta = with lib; {
+    description = "An implementation of the Kalman Filter, Kalman Smoother, and EM algorithm in Python";
+    homepage = "https://pykalman.github.io/";
+    license = licenses.bsd0;
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 1ee24116ea14..4a9cd36f341a 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -918,6 +918,8 @@ in {
 
   pyjwkest = callPackage ../development/python-modules/pyjwkest { };
 
+  pykalman = callPackage ../development/python-modules/pykalman { };
+
   pykde4 = callPackage ../development/python-modules/pykde4 {
     inherit (self) pyqt4;
     callPackage = pkgs.callPackage;
