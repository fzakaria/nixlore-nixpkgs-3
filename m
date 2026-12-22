From: "Cursor Agent" <cursoragent@cursor.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/19] python3Packages.firedrake-rtree: init at 2026.3.0
Date: Tue, 22 Dec 2026 14:24:23 +0000
Message-ID: <605994.patch.c09a32335b16@nixpkgs.nixlore.dev>
In-Reply-To: <605994@nixpkgs.nixlore.dev>
References: <605994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605994/commits/c09a32335b16c554c9e58f61120a467aa99ea9ea
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261222142423.zt9_bEGTrkej8dpgJQrtbBX32tALpXdcLnjnRZo16fM@z>

Homepage: https://github.com/firedrakeproject/firedrake-rtree
Assisted-by: Antigravity (Gemini 4 Neon)
Co-authored-by: qbisicwate <qbisicwate@gmail.com>
---
 .../firedrake-rtree/default.nix               | 66 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 68 insertions(+)
 create mode 100644 pkgs/development/python-modules/firedrake-rtree/default.nix

diff --git a/pkgs/development/python-modules/firedrake-rtree/default.nix b/pkgs/development/python-modules/firedrake-rtree/default.nix
new file mode 100644
index 000000000000..0606ebd5254a
--- /dev/null
+++ b/pkgs/development/python-modules/firedrake-rtree/default.nix
@@ -0,0 +1,66 @@
+{
+  lib,
+  stdenv,
+  buildPythonPackage,
+  fetchFromGitHub,
+  cargo,
+  rustc,
+  rustPlatform,
+  cffi,
+  libiconv,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "firedrake-rtree";
+  version = "2026.3.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "firedrakeproject";
+    repo = "firedrake-rtree";
+    tag = finalAttrs.version;
+    hash = "sha256-kJHErl+hx4hSJ0RiEsp+7DU8WdaSNyPoHUfeMExUCTE=";
+  };
+
+  # Avoid top-level site-packages collisions with LICENSE and README.md
+  postPatch = ''
+    substituteInPlace pyproject.toml \
+      --replace-fail 'format = ["sdist", "wheel"]' 'format = ["sdist"]'
+  '';
+
+  cargoDeps = rustPlatform.fetchCargoVendor {
+    inherit (finalAttrs) pname version src;
+    hash = "sha256-cnYHSiB3mNWPm/+ASlU2Htz9g3YT1INM3ecjyjo1E8s=";
+  };
+
+  nativeBuildInputs = [
+    cargo
+    rustc
+    rustPlatform.cargoSetupHook
+    rustPlatform.maturinBuildHook
+  ];
+
+  build-system = [
+    cffi
+  ];
+
+  buildInputs = lib.optionals stdenv.hostPlatform.isDarwin [
+    libiconv
+  ];
+
+  dependencies = [
+    cffi
+  ];
+
+  pythonImportsCheck = [
+    "firedrake_rtree"
+  ];
+
+  meta = {
+    description = "C API for spatial indexing using interval trees and R-trees";
+    homepage = "https://github.com/firedrakeproject/firedrake-rtree";
+    changelog = "https://github.com/firedrakeproject/firedrake-rtree/releases/tag/${finalAttrs.version}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ qbisi ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 093585a6c842..b46cfa7657c5 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -6315,6 +6315,8 @@ self: super: with self; {
 
   firedrake-fiat = callPackage ../development/python-modules/firedrake-fiat { };
 
+  firedrake-rtree = callPackage ../development/python-modules/firedrake-rtree { };
+
   firedrake-ufl = callPackage ../development/python-modules/firedrake-ufl { };
 
   fireflyalgorithm = callPackage ../development/python-modules/fireflyalgorithm { };
