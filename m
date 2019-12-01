From: "Guillaume Desforges" <aceus02@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hyperopt: init at 0.2.2
Date: Sun, 01 Dec 2019 13:03:42 +0000
Message-ID: <74783.patch.f3aa7efca786@nixpkgs.nixlore.dev>
In-Reply-To: <74783@nixpkgs.nixlore.dev>
References: <74783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74783/commits/f3aa7efca786ab82e228fa23a8145c6ec090d7d6
X-GitHub-Login: GuillaumeDesforges
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/hyperopt/default.nix       | 60 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 62 insertions(+)
 create mode 100644 pkgs/development/python-modules/hyperopt/default.nix

diff --git a/pkgs/development/python-modules/hyperopt/default.nix b/pkgs/development/python-modules/hyperopt/default.nix
new file mode 100644
index 000000000000..131bcbc35a21
--- /dev/null
+++ b/pkgs/development/python-modules/hyperopt/default.nix
@@ -0,0 +1,60 @@
+{ stdenv
+, buildPythonPackage
+, fetchPypi
+, numpy
+, scipy
+, pandas
+, scikitlearn
+, future
+, tqdm
+, cloudpickle
+, decorator
+, nose
+, ipython
+, ipyparallel
+, matplotlib
+}:
+
+let
+  # this package needs networkx 2.2 specifically
+  networkx-2_2 = buildPythonPackage rec {
+    pname = "networkx";
+    version = "2.2";
+
+    doCheck = false;
+    propagatedBuildInputs = [
+      decorator
+    ];
+
+    src = fetchPypi {
+      inherit pname version;
+      sha256 = "45e56f7ab6fe81652fb4bc9f44faddb0e9025f469f602df14e3b2551c2ea5c8b";
+      extension = "zip";
+    };
+  };
+in
+  buildPythonPackage rec {
+    pname = "hyperopt";
+    version = "0.2.2";
+
+    # checks not working at the moment
+    # see https://github.com/hyperopt/hyperopt/issues/580
+    doCheck = false;
+    checkInputs = [ nose ipython ipyparallel matplotlib ];
+
+    propagatedBuildInputs = [
+      numpy scipy pandas scikitlearn networkx-2_2 future tqdm cloudpickle
+    ];
+
+    src = fetchPypi {
+      inherit pname version;
+      sha256 = "0mf4zligyhracyfx02ayrvdnxwxsbr912sfby167pgi3fy3vjyfb";
+    };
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
index ef1928cb87c4..094dcac46a5e 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -5178,6 +5178,8 @@ in {
 
   hvplot = callPackage ../development/python-modules/hvplot { };
 
+  hyperopt = callPackage ../development/python-modules/hyperopt { };
+
   guzzle_sphinx_theme = callPackage ../development/python-modules/guzzle_sphinx_theme { };
 
   sphinx-testing = callPackage ../development/python-modules/sphinx-testing { };
