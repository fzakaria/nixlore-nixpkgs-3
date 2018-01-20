From: "Ashley Gillman" <ashley.gillman@csiro.au>
To: nixpkgs@nixlore.dev
Subject: [PATCH 007/100] pythonPackages.nipype: 0.10.0 -> 0.14.0
Date: Sat, 20 Jan 2018 11:04:46 +0000
Message-ID: <34077.patch.1832571dc6a2@nixpkgs.nixlore.dev>
In-Reply-To: <34077@nixpkgs.nixlore.dev>
References: <34077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34077/commits/1832571dc6a24eb5722cf27b50a483aef9b28eaa
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/python-packages.nix | 40 ++++++++++++++++++------------
 1 file changed, 24 insertions(+), 16 deletions(-)

diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 1895795133f8..bf0665a8e339 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -11409,34 +11409,42 @@ in {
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
-    doCheck = false;
-
+    doCheck = false; # fails with TypeError: None is not callable
+    checkInputs = [ pkgs.which ];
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
 
