From: "qbisi" <qbisicwate@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/23] python3Packages.firedrake-rtree: init at 2026.3.0
Date: Tue, 22 Dec 2026 14:24:19 +0000
Message-ID: <605994.patch.c2f1f570f324@nixpkgs.nixlore.dev>
In-Reply-To: <605994@nixpkgs.nixlore.dev>
References: <605994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605994/commits/c2f1f570f3249f75f5606a0633fb99a239103a30
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261222142419.mKp69uTvMu7C1Tnn2TbbhF6UcKeNPoR3qmNX7aVGc8Q@z>

Homepage: https://github.com/firedrakeproject/firedrake-rtree
Assisted-by: Antigravity (Gemini 4 Neon)
---
 .../firedrake-rtree/default.nix               | 66 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 68 insertions(+)
 create mode 100644 pkgs/development/python-modules/firedrake-rtree/default.nix

diff --git a/pkgs/development/python-modules/firedrake-rtree/default.nix b/pkgs/development/python-modules/firedrake-rtree/default.nix
new file mode 100644
index 000000000000..01dec3b7aefb
--- /dev/null
+++ b/pkgs/development/python-modules/firedrake-rtree/default.nix
@@ -0,0 +1,66 @@
+{
+  lib,
+  stdenv,
+  buildPythonPackage,
+  fetchFromGitHub,
+  python,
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
+  # Avoid top-level site-packages collisions with LICENSE and README.md
+  postInstall = ''
+    rm -f $out/${python.sitePackages}/{LICENSE,README.md}
+  '';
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
index 7cf933c96562..9269e191cf4a 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -6303,6 +6303,8 @@ self: super: with self; {
 
   firedrake-fiat = callPackage ../development/python-modules/firedrake-fiat { };
 
+  firedrake-rtree = callPackage ../development/python-modules/firedrake-rtree { };
+
   firedrake-ufl = callPackage ../development/python-modules/firedrake-ufl { };
 
   fireflyalgorithm = callPackage ../development/python-modules/fireflyalgorithm { };
