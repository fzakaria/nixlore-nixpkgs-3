From: "makefu" <github@syntax-fehler.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 21/39] testresources: 0.2.7 -> 2.0.1
Date: Tue, 12 Dec 2017 15:18:02 +0000
Message-ID: <32602.patch.fd25642ca7d1@nixpkgs.nixlore.dev>
In-Reply-To: <32602@nixpkgs.nixlore.dev>
References: <32602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32602/commits/fd25642ca7d1901038da7f4b15ffb7b8cf017f7f
X-GitHub-Login: makefu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/testresources/default.nix  | 29 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            | 16 +---------
 2 files changed, 30 insertions(+), 15 deletions(-)
 create mode 100644 pkgs/development/python-modules/testresources/default.nix

diff --git a/pkgs/development/python-modules/testresources/default.nix b/pkgs/development/python-modules/testresources/default.nix
new file mode 100644
index 000000000000..b690aad9ef50
--- /dev/null
+++ b/pkgs/development/python-modules/testresources/default.nix
@@ -0,0 +1,29 @@
+{ lib
+, buildPythonPackage
+, fetchPypi
+, pbr
+, fixtures, testtools
+}:
+
+buildPythonPackage rec {
+  pname = "testresources";
+  version = "2.0.1";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "05s4dsli9g17m1r3b1gvwicbbgq011hnpb2b9qnj27ja2n11k7gf";
+  };
+
+  propagatedBuildInputs = [
+    pbr
+  ];
+
+  checkInputs = [ fixtures testtools ];
+
+  meta = with lib;{
+    description = "Pyunit extension for managing expensive test resources";
+    homepage = https://pypi.python.org/pypi/testresources/;
+    license = licenses.bsd2;
+  };
+
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 2d0fae84f3f5..fc6a23bb189b 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -19185,21 +19185,7 @@ in {
     };
   };
 
-  testresources = buildPythonPackage rec {
-    name = "testresources-${version}";
-    version = "0.2.7";
-
-    src = pkgs.fetchurl {
-      url = "mirror://pypi/t/testresources/${name}.tar.gz";
-      sha256 = "0cbj3plbllyz42c4b5xxgwaa7mml54lakslrn4kkhinxhdri22md";
-    };
-
-    meta = {
-      description = "Pyunit extension for managing expensive test resources";
-      homepage = https://pypi.python.org/pypi/testresources/;
-      license = licenses.bsd2;
-    };
-  };
+  testresources = callPackage ../development/python-modules/testresources { };
 
   testtools = callPackage ../development/python-modules/testtools { };
 
