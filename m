From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/9] pyprof2calltree: init at 1.4.3
Date: Mon, 29 Jan 2018 10:56:31 +0000
Message-ID: <34379.patch.ca47bba2886d@nixpkgs.nixlore.dev>
In-Reply-To: <34379@nixpkgs.nixlore.dev>
References: <34379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34379/commits/ca47bba2886d6e42f21212c85b1975de97d4aedc
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../pyprof2calltree/default.nix               | 20 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 22 insertions(+)
 create mode 100644 pkgs/development/python-modules/pyprof2calltree/default.nix

diff --git a/pkgs/development/python-modules/pyprof2calltree/default.nix b/pkgs/development/python-modules/pyprof2calltree/default.nix
new file mode 100644
index 000000000000..dd8004882cc1
--- /dev/null
+++ b/pkgs/development/python-modules/pyprof2calltree/default.nix
@@ -0,0 +1,20 @@
+{ lib, buildPythonApplication, fetchPypi }:
+
+buildPythonApplication rec {
+  name = "${pname}-${version}";
+  pname = "pyprof2calltree";
+  version = "1.4.3";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "38a0774f7716d5303d4c57ff89ec24258154942666e4404558f6ac10f8bb1e52";
+  };
+
+  doCheck = false;
+
+  meta = with lib; {
+    description = "Help visualize profiling data from cProfile with kcachegrind and qcachegrind";
+    homepage = https://pypi.python.org/pypi/pyprof2calltree/;
+    license = licenses.mit;
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index e45418fba46d..1897fc65131b 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -316,6 +316,8 @@ in {
     callPackage = pkgs.callPackage;
   };
 
+  pyprof2calltree = callPackage ../development/python-modules/pyprof2calltree { };
+
   pyqt4 = callPackage ../development/python-modules/pyqt/4.x.nix {
     pythonPackages = self;
   };
