From: "qbisicwate" <qbisicwate@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 15/27] python3Packages.fenics-basix: install basix.pc to lib/pkgconfig
Date: Tue, 22 Dec 2026 14:24:26 +0000
Message-ID: <605994.patch.f6867f3d922e@nixpkgs.nixlore.dev>
In-Reply-To: <605994@nixpkgs.nixlore.dev>
References: <605994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605994/commits/f6867f3d922e843f4f2db580d3798157eeeb8873
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261222142426.O11kFKVnPWtRCW--B5ECJ_qJBgPLkQNkKYPCHoOPqEM@z>

---
 .../python-modules/fenics-basix/default.nix    | 18 ++++++++++++++++++
 1 file changed, 18 insertions(+)

diff --git a/pkgs/development/python-modules/fenics-basix/default.nix b/pkgs/development/python-modules/fenics-basix/default.nix
index c4249fb7c782..c37843751170 100644
--- a/pkgs/development/python-modules/fenics-basix/default.nix
+++ b/pkgs/development/python-modules/fenics-basix/default.nix
@@ -1,6 +1,7 @@
 {
   lib,
   buildPythonPackage,
+  python,
   fetchFromGitHub,
   scikit-build-core,
   nanobind,
@@ -16,6 +17,7 @@
   fenics-ufl,
   pytest-xdist,
   pytestCheckHook,
+  testers,
 }:
 
 buildPythonPackage (finalAttrs: {
@@ -59,6 +61,17 @@ buildPythonPackage (finalAttrs: {
     (lib.cmakeBool "BLA_PREFER_PKGCONFIG" true)
   ];
 
+  postInstall = ''
+    sed -i \
+      -e "s|^prefix=.*|prefix=$out|" \
+      -e 's|^exec_prefix=.*|exec_prefix=''${prefix}|' \
+      -e "s|^libdir=.*|libdir=\''${exec_prefix}/${python.sitePackages}/basix/lib|" \
+      -e "s|^includedir=.*|includedir=\''${prefix}/${python.sitePackages}/basix/include|" \
+      "$out/${python.sitePackages}/basix/lib/pkgconfig/basix.pc"
+    mkdir -p "$out/lib/pkgconfig"
+    ln -s "$out/${python.sitePackages}/basix/lib/pkgconfig/basix.pc" "$out/lib/pkgconfig/basix.pc"
+  '';
+
   pythonImportsCheck = [
     "basix"
   ];
@@ -72,12 +85,17 @@ buildPythonPackage (finalAttrs: {
     pytestCheckHook
   ];
 
+  passthru.tests.pkg-config = testers.hasPkgConfigModules {
+    package = finalAttrs.finalPackage;
+  };
+
   meta = {
     homepage = "https://fenicsproject.org";
     downloadPage = "https://github.com/fenics/basix";
     description = "Finite element definition and tabulation runtime library";
     changelog = "https://github.com/fenics/basix/releases/tag/v${finalAttrs.version}";
     license = lib.licenses.mit;
+    pkgConfigModules = [ "basix" ];
     maintainers = with lib.maintainers; [ qbisi ];
   };
 })
