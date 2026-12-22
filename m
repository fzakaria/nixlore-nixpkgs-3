From: "qbisicwate" <qbisicwate@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 25/27] ufcx: init at 0.12.0
Date: Tue, 22 Dec 2026 14:24:36 +0000
Message-ID: <605994.patch.b9ea487ddf93@nixpkgs.nixlore.dev>
In-Reply-To: <605994@nixpkgs.nixlore.dev>
References: <605994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605994/commits/b9ea487ddf9322ebe0590607d95e57a27c49c270
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261222142436.ZbSNwF0QoOQzlYsnxdaJiSQePJV5EJqVOTdeJI7lp9E@z>

Package the standalone UFCx interface header from FFCx and share its
version and source with python3Packages.fenics-ffcx.
---
 pkgs/by-name/uf/ufcx/package.nix              | 53 +++++++++++++++++++
 .../python-modules/fenics-ffcx/default.nix    | 11 +---
 2 files changed, 55 insertions(+), 9 deletions(-)
 create mode 100644 pkgs/by-name/uf/ufcx/package.nix

diff --git a/pkgs/by-name/uf/ufcx/package.nix b/pkgs/by-name/uf/ufcx/package.nix
new file mode 100644
index 000000000000..db7a6295b3fc
--- /dev/null
+++ b/pkgs/by-name/uf/ufcx/package.nix
@@ -0,0 +1,53 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  cmake,
+  testers,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "ufcx";
+  version = "0.12.0";
+
+  src = fetchFromGitHub {
+    owner = "fenics";
+    repo = "ffcx";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-XbDuhOvYySShHUcORQH9RorJ77ZuMZDaMdr4hPrJciI=";
+  };
+
+  nativeBuildInputs = [
+    cmake
+  ];
+
+  cmakeDir = "../cmake";
+
+  cmakeFlags = [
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
+    downloadPage = "https://github.com/fenics/ffcx";
+    description = "UFCx interface header for finite element kernels";
+    changelog = "https://github.com/fenics/ffcx/releases/tag/v${finalAttrs.version}";
+    license = with lib.licenses; [
+      unlicense
+      lgpl3Plus
+    ];
+    platforms = lib.platforms.unix;
+    pkgConfigModules = [ "ufcx" ];
+    cmakeConfigModules = [ "ufcx" ];
+    maintainers = with lib.maintainers; [ qbisi ];
+  };
+})
diff --git a/pkgs/development/python-modules/fenics-ffcx/default.nix b/pkgs/development/python-modules/fenics-ffcx/default.nix
index d57744ef9e3b..9ae3dff1cbfe 100644
--- a/pkgs/development/python-modules/fenics-ffcx/default.nix
+++ b/pkgs/development/python-modules/fenics-ffcx/default.nix
@@ -1,7 +1,7 @@
 {
   lib,
   buildPythonPackage,
-  fetchFromGitHub,
+  ufcx,
   setuptools,
   numpy,
   cffi,
@@ -15,16 +15,9 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "fenics-ffcx";
-  version = "0.12.0";
+  inherit (ufcx) version src;
   pyproject = true;
 
-  src = fetchFromGitHub {
-    owner = "fenics";
-    repo = "ffcx";
-    tag = "v${finalAttrs.version}";
-    hash = "sha256-XbDuhOvYySShHUcORQH9RorJ77ZuMZDaMdr4hPrJciI=";
-  };
-
   build-system = [
     setuptools
   ];
