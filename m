From: "Chris Ostrouchov" <chris.ostrouchov@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mpi4py: 1.3.1 -> 2.0.0
Date: Mon, 04 Apr 2016 15:32:44 +0000
Message-ID: <14446.patch.25672c6ba260@nixpkgs.nixlore.dev>
In-Reply-To: <14446@nixpkgs.nixlore.dev>
References: <14446@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14446/commits/25672c6ba260363945419d91f8410fd4b660f4a2
X-GitHub-Login: costrouc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Install formula was significantly simplified. There is a bug in the unitests
that is
addressed at https://bitbucket.org/mpi4py/mpi4py/issues/28/test_dltestdl-test-failure
Now all tests are run and pass (previously some tests were
omitted). Patch will *not* be necissary in next release > 2.0.0.

*This commit depends on pull request 14445*
---
 .../python-modules/mpi4py/default.nix         | 43 +++++--------------
 .../python-modules/mpi4py/test-libm.patch     | 13 ++++++
 2 files changed, 23 insertions(+), 33 deletions(-)
 create mode 100644 pkgs/development/python-modules/mpi4py/test-libm.patch

diff --git a/pkgs/development/python-modules/mpi4py/default.nix b/pkgs/development/python-modules/mpi4py/default.nix
index c38d948dd6be..69ecd62dd32e 100644
--- a/pkgs/development/python-modules/mpi4py/default.nix
+++ b/pkgs/development/python-modules/mpi4py/default.nix
@@ -1,56 +1,33 @@
-{ stdenv, fetchurl, python, buildPythonPackage, mpi, openssh, isPy3k, isPyPy }:
+{ stdenv, fetchurl, python, buildPythonPackage,
+  cython, mpi, openssh }:
 
 buildPythonPackage rec {
-  name = "mpi4py-1.3.1";
+  name = "mpi4py-2.0.0";
 
   src = fetchurl {
     url = "https://bitbucket.org/mpi4py/mpi4py/downloads/${name}.tar.gz";
-    sha256 = "e7bd2044aaac5a6ea87a87b2ecc73b310bb6efe5026031e33067ea3c2efc3507";
+    sha256 = "10fb01595rg17ycz08a23v24akm25d13srsy2rnixam7a5ca0hv5";
   };
 
   passthru = {
     inherit mpi;
   };
 
-  # The tests in the `test_spawn` module fail in the chroot build environment.
-  # However, they do pass in a pure, or non-pure nix-shell. Hence, we
-  # deactivate these particular tests.
-  # Unfortunately, the command-line arguments to `./setup.py test` are not
-  # correctly passed to the test-runner. Hence, these arguments are patched
-  # directly into `setup.py`.
-  patchPhase = ''
-    sed 's/err = main(cmd.args or \[\])/err = main(cmd.args or ["-v", "-e", "test_spawn"])/' -i setup.py
-  '';
+  # mpi4py 2.0.0 patch NOT needed in future releases
+  # https://bitbucket.org/mpi4py/mpi4py/issues/28/test_dltestdl-test-failure
+  patches = [ ./test-libm.patch ];
 
-  configurePhase = "";
+  preBuild = "export MPICC=${mpi}/bin/mpicc";
 
-  installPhase = ''
-    mkdir -p "$out/lib/${python.libPrefix}/site-packages"
-    export PYTHONPATH="$out/lib/${python.libPrefix}/site-packages:$PYTHONPATH"
-
-    ${python}/bin/${python.executable} setup.py install \
-      --install-lib=$out/lib/${python.libPrefix}/site-packages \
-      --prefix="$out"
-
-    # --install-lib:
-    # sometimes packages specify where files should be installed outside the usual
-    # python lib prefix, we override that back so all infrastructure (setup hooks)
-    # work as expected
-  '';
-
-  setupPyBuildFlags = ["--mpicc=${mpi}/bin/mpicc"];
-
-  buildInputs = [ mpi ];
+  buildInputs = [ mpi cython ];
   # Requires openssh for tests. Tests of dependent packages will also fail,
   # if openssh is not present. E.g. h5py with mpi support.
   propagatedBuildInputs = [ openssh ];
 
-  disabled = isPy3k || isPyPy;
-
   meta = {
     description =
       "Python bindings for the Message Passing Interface standard";
-    homepage = "http://code.google.com/p/mpi4py/";
+    homepage = "https://bitbucket.org/mpi4py/mpi4py";
     license = stdenv.lib.licenses.bsd3;
   };
 }
diff --git a/pkgs/development/python-modules/mpi4py/test-libm.patch b/pkgs/development/python-modules/mpi4py/test-libm.patch
new file mode 100644
index 000000000000..d3d7714c287f
--- /dev/null
+++ b/pkgs/development/python-modules/mpi4py/test-libm.patch
@@ -0,0 +1,13 @@
+diff --git a/test/test_dl.py b/test/test_dl.py
+index a3211a3..53b9f36 100644
+--- a/test/test_dl.py
++++ b/test/test_dl.py
+@@ -15,6 +15,9 @@ class TestDL(unittest.TestCase):
+             libm = 'libm.so'
+
+         handle = dl.dlopen(libm, dl.RTLD_LOCAL|dl.RTLD_LAZY)
++        if handle == 0 and sys.platform.startswith('linux'):
++            self.assertTrue(dl.dlerror() is not None)
++            handle = dl.dlopen('libm.so.6', dl.RTLD_LOCAL|dl.RTLD_LAZY)
+         self.assertTrue(handle != 0)
+         self.assertTrue(dl.dlerror() is None)
