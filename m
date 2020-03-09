From: "Guillaume Desforges" <aceus02@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Add BSON, hyperopt tests fail
Date: Mon, 09 Mar 2020 12:47:23 +0000
Message-ID: <82144.patch.4038606166be@nixpkgs.nixlore.dev>
In-Reply-To: <82144@nixpkgs.nixlore.dev>
References: <82144@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82144/commits/4038606166be99212d7033775e0a00e49ca9e0d4
X-GitHub-Login: GuillaumeDesforges
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/bson/default.nix           | 26 ++++++
 .../python-modules/hyperopt/default.nix       | 88 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  4 +
 3 files changed, 118 insertions(+)
 create mode 100644 pkgs/development/python-modules/bson/default.nix
 create mode 100644 pkgs/development/python-modules/hyperopt/default.nix

diff --git a/pkgs/development/python-modules/bson/default.nix b/pkgs/development/python-modules/bson/default.nix
new file mode 100644
index 000000000000..7878b72653b4
--- /dev/null
+++ b/pkgs/development/python-modules/bson/default.nix
@@ -0,0 +1,26 @@
+{ stdenv
+, buildPythonPackage
+, fetchPypi
+, python-dateutil
+}:
+
+buildPythonPackage rec {
+  pname = "bson";
+  version = "0.5.9";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "0n01axc6vnszmbz1mx64d2blrb78hbcvlnl4v4a5h39mzb8nv844";
+  };
+
+  propagatedBuildInputs = [
+    python-dateutil
+  ];
+
+  meta = with stdenv.lib; {
+    homepage = "https://github.com/py-bson/bson";
+    description = "Independent BSON codec for Python that doesn’t depend on MongoDB.";
+    license = licenses.bsd3;
+    maintainers = [ maintainers.GuillaumeDesforges ];
+  };
+}
\ No newline at end of file
diff --git a/pkgs/development/python-modules/hyperopt/default.nix b/pkgs/development/python-modules/hyperopt/default.nix
new file mode 100644
index 000000000000..3605e6227740
--- /dev/null
+++ b/pkgs/development/python-modules/hyperopt/default.nix
@@ -0,0 +1,88 @@
+{ stdenv
+, buildPythonPackage
+, fetchPypi
+, numpy
+, scipy
+, pandas
+, networkx
+, scikitlearn
+, future
+, tqdm
+, cloudpickle
+, decorator
+, nose
+, pytest
+, ipython
+, ipyparallel
+, matplotlib
+, lightgbm
+, bson
+, pyspark
+}:
+
+let
+  # this package needs networkx 2.2 specifically
+  networkx-2_2 = buildPythonPackage rec {
+    pname = "networkx";
+    version = "2.2";
+
+    src = fetchPypi {
+      inherit pname version;
+      sha256 = "45e56f7ab6fe81652fb4bc9f44faddb0e9025f469f602df14e3b2551c2ea5c8b";
+      extension = "zip";
+    };
+    
+    propagatedBuildInputs = [
+      decorator
+    ];
+
+    checkInputs = [
+        nose
+    ];
+  };
+in
+  buildPythonPackage rec {
+    pname = "hyperopt";
+    version = "0.2.3";
+
+    src = fetchPypi {
+      inherit pname version;
+      sha256 = "1rp0rz6i7arczlq8dc3jyjp9y07789c3m1mz45lhhhcmzjnhwifz";
+    };
+
+    propagatedBuildInputs = [
+      numpy
+      scipy
+      pandas
+      scikitlearn
+      networkx-2_2
+      future
+      tqdm
+      cloudpickle
+    ];
+
+    # checks not working at the moment
+    # see https://github.com/hyperopt/hyperopt/issues/580
+    # doCheck = false;
+    checkPhase = ''
+        nosetests
+    '';
+
+    checkInputs = [
+        nose
+        pytest
+        ipython
+        ipyparallel
+        matplotlib
+        scikitlearn
+        bson
+        pyspark
+    ];
+
+    meta = with stdenv.lib; {
+      homepage = "https://github.com/hyperopt/hyperopt";
+      description = "Hyperopt is a Python library for serial and parallel optimization over awkward search spaces";
+      license = licenses.bsd3;
+      maintainers = [ maintainers.GuillaumeDesforges ];
+    };
+  }
\ No newline at end of file
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 1e3510d004b0..7af87c203666 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -521,6 +521,8 @@ in {
 
   browsermob-proxy = disabledIf isPy3k (callPackage ../development/python-modules/browsermob-proxy {});
 
+  bson = callPackage ../development/python-modules/bson { };
+
   bt_proximity = callPackage ../development/python-modules/bt-proximity { };
 
   bugseverywhere = throw "bugseverywhere has been removed: Abandoned by upstream."; # Added 2019-11-27
@@ -3632,6 +3634,8 @@ in {
 
   greatfet = callPackage ../development/python-modules/greatfet { };
 
+  hyperopt = callPackage ../development/python-modules/hyperopt { };
+  
   pygreat = callPackage ../development/python-modules/pygreat { };
 
   pytorch = callPackage ../development/python-modules/pytorch {
