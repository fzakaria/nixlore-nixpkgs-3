From: "qbisicwate" <qbisicwate@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 19/24] python3Packages.firedrake-rtree: exclude LICENSE and README.md from wheel root
Date: Tue, 22 Dec 2026 14:24:30 +0000
Message-ID: <605994.patch.9d7d0f6357be@nixpkgs.nixlore.dev>
In-Reply-To: <605994@nixpkgs.nixlore.dev>
References: <605994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605994/commits/9d7d0f6357be3bb20f6b5de3807091333c7a5351
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261222142430.hk1s7DJrffJZTNt_5TQFvGXx_0ThLTLyrGGJkWGMp2E@z>

Restrict these files to the source distribution instead of deleting them
after installation, so that neither the exported wheel nor RECORD
contains top-level LICENSE or README.md files.
---
 .../python-modules/firedrake-rtree/default.nix      | 13 +++++++------
 1 file changed, 7 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/firedrake-rtree/default.nix b/pkgs/development/python-modules/firedrake-rtree/default.nix
index 01dec3b7aefb..ce0f3474cf89 100644
--- a/pkgs/development/python-modules/firedrake-rtree/default.nix
+++ b/pkgs/development/python-modules/firedrake-rtree/default.nix
@@ -3,7 +3,6 @@
   stdenv,
   buildPythonPackage,
   fetchFromGitHub,
-  python,
   cargo,
   rustc,
   rustPlatform,
@@ -23,6 +22,13 @@ buildPythonPackage (finalAttrs: {
     hash = "sha256-kJHErl+hx4hSJ0RiEsp+7DU8WdaSNyPoHUfeMExUCTE=";
   };
 
+  # Avoid top-level site-packages collisions with LICENSE and README.md
+  postPatch = ''
+    substituteInPlace pyproject.toml \
+      --replace-fail '{ path = "LICENSE", format = ["sdist", "wheel"] }' '{ path = "LICENSE", format = ["sdist"] }' \
+      --replace-fail '{ path = "README.md", format = ["sdist", "wheel"] }' '{ path = "README.md", format = ["sdist"] }'
+  '';
+
   cargoDeps = rustPlatform.fetchCargoVendor {
     inherit (finalAttrs) pname version src;
     hash = "sha256-cnYHSiB3mNWPm/+ASlU2Htz9g3YT1INM3ecjyjo1E8s=";
@@ -47,11 +53,6 @@ buildPythonPackage (finalAttrs: {
     cffi
   ];
 
-  # Avoid top-level site-packages collisions with LICENSE and README.md
-  postInstall = ''
-    rm -f $out/${python.sitePackages}/{LICENSE,README.md}
-  '';
-
   pythonImportsCheck = [
     "firedrake_rtree"
   ];
