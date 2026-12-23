From: "Michael Daniels" <mdaniels5757@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.python-sbom-backend: 0.1.1 -> 0.1.2
Date: Wed, 23 Dec 2026 04:24:20 +0000
Message-ID: <606268.patch.32f9c5beeeaf@nixpkgs.nixlore.dev>
In-Reply-To: <606268@nixpkgs.nixlore.dev>
References: <606268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606268/commits/32f9c5beeeaf6c610ab7fa225baaa87fd26af1e4
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/tox-dev/python-sbom/compare/python-sbom-backend/0.1.1...python-sbom-backend/0.1.2
---
 .../python-modules/python-sbom-backend/default.nix        | 8 +++-----
 1 file changed, 3 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/python-sbom-backend/default.nix b/pkgs/development/python-modules/python-sbom-backend/default.nix
index acb478e472f5..c16524a1d2f0 100644
--- a/pkgs/development/python-modules/python-sbom-backend/default.nix
+++ b/pkgs/development/python-modules/python-sbom-backend/default.nix
@@ -6,27 +6,25 @@
   pytest-mock,
   pytestCheckHook,
   python-sbom,
-  uv-build,
 }:
 
 buildPythonPackage (finalAttrs: {
   pname = "python-sbom-backend";
-  version = "0.1.1";
+  version = "0.1.2";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "tox-dev";
     repo = "python-sbom";
     tag = "python-sbom-backend/${finalAttrs.version}";
-    hash = "sha256-4cHWuOm3nABz8Kx0XCG9GwZsdusHzFv17CMDZrwJvjc=";
+    hash = "sha256-ZwOqMDjKfJu6zWKKFa9ekp+lMjOXFjzvsU0ZMUksq0g=";
   };
 
   sourceRoot = "${finalAttrs.src.name}/python-sbom-backend";
 
-  build-system = [ uv-build ];
+  build-system = [ flit-core ];
 
   nativeCheckInputs = [
-    flit-core
     pytest-mock
     pytestCheckHook
   ];
