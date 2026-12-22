From: "qbisicwate" <qbisicwate@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 20/27] python3Packages.firedrake-rtree: simplify wheel file exclusion
Date: Tue, 22 Dec 2026 14:24:31 +0000
Message-ID: <605994.patch.be2c9427eeff@nixpkgs.nixlore.dev>
In-Reply-To: <605994@nixpkgs.nixlore.dev>
References: <605994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605994/commits/be2c9427eeff9275c9b35cf7cd898a06bdf6de3e
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/firedrake-rtree/default.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/firedrake-rtree/default.nix b/pkgs/development/python-modules/firedrake-rtree/default.nix
index ce0f3474cf89..0606ebd5254a 100644
--- a/pkgs/development/python-modules/firedrake-rtree/default.nix
+++ b/pkgs/development/python-modules/firedrake-rtree/default.nix
@@ -25,8 +25,7 @@ buildPythonPackage (finalAttrs: {
   # Avoid top-level site-packages collisions with LICENSE and README.md
   postPatch = ''
     substituteInPlace pyproject.toml \
-      --replace-fail '{ path = "LICENSE", format = ["sdist", "wheel"] }' '{ path = "LICENSE", format = ["sdist"] }' \
-      --replace-fail '{ path = "README.md", format = ["sdist", "wheel"] }' '{ path = "README.md", format = ["sdist"] }'
+      --replace-fail 'format = ["sdist", "wheel"]' 'format = ["sdist"]'
   '';
 
   cargoDeps = rustPlatform.fetchCargoVendor {
