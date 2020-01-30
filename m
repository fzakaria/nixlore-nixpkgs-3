From: "Drew Risinger" <drewrisinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/13] python.xcfun: remove
Date: Thu, 30 Jan 2020 16:03:46 +0000
Message-ID: <78872.patch.a3a400cc8e87@nixpkgs.nixlore.dev>
In-Reply-To: <78872@nixpkgs.nixlore.dev>
References: <78872@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78872/commits/a3a400cc8e876489e70eb0e948d3d725c7730116
X-GitHub-Login: drewrisinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/xcfun/default.nix          | 84 -------------------
 pkgs/top-level/python-packages.nix            |  2 -
 2 files changed, 86 deletions(-)
 delete mode 100644 pkgs/development/python-modules/xcfun/default.nix

diff --git a/pkgs/development/python-modules/xcfun/default.nix b/pkgs/development/python-modules/xcfun/default.nix
deleted file mode 100644
index 97029c6d8928..000000000000
--- a/pkgs/development/python-modules/xcfun/default.nix
+++ /dev/null
@@ -1,84 +0,0 @@
-{ lib
-, buildPythonPackage
-, fetchFromGitHub
-, cmake
-, gfortran
-, perl
-, pybind11
-, bzip2
-, numpy
-  # Check Inputs
-, pytestCheckHook
-, pytestcov
-}:
-
-# TODO: replace w/ derivation, non-python
-buildPythonPackage rec {
-  pname = "xcfun";
-  version = "1.X";
-  src = fetchFromGitHub {
-    owner = "dftlibs";
-    repo = pname;
-    rev = "stable-1.x"; # TODO
-    sha256 = "0b53f11pr0xydiz6hqn0crymahkhrhh5yi96xr8gglj0j8rk7p1v";
-  };
-
-  nativeBuildInputs = [
-    cmake
-  ];
-
-  buildInputs = [
-    perl
-    bzip2
-  ];
-
-  propagatedBuildInputs = [
-    numpy
-    pybind11
-  ];
-
-  cmakeFlags = [
-    "-DBUILD_TESTING=ON"
-  ];
-  postConfigure = ''
-    cd ..
-  '';
-  # setupPyBuildFlags = [
-  #   "--cmake-options='-DENABLE_TESTALL=ON'"
-  # ];
-  # dontUseCmakeConfigure = true;
-  # dontUseSetuptoolsBuild = true;
-  preBuild = ''
-    pushd build
-    make
-    popd
-  '';
-
-  checkInputs = [
-    pytestCheckHook
-    pytestcov
-  ];
-  dontUseSetuptoolsCheck = true;  # unittest doesn't know how to "test" built C libraries
-  preCheck = ''
-    # Run C tests
-    # pushd ./testsuite
-    # ctest
-    # patchShebangs ./xc-run_testsuite
-    # ./xc-run_testsuite
-    # popd
-    pushd build
-    ctest --progress
-    popd
-
-    # Move compiled library to test dir
-    cp ./dist/tmpbuild/pylibxc/pylibxc/libxc.so ./pylibxc/
-  '';
-
-  meta = with lib; {
-    description = "Exchange-correlation functionals with arbitrary order derivatives";
-    homepage = "https://xcfun.readthedocs.io/en/latest/";
-    downloadPage = "https://github.com/dftlibs/xcfun/releases";
-    license = licenses.mpl20;
-    maintainers = with maintainers; [ drewrisinger ];
-  };
-}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index b2ee087e9c7c..d6cadeed1ac3 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -6116,8 +6116,6 @@ in {
 
   xcaplib = callPackage ../development/python-modules/xcaplib { };
 
-  xcfun = callPackage ../development/python-modules/xcfun { };
-
   xlib = callPackage ../development/python-modules/xlib { };
 
   yappi = callPackage ../development/python-modules/yappi { };
