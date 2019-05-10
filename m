From: "tbenst" <lensman@tylerbenster.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/8] tensorpack: init at 0.9.8
Date: Fri, 10 May 2019 21:21:47 +0000
Message-ID: <61253.patch.6c1154f4ed46@nixpkgs.nixlore.dev>
In-Reply-To: <61253@nixpkgs.nixlore.dev>
References: <61253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61253/commits/6c1154f4ed46bfd6b35e70b7cf864bd633227da2
X-GitHub-Login: tbenst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/tensorpack/default.nix     | 68 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 70 insertions(+)
 create mode 100644 pkgs/development/python-modules/tensorpack/default.nix

diff --git a/pkgs/development/python-modules/tensorpack/default.nix b/pkgs/development/python-modules/tensorpack/default.nix
new file mode 100644
index 000000000000..fc8a27b8c3b7
--- /dev/null
+++ b/pkgs/development/python-modules/tensorpack/default.nix
@@ -0,0 +1,68 @@
+{ lib, buildPythonPackage, setuptools_scm, fetchFromGitHub, isPy3k
+, fetchurl
+, numpy
+, bash
+, six
+, termcolor
+, tabulate
+, tqdm
+, lmdb
+, msgpack
+, pkgs
+, msgpack-numpy
+, pyzmq
+, psutil
+, scikitimage
+, flake8
+, tensorflow
+, opencv3
+}:
+
+buildPythonPackage rec {
+  pname = "tensorpack";
+  version = "0.10";
+  disabled=!isPy3k;
+
+  src = fetchFromGitHub {
+      owner = pname;
+      repo = pname;
+      rev = "v${version}";
+      sha256 = "046nj1y8rl0zsp6q2x7vbhnphq21xbyyjpndi8f2rv9hx9nbxyjv";
+  };
+
+  nativeBuildInputs = [ setuptools_scm ];
+
+  propagatedBuildInputs = [
+    numpy
+    opencv3
+    six
+    termcolor
+    tabulate
+    tqdm
+    lmdb
+    msgpack
+    msgpack-numpy
+    pyzmq
+    psutil
+  ];
+  
+  checkInputs = [
+    scikitimage
+    flake8
+    tensorflow
+  ];
+
+  checkPhase = ''
+    mkdir mnist_data
+    export TENSORPACK_DATASET="$(pwd)"
+    ln -s ${pkgs.mnist}/* mnist_data/
+    bash tests/run-tests.sh
+  '';
+
+  meta = with lib; {
+    homepage = "https://github.com/tensorpack/tensorpack";
+    maintainers = with maintainers; [ tbenst ];
+    description = "A neural network training interface based on TensorFlow";
+    license = licenses.asl20;
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index c9871624e830..60d7b5688664 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -7019,6 +7019,8 @@ in {
 
   tensorly = callPackage ../development/python-modules/tensorly { };
 
+  tensorpack = callPackage ../development/python-modules/tensorpack { };
+
   tflearn = callPackage ../development/python-modules/tflearn { };
 
   simpleai = callPackage ../development/python-modules/simpleai { };
