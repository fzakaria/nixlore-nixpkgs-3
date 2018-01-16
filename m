From: "Ashley Gillman" <gillmanash@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/16] pythonPackages.nipype: To separate file.
Date: Tue, 16 Jan 2018 03:34:19 +0000
Message-ID: <33916.patch.5a6148f8b47b@nixpkgs.nixlore.dev>
In-Reply-To: <33916@nixpkgs.nixlore.dev>
References: <33916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33916/commits/5a6148f8b47be60fd8060f0bd3cd3aa4adbbc62a
X-GitHub-Login: ashgillman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/nipype/default.nix         | 69 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            | 40 +----------
 2 files changed, 71 insertions(+), 38 deletions(-)
 create mode 100644 pkgs/development/python-modules/nipype/default.nix

diff --git a/pkgs/development/python-modules/nipype/default.nix b/pkgs/development/python-modules/nipype/default.nix
new file mode 100644
index 000000000000..ac010f06b741
--- /dev/null
+++ b/pkgs/development/python-modules/nipype/default.nix
@@ -0,0 +1,69 @@
+{ stdenv
+, buildPythonPackage
+, fetchPypi
+, isPy3k
+# python dependencies
+, click
+, configparser ? null
+, dateutil
+, funcsigs
+, future
+, mock
+, networkx
+, nibabel
+, numpy
+, packaging
+, prov
+, psutil
+, pydot
+, pytest
+, scipy
+, simplejson
+, traits
+, xvfbwrapper
+# other dependencies
+, which
+}:
+
+assert !isPy3k -> configparser;
+
+buildPythonPackage rec {
+  name = "${pname}-${version}";
+  pname = "nipype";
+  version = "0.14.0";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "0airdrh93vwmbfkqxp5cqfzm0zzqcvjnvphv3zhg197y39xxpl1k";
+  };
+
+  doCheck = false; # fails with TypeError: None is not callable
+  checkInputs = [ which ];
+  buildInputs = [ pytest mock ];
+  propagatedBuildInputs = [
+    click
+    dateutil
+    funcsigs
+    future
+    networkx
+    nibabel
+    numpy
+    packaging
+    prov
+    psutil
+    pydot
+    scipy
+    simplejson
+    traits
+    xvfbwrapper
+  ] ++ stdenv.lib.optional (!isPy3k) [
+    configparser
+  ];
+
+  meta = with stdenv.lib; {
+    homepage = http://nipy.org/nipype/;
+    description = "Neuroimaging in Python: Pipelines and Interfaces";
+    license = licenses.bsd3;
+    maintainers = with maintainers; [ ashgillman ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index cabac4fc7176..d5ea7ab661f6 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -11366,44 +11366,8 @@ in {
     };
   };
 
-  nipype = buildPythonPackage rec {
-    version = "0.14.0";
-    name = "nipype-${version}";
-
-    src = pkgs.fetchurl {
-      url = "mirror://pypi/n/nipype/${name}.tar.gz";
-      sha256 = "0airdrh93vwmbfkqxp5cqfzm0zzqcvjnvphv3zhg197y39xxpl1k";
-    };
-
-    doCheck = false; # fails with TypeError: None is not callable
-    checkInputs = [ pkgs.which ];
-    buildInputs = with self; [ pytest mock ];
-    propagatedBuildInputs = with self; [
-      click
-      dateutil
-      funcsigs
-      future
-      networkx
-      nibabel
-      numpy
-      packaging
-      prov
-      psutil
-      pydot
-      scipy
-      simplejson
-      traits
-      xvfbwrapper
-    ] ++ stdenv.lib.optional (!isPy3k) [
-      configparser
-    ];
-
-    meta = {
-      homepage = http://nipy.org/nipype/;
-      description = "Neuroimaging in Python: Pipelines and Interfaces";
-      license = licenses.bsd3;
-      maintainers = with maintainers; [ ashgillman ];
-    };
+  nipype = callPackage ../development/python-modules/nipype {
+    inherit (pkgs) which;
   };
 
   nose = buildPythonPackage rec {
