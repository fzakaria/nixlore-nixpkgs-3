From: "Cursor Agent" <cursoragent@cursor.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/19] basix: init at 0.12.0
Date: Tue, 22 Dec 2026 14:24:16 +0000
Message-ID: <605994.patch.90282b7081a1@nixpkgs.nixlore.dev>
In-Reply-To: <605994@nixpkgs.nixlore.dev>
References: <605994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605994/commits/90282b7081a1fc6c10287aef60d473b29f574adc
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261222142416.-7PjHk3MwAdCfKPoaOxrGuydNb8-re5Eysz82v8Buvc@z>

Build the C++ library from cpp/ so basix.pc and the CMake package are
installed in lib/pkgconfig and lib/cmake.

Co-authored-by: qbisicwate <qbisicwate@gmail.com>
---
 pkgs/by-name/ba/basix/package.nix | 67 +++++++++++++++++++++++++++++++
 1 file changed, 67 insertions(+)
 create mode 100644 pkgs/by-name/ba/basix/package.nix

diff --git a/pkgs/by-name/ba/basix/package.nix b/pkgs/by-name/ba/basix/package.nix
new file mode 100644
index 000000000000..d9d327a2ee52
--- /dev/null
+++ b/pkgs/by-name/ba/basix/package.nix
@@ -0,0 +1,67 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  cmake,
+  pkg-config,
+  blas,
+  lapack,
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
+  strictDeps = true;
+  __structuredAttrs = true;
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
+    pkg-config = testers.hasPkgConfigModules {
+      package = finalAttrs.finalPackage;
+    };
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
