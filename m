From: "Julien Dehos" <dehos@univ-littoral.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pythonPackages.fcmaes: init at 0.9.5.7
Date: Mon, 30 Mar 2020 16:37:46 +0000
Message-ID: <83787.patch.26fb98c1e34e@nixpkgs.nixlore.dev>
In-Reply-To: <83787@nixpkgs.nixlore.dev>
References: <83787@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83787/commits/26fb98c1e34e0c4aedee04efd59a2aef66d956e8
X-GitHub-Login: juliendehos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/fcmaes/default.nix         | 63 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 65 insertions(+)
 create mode 100644 pkgs/development/python-modules/fcmaes/default.nix

diff --git a/pkgs/development/python-modules/fcmaes/default.nix b/pkgs/development/python-modules/fcmaes/default.nix
new file mode 100644
index 000000000000..8d8cdbe13ecb
--- /dev/null
+++ b/pkgs/development/python-modules/fcmaes/default.nix
@@ -0,0 +1,63 @@
+{ lib
+, armadillo
+, buildPythonPackage
+, cmake
+, fetchPypi
+, isPy27
+, mkl
+, pytestCheckHook
+, scipy
+}:
+
+buildPythonPackage rec {
+  pname = "fcmaes";
+  version = "0.9.5.7";
+  disabled = isPy27;
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "1za05afp6x98dmdj61brkkdfzkgv0ixyafp8zh94fa001vs2qrvl";
+  };
+  
+  dontUseCmakeConfigure = true;
+
+  nativeBuildInputs = [
+    cmake
+  ];
+
+  # Fix the configuration of the internal library:
+  #   - unset the C++ compiler (clang++);
+  #   - fix the installation path;
+  #   - install without sudo (unnessary since the library is installed locally).
+  preConfigure = ''
+    sed -i '/clang/d' _fcmaescpp/CMakeLists.txt
+    sed -i 's!../fcmaes!../fcmaes/lib!' _fcmaescpp/CMakeLists.txt
+    sed -i 's/sudo//' _fcmaescpp/install.sh
+  '';
+
+  # Build the internal library, using the install script:
+  #   - run cmake/make in the _fcmaescpp folder;
+  #   - install the built lib to the fcmaes/lib/ folder (as expected by the
+  #     python module).
+  preBuild = ''
+    cd _fcmaescpp
+    sh install.sh
+    cd ..
+  '';
+
+  propagatedBuildInputs = [
+    armadillo
+    mkl
+    scipy
+  ];
+
+  checkInputs = [ pytestCheckHook ];
+
+  meta = with lib; {
+    description = "Fast Python implementation of the CMA-ES optimization algorithm";
+    homepage = "https://github.com/dietmarwo/fast-cma-es";
+    license = licenses.mit;
+    maintainers = with maintainers; [ juliendehos ];
+  };
+}
+
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 6ecdd06c88f6..dbc3a5297a34 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -2724,6 +2724,8 @@ in {
 
   fb-re2 = callPackage ../development/python-modules/fb-re2 { };
 
+  fcmaes = callPackage ../development/python-modules/fcmaes { };
+
   ffmpeg-python = callPackage ../development/python-modules/ffmpeg-python { };
 
   fenics = callPackage ../development/libraries/science/math/fenics {
