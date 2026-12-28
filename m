From: "Guilhem Saurel" <guilhem.saurel@laas.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] ezminc: patch cmake
Date: Mon, 28 Dec 2026 14:40:31 +0000
Message-ID: <608518.patch.93569ac201b1@nixpkgs.nixlore.dev>
In-Reply-To: <608518@nixpkgs.nixlore.dev>
References: <608518@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608518/commits/93569ac201b110ad40f96f0fed990592761c776e
X-GitHub-Login: nim65s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ref. https://hydra.nixos.org/build/358202126/log/tail:

```
CMake Error at /nix/store/d9l3aqk5l1v6w78i7v1hz5qs3044wwcw-itk-5.2.1/lib/cmake/ITK-5.2/Modules/ITKHDF5.cmake:15 (find_package):
  Found package configuration file:

    /nix/store/x2wc1q0bzil1h6ny1pyglh96v086sws8-hdf5-cpp-2.3.0-dev/lib/cmake/hdf5/hdf5-config.cmake

  but it set HDF5_FOUND to FALSE so package "HDF5" is considered to be NOT
  FOUND.  Reason given by package:

  hdf5::h5diff already exists and does not refer to h5diff.  Another project
  (possibly CMake's own FindHDF5 module) has claimed a name in the hdf5::
  namespace.

Call Stack (most recent call first):
  /nix/store/d9l3aqk5l1v6w78i7v1hz5qs3044wwcw-itk-5.2.1/lib/cmake/ITK-5.2/ITKModuleAPI.cmake:76 (include)
  /nix/store/d9l3aqk5l1v6w78i7v1hz5qs3044wwcw-itk-5.2.1/lib/cmake/ITK-5.2/ITKModuleAPI.cmake:31 (itk_module_load)
  /nix/store/d9l3aqk5l1v6w78i7v1hz5qs3044wwcw-itk-5.2.1/lib/cmake/ITK-5.2/ITKModuleAPI.cmake:129 (_itk_module_config_recurse)
  /nix/store/d9l3aqk5l1v6w78i7v1hz5qs3044wwcw-itk-5.2.1/lib/cmake/ITK-5.2/ITKConfig.cmake:85 (itk_module_config)
  CMakeLists.txt:22 (FIND_PACKAGE)
```
---
 pkgs/by-name/ez/ezminc/package.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/by-name/ez/ezminc/package.nix b/pkgs/by-name/ez/ezminc/package.nix
index c5e2f38c6850..5eb784351776 100644
--- a/pkgs/by-name/ez/ezminc/package.nix
+++ b/pkgs/by-name/ez/ezminc/package.nix
@@ -25,6 +25,13 @@ stdenv.mkDerivation (finalAttrs: {
 
   postPatch = ''
     patchShebangs scripts/*
+
+    # workaround hdf5::h5diff already exists and does not refer to h5diff.
+    # Another project has claimed a name in the hdf5::namespace.
+    substituteInPlace CMakeLists.txt --replace-fail \
+      "set(CMAKE_CXX_STANDARD_REQUIRED ON)" \
+      "set(CMAKE_CXX_STANDARD_REQUIRED ON)
+       find_package(ITK REQUIRED)"
   '';
 
   nativeBuildInputs = [
