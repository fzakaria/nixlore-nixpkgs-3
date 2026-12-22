From: "qbisicwate" <qbisicwate@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 21/27] basix: init at 0.12.0
Date: Tue, 22 Dec 2026 14:24:32 +0000
Message-ID: <605994.patch.f573bd7e0eff@nixpkgs.nixlore.dev>
In-Reply-To: <605994@nixpkgs.nixlore.dev>
References: <605994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605994/commits/f573bd7e0eff6834b5e75d55317b5c8d87e49fc1
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261222142432.Dy8VwXGFDF_upazIoEWowPPAjc-urkeDNpvbMy4zrqQ@z>

Build the C++ library from cpp/ so basix.pc and the CMake package are
installed in lib/pkgconfig and lib/cmake.
---
 pkgs/by-name/ba/basix/package.nix | 74 +++++++++++++++++++++++++++++++
 1 file changed, 74 insertions(+)
 create mode 100644 pkgs/by-name/ba/basix/package.nix

diff --git a/pkgs/by-name/ba/basix/package.nix b/pkgs/by-name/ba/basix/package.nix
new file mode 100644
index 000000000000..ac3555728d83
--- /dev/null
+++ b/pkgs/by-name/ba/basix/package.nix
@@ -0,0 +1,74 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  cmake,
+  pkg-config,
+  blas,
+  lapack,
+  runCommand,
+  testers,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "basix";
+  version = "0.12.0";
+
+  src = fetchFromGitHub {
+    owner = "fenics";
+    repo = "basix";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-Fu3XyoUllNIhI1ppgWgtyAk1k3JHYfxYOryjs9Xg6eg=";
+  };
+
+  nativeBuildInputs = [
+    cmake
+    pkg-config
+  ];
+
+  buildInputs = [
+    blas
+    lapack
+  ];
+
+  cmakeDir = "../cpp";
+
+  cmakeFlags = [
+    # Prefer finding BLAS and LAPACK via pkg-config.
+    # Avoid using the Accelerate.framework from the Darwin SDK.
+    # Also, avoid mistaking BLAS for LAPACK.
+    (lib.cmakeBool "BLA_PREFER_PKGCONFIG" true)
+    (lib.cmakeFeature "CMAKE_INSTALL_LIBDIR" "lib")
+    (lib.cmakeFeature "CMAKE_INSTALL_INCLUDEDIR" "include")
+  ];
+
+  passthru.tests = {
+    # Unlike hasPkgConfigModules, also resolve Requires via --exists and --cflags --libs.
+    pkg-config =
+      runCommand "${finalAttrs.pname}-pkg-config-test"
+        {
+          nativeBuildInputs = [ pkg-config ];
+          buildInputs = [ finalAttrs.finalPackage ];
+        }
+        ''
+          pkg-config --exists basix
+          pkg-config --cflags --libs basix
+          touch $out
+        '';
+    cmake-config = testers.hasCmakeConfigModules {
+      package = finalAttrs.finalPackage;
+    };
+  };
+
+  meta = {
+    homepage = "https://fenicsproject.org";
+    downloadPage = "https://github.com/fenics/basix";
+    description = "Finite element definition and tabulation runtime library";
+    changelog = "https://github.com/fenics/basix/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.mit;
+    platforms = lib.platforms.unix;
+    pkgConfigModules = [ "basix" ];
+    cmakeConfigModules = [ "Basix" ];
+    maintainers = with lib.maintainers; [ qbisi ];
+  };
+})
