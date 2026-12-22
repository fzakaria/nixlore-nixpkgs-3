From: "qbisi" <qbisicwate@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/18] fenics-dolfinx: 0.11.0.post0 -> 0.12.0
Date: Tue, 22 Dec 2026 14:24:21 +0000
Message-ID: <605994.patch.9980b476d906@nixpkgs.nixlore.dev>
In-Reply-To: <605994@nixpkgs.nixlore.dev>
References: <605994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605994/commits/9980b476d9067173516e5af3ec88634795dd04f9
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Rename the C++ package from dolfinx and keep dolfinx as an alias.
Depend on the C++ fenics-basix and fenics-ffcx packages instead of the
Python modules.

Diff: https://github.com/FEniCS/dolfinx/compare/v0.11.0.post0...v0.12.0
Changelog: https://github.com/FEniCS/dolfinx/releases/tag/v0.12.0
---
 pkgs/by-name/do/dolfinx/package.nix        | 111 ------------------
 pkgs/by-name/fe/fenics-dolfinx/package.nix | 130 +++++++++++++++++++++
 pkgs/top-level/aliases.nix                 |   1 +
 3 files changed, 131 insertions(+), 111 deletions(-)
 delete mode 100644 pkgs/by-name/do/dolfinx/package.nix
 create mode 100644 pkgs/by-name/fe/fenics-dolfinx/package.nix

diff --git a/pkgs/by-name/do/dolfinx/package.nix b/pkgs/by-name/do/dolfinx/package.nix
deleted file mode 100644
index 402f9b7aa820..000000000000
--- a/pkgs/by-name/do/dolfinx/package.nix
+++ /dev/null
@@ -1,111 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  cmake,
-  pkg-config,
-  spdlog,
-  pugixml,
-  boost,
-  petsc,
-  slepc,
-  kahip,
-  adios2,
-  python3Packages,
-  catch2_3,
-  withParmetis ? false,
-}:
-let
-  dolfinxPackages = petsc.petscPackages.overrideScope (
-    final: prev: {
-      slepc = final.callPackage slepc.override { };
-      adios2 = final.callPackage adios2.override { };
-      kahip = final.callPackage kahip.override { };
-    }
-  );
-in
-stdenv.mkDerivation (finalAttrs: {
-  version = "0.11.0.post0";
-  pname = "dolfinx";
-
-  src = fetchFromGitHub {
-    owner = "fenics";
-    repo = "dolfinx";
-    tag = "v${finalAttrs.version}";
-    hash = "sha256-brmU6AA7lN4TyHjHcg4mHUIj/OvJ16pfspEN95M4oOE=";
-  };
-
-  nativeBuildInputs = [
-    cmake
-    pkg-config
-  ];
-
-  buildInputs = [
-    dolfinxPackages.kahip
-    dolfinxPackages.scotch
-  ]
-  ++ lib.optional withParmetis dolfinxPackages.parmetis;
-
-  propagatedBuildInputs = [
-    spdlog
-    pugixml
-    boost
-    petsc
-    dolfinxPackages.hdf5
-    dolfinxPackages.slepc
-    dolfinxPackages.adios2
-    python3Packages.fenics-basix
-    python3Packages.fenics-ffcx
-  ];
-
-  cmakeDir = "../cpp";
-
-  cmakeFlags = [
-    (lib.cmakeBool "DOLFINX_ENABLE_ADIOS2" true)
-    (lib.cmakeBool "DOLFINX_ENABLE_PETSC" true)
-    (lib.cmakeBool "DOLFIN_ENABLE_PARMETIS" withParmetis)
-    (lib.cmakeBool "DOLFINX_ENABLE_SCOTCH" true)
-    (lib.cmakeBool "DOLFINX_ENABLE_SLEPC" true)
-    (lib.cmakeBool "DOLFINX_ENABLE_KAHIP" true)
-    (lib.cmakeFeature "CMAKE_INSTALL_BINDIR" "bin")
-    (lib.cmakeFeature "CMAKE_INSTALL_LIBDIR" "lib")
-    (lib.cmakeFeature "CMAKE_INSTALL_INCLUDEDIR" "include")
-  ];
-
-  passthru.tests = {
-    unittests = stdenv.mkDerivation {
-      pname = "${finalAttrs.pname}-unittests";
-      inherit (finalAttrs) version src;
-
-      cmakeDir = "../cpp/test";
-
-      nativeBuildInputs = [
-        cmake
-        pkg-config
-      ];
-
-      buildInputs = [ finalAttrs.finalPackage ];
-
-      nativeCheckInputs = [ catch2_3 ];
-
-      doCheck = true;
-
-      installPhase = ''
-        touch $out
-      '';
-    };
-  };
-
-  meta = {
-    homepage = "https://fenicsproject.org";
-    downloadPage = "https://github.com/fenics/dolfinx";
-    description = "Computational environment of FEniCSx and implements the FEniCS Problem Solving Environment in C++ and Python";
-    changelog = "https://github.com/fenics/dolfinx/releases/tag/${finalAttrs.src.tag}";
-    license = with lib.licenses; [
-      bsd2
-      lgpl3Plus
-    ];
-    platforms = lib.platforms.unix;
-    maintainers = with lib.maintainers; [ qbisi ];
-  };
-})
diff --git a/pkgs/by-name/fe/fenics-dolfinx/package.nix b/pkgs/by-name/fe/fenics-dolfinx/package.nix
new file mode 100644
index 000000000000..3e78ea035c22
--- /dev/null
+++ b/pkgs/by-name/fe/fenics-dolfinx/package.nix
@@ -0,0 +1,130 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  cmake,
+  pkg-config,
+  spdlog,
+  pugixml,
+  boost,
+  petsc,
+  slepc,
+  kahip,
+  adios2,
+  fenics-basix,
+  fenics-ffcx,
+  catch2_3,
+  testers,
+  python3Packages,
+  withParmetis ? false,
+}:
+let
+  dolfinxPackages = petsc.petscPackages.overrideScope (
+    final: prev: {
+      slepc = final.callPackage slepc.override { };
+      adios2 = final.callPackage adios2.override { };
+      kahip = final.callPackage kahip.override { };
+    }
+  );
+in
+stdenv.mkDerivation (finalAttrs: {
+  version = "0.12.0";
+  pname = "fenics-dolfinx";
+
+  src = fetchFromGitHub {
+    owner = "fenics";
+    repo = "dolfinx";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-sjC7JCLwI4iIbanlGU/DZpO1fDDdx9YZTBm0i+Hw9kU=";
+  };
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  nativeBuildInputs = [
+    cmake
+    pkg-config
+    dolfinxPackages.mpi
+  ];
+
+  buildInputs = [
+    dolfinxPackages.kahip
+    dolfinxPackages.scotch
+  ]
+  ++ lib.optional withParmetis dolfinxPackages.parmetis;
+
+  propagatedBuildInputs = [
+    spdlog
+    pugixml
+    boost
+    petsc
+    dolfinxPackages.hdf5
+    dolfinxPackages.slepc
+    dolfinxPackages.adios2
+    fenics-basix
+    fenics-ffcx
+  ];
+
+  cmakeDir = "../cpp";
+
+  cmakeFlags = [
+    (lib.cmakeFeature "DOLFINX_ENABLE_ADIOS2" "ON")
+    # Find the installed C++ Basix instead of the Python module's directory.
+    (lib.cmakeBool "DOLFINX_BASIX_PYTHON" false)
+    (lib.cmakeBool "DOLFINX_UFCX_PYTHON" false)
+    (lib.cmakeFeature "DOLFINX_ENABLE_HDF5" "ON")
+    (lib.cmakeFeature "DOLFINX_ENABLE_PETSC" "ON")
+    (lib.cmakeFeature "DOLFINX_ENABLE_PARMETIS" (if withParmetis then "ON" else "OFF"))
+    (lib.cmakeFeature "DOLFINX_ENABLE_SCOTCH" "ON")
+    (lib.cmakeFeature "DOLFINX_ENABLE_SLEPC" "ON")
+    (lib.cmakeFeature "DOLFINX_ENABLE_KAHIP" "ON")
+    # FindSuperLU_DIST requires SuperLU_DIST >= 9.4.0 built with HAVE_PARMETIS (unfree)
+    (lib.cmakeFeature "DOLFINX_ENABLE_SUPERLU_DIST" "OFF")
+    (lib.cmakeFeature "CMAKE_INSTALL_BINDIR" "bin")
+    (lib.cmakeFeature "CMAKE_INSTALL_LIBDIR" "lib")
+    (lib.cmakeFeature "CMAKE_INSTALL_INCLUDEDIR" "include")
+  ];
+
+  passthru.tests = {
+    pkg-config = testers.hasPkgConfigModules {
+      package = finalAttrs.finalPackage;
+    };
+    unittests = stdenv.mkDerivation {
+      pname = "${finalAttrs.pname}-unittests";
+      inherit (finalAttrs) version src;
+
+      cmakeDir = "../cpp/test";
+
+      nativeBuildInputs = [
+        cmake
+        pkg-config
+        # The C++ FFCx package installs ufcx headers; form compilation needs the ffcx CLI.
+        python3Packages.fenics-ffcx
+      ];
+
+      buildInputs = [ finalAttrs.finalPackage ];
+
+      nativeCheckInputs = [ catch2_3 ];
+
+      doCheck = true;
+
+      installPhase = ''
+        touch $out
+      '';
+    };
+  };
+
+  meta = {
+    homepage = "https://fenicsproject.org";
+    downloadPage = "https://github.com/fenics/dolfinx";
+    description = "Computational environment of FEniCSx and implements the FEniCS Problem Solving Environment in C++ and Python";
+    changelog = "https://github.com/fenics/dolfinx/releases/tag/${finalAttrs.src.tag}";
+    license = with lib.licenses; [
+      bsd2
+      lgpl3Plus
+    ];
+    platforms = lib.platforms.unix;
+    pkgConfigModules = [ "dolfinx" ];
+    maintainers = with lib.maintainers; [ qbisi ];
+  };
+})
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 25c437e904ef..9000c2c530ec 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -803,6 +803,7 @@ mapAliases {
   doctave = throw "'doctave' has been removed as it has been unmaintained upstream since April 2022"; # Added 2026-02-07
   docui = throw "'docui' has removed as it was deprecated and archived upstream. Consider using lazydocker instead"; # Added 2026-01-16
   dogdns = throw "'dogdns' has been removed as it is unmaintained upstream and vendors insecure dependencies. Consider switching to 'doggo', a similar tool."; # Added 2025-12-31
+  dolfinx = warnAlias "'dolfinx' has been renamed to 'fenics-dolfinx'" fenics-dolfinx; # Added 2027-01-02
   dolphin-emu-beta = throw "'dolphin-emu-beta' has been renamed to/replaced by 'dolphin-emu'"; # Converted to throw 2025-10-27
   done = throw "'done' has been removed as it was marked discontinued upstream since April 2024"; # Added 2026-02-07
   dontgo403 = throw "`dontgo403` has been renamed to `nomore403`"; # Added 2026-05-24
