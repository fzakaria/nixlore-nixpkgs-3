From: "Allen Nelson" <anelson@narrativescience.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] put test script in
Date: Tue, 26 May 2015 00:42:51 +0000
Message-ID: <7996.patch.1bf801ff2bc4@nixpkgs.nixlore.dev>
In-Reply-To: <7996@nixpkgs.nixlore.dev>
References: <7996@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7996/commits/1bf801ff2bc4cc79214af73a943799949500812c
X-GitHub-Login: adnelson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/python-packages.nix | 39 ++++++++++++++++++++----------
 1 file changed, 26 insertions(+), 13 deletions(-)

diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index c511d85e9261..2e239e62a66a 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -7818,26 +7818,39 @@ let
     preConfigure = ''
       sed -i 's/-faltivec//' numpy/distutils/system_info.py
       sed -i '0,/from numpy.distutils.core/s//import setuptools;from numpy.distutils.core/' setup.py
-      # Create a site.cfg with openblas info
-      cat << EOF > site.cfg
-      [openblas]
-      libraries = openblas
-      library_dirs = ${pkgs.openblas}/lib
-      include_dirs = ${pkgs.openblas}/include
-      EOF
     '';
 
+    checkPhase = ''
+      runHook preCheck
+
+      _python=${python}/bin/${python.executable}
+      test_dir=$(mktemp -d /tmp/numpy-test-XXX)
+      install_root=$(mktemp -d /tmp/numpy-test-install-XXX)
+      install_dir="$install_root/lib/${python.libPrefix}/site-packages"
+      mkdir -p $install_dir
+      export PYTHONPATH="$install_dir:$PYTHONPATH"
+
+      $_python setup.py install \
+        --install-lib=$install_dir \
+        --old-and-unmanageable \
+        --prefix="$install_root"
+
+      pushd $test_dir
+      $_python -c 'import numpy; numpy.test("full", verbose=10)'
+      popd
+      rm -r $test_dir
+      rm -r $install_dir
+      runHook postCheck
+  '';
+
     preBuild = ''
-      export BLAS=${pkgs.openblas} LAPACK=${pkgs.openblas}
+      export BLAS=${pkgs.atlas} LAPACK=${pkgs.atlas}
     '';
 
     setupPyBuildFlags = ["--fcompiler='gnu95'"];
 
-    # error: invalid command 'test'
-    doCheck = false;
-
-    buildInputs = with self; [ pkgs.gfortran ];
-    propagatedBuildInputs = with self; [  pkgs.openblas ];
+    buildInputs = with self; [ pkgs.gfortran nose ];
+    propagatedBuildInputs = with self; [  pkgs.atlas ];
 
     meta = {
       description = "Scientific tools for Python";
