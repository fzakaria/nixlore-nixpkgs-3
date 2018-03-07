From: "Vincent Laporte" <Vincent.Laporte@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] pythonPackages.sphinx-navtree: cleaning
Date: Wed, 07 Mar 2018 19:08:52 +0000
Message-ID: <36442.patch.68c9a0db9394@nixpkgs.nixlore.dev>
In-Reply-To: <36442@nixpkgs.nixlore.dev>
References: <36442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36442/commits/68c9a0db9394f577ad38793319c3b008dc42a558
X-GitHub-Login: maximedenes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Move derivation to a dedicated file

Add a meta attribute

Fix the name
---
 .../python-modules/sphinx-navtree/default.nix  | 18 ++++++++++++++++++
 pkgs/top-level/python-packages.nix             | 11 +----------
 2 files changed, 19 insertions(+), 10 deletions(-)
 create mode 100644 pkgs/development/python-modules/sphinx-navtree/default.nix

diff --git a/pkgs/development/python-modules/sphinx-navtree/default.nix b/pkgs/development/python-modules/sphinx-navtree/default.nix
new file mode 100644
index 000000000000..02e5711e888f
--- /dev/null
+++ b/pkgs/development/python-modules/sphinx-navtree/default.nix
@@ -0,0 +1,18 @@
+{ lib, fetchPypi, buildPythonPackage, sphinx }:
+
+buildPythonPackage rec {
+  version = "0.3.0";
+  pname = "sphinx-navtree";
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "1nqcsbqwr8ihk1fv534i0naag1qw04f7ibcgl2j8csvkh8q90b4p";
+  };
+
+  propagatedBuildInputs = [ sphinx ];
+
+  meta = {
+    description = "Navigation tree customization for Sphinx";
+    homepage = "https://github.com/bintoro/sphinx-navtree";
+    license = lib.licenses.mit;
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index cc9fc7deee1e..831b3a79407f 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -16324,16 +16324,7 @@ in {
     };
   });
 
-  sphinxcontrib-navtree = buildPythonPackage rec {
-    version = "0.3.0";
-    name = "sphinxcontrib-navtree-${version}";
-    src = pkgs.fetchurl {
-      url = "mirror://pypi/s/sphinx-navtree-0.3.0.tar.gz";
-      sha256 = "1nqcsbqwr8ihk1fv534i0naag1qw04f7ibcgl2j8csvkh8q90b4p";
-    };
-
-    propagatedBuildInputs = with self; [sphinx];
-  };
+  sphinx-navtree = callPackage ../development/python-modules/sphinx-navtree {};
 
   sphinxcontrib_newsfeed = buildPythonPackage (rec {
     name = "sphinxcontrib-newsfeed-${version}";
