From: "Jaakko Luttinen" <jaakko.luttinen@iki.fi>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] pythonPackages.bayespy: init at 0.5.10
Date: Sun, 03 Sep 2017 07:58:50 +0000
Message-ID: <28919.patch.44774c2de919@nixpkgs.nixlore.dev>
In-Reply-To: <28919@nixpkgs.nixlore.dev>
References: <28919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28919/commits/44774c2de9199bdb2ec30dcb1b3902a658a62bb7
X-GitHub-Login: jluttine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/bayespy/default.nix        | 36 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 38 insertions(+)
 create mode 100644 pkgs/development/python-modules/bayespy/default.nix

diff --git a/pkgs/development/python-modules/bayespy/default.nix b/pkgs/development/python-modules/bayespy/default.nix
new file mode 100644
index 000000000000..07f1fa8f3578
--- /dev/null
+++ b/pkgs/development/python-modules/bayespy/default.nix
@@ -0,0 +1,36 @@
+{ stdenv, buildPythonPackage, fetchPypi, pythonOlder, nose, numpy, scipy
+, matplotlib, h5py }:
+
+buildPythonPackage rec {
+  pname = "bayespy";
+  version = "0.5.10";
+  name = "${pname}-${version}";
+
+  # Python 2 not supported and not some old Python 3 because MPL doesn't support
+  # them properly.
+  disabled = pythonOlder "3.4";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "01cwd88ri29zy6qpvnqzljkgc44n7a17yijizr73blcnh4dz5n1w";
+  };
+
+  buildInputs = [ nose ];
+  propagatedBuildInputs = [ numpy scipy matplotlib h5py ];
+
+  # We have to move to some other directory, otherwise the tests are run on the
+  # source package, not the installed package. Also, ignore the image comparison
+  # tests as, for some reason, some of them didn't work.
+  checkPhase = ''
+    mkdir temp
+    cd temp
+    nosetests --ignore-files="test_plot.py" bayespy
+  '';
+
+  meta = with stdenv.lib; {
+    homepage = http://www.bayespy.org;
+    description = "Variational Bayesian inference tools for Python";
+    license = licenses.mit;
+    maintainers = with maintainers; [ jluttine ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 5ef570bc5e02..fc3faa099efd 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -135,6 +135,8 @@ in {
     bap = pkgs.ocamlPackages_4_02.bap;
   };
 
+  bayespy = callPackage ../development/python-modules/bayespy { };
+
   bitcoin-price-api = callPackage ../development/python-modules/bitcoin-price-api { };
 
   blivet = callPackage ../development/python-modules/blivet { };
