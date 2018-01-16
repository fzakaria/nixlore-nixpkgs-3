From: "Ashley Gillman" <ashley.gillman@csiro.au>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/16] pythonPackages.nipype: 0.10.0 -> 0.14.0
Date: Tue, 16 Jan 2018 03:34:14 +0000
Message-ID: <33916.patch.f34d818da661@nixpkgs.nixlore.dev>
In-Reply-To: <33916@nixpkgs.nixlore.dev>
References: <33916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33916/commits/f34d818da66187de957a9b33c43a89507fdc4efa
X-GitHub-Login: ashgillman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/python-packages.nix | 37 +++++++++++++++++++-----------
 1 file changed, 23 insertions(+), 14 deletions(-)

diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index f13ac2313baf..05f1cb9b95b3 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -11392,34 +11392,43 @@ in {
   };
 
   nipype = buildPythonPackage rec {
-    version = "0.10.0";
+    version = "0.14.0";
     name = "nipype-${version}";
 
-    # Uses python 2 print. Master seems to be Py3 compatible.
-    disabled = isPy3k;
-
     src = pkgs.fetchurl {
       url = "mirror://pypi/n/nipype/${name}.tar.gz";
-      sha256 = "7fb143cd4d05f18db1cb7f0b83dba13d3dcf55b4eb3d16df08c97033ccae507b";
+      sha256 = "0airdrh93vwmbfkqxp5cqfzm0zzqcvjnvphv3zhg197y39xxpl1k";
     };
 
-    # Tests fail due to getcwd returning ENOENT???
+    # Fails in testing, "no such file or directory: which"
     doCheck = false;
 
+    buildInputs = with self; [ pytest mock ];
     propagatedBuildInputs = with self; [
-     numpy
-     dateutil
-     nose
-     traits
-     scipy
-     nibabel
-     networkx
-   ];
+      click
+      dateutil
+      funcsigs
+      future
+      networkx
+      nibabel
+      numpy
+      packaging
+      prov
+      psutil
+      pydot
+      scipy
+      simplejson
+      traits
+      xvfbwrapper
+    ] ++ stdenv.lib.optional (!isPy3k) [
+      configparser
+    ];
 
     meta = {
       homepage = http://nipy.org/nipype/;
       description = "Neuroimaging in Python: Pipelines and Interfaces";
       license = licenses.bsd3;
+      maintainers = with maintainers; [ ashgillman ];
     };
   };
 
