From: "Augustin Trancart" <augustin.trancart@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.affine: 2.4.0 -> 3.0.1
Date: Wed, 23 Dec 2026 00:29:59 +0000
Message-ID: <606222.patch.8f658e2df707@nixpkgs.nixlore.dev>
In-Reply-To: <606222@nixpkgs.nixlore.dev>
References: <606222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606222/commits/8f658e2df70758a574eaab005edd560858a96838
X-GitHub-Login: autra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/affine/default.nix | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/affine/default.nix b/pkgs/development/python-modules/affine/default.nix
index 019eeaab5f6d..32ecfff7431e 100644
--- a/pkgs/development/python-modules/affine/default.nix
+++ b/pkgs/development/python-modules/affine/default.nix
@@ -4,20 +4,23 @@
   fetchPypi,
   flit-core,
   pytestCheckHook,
+
+  attrs,
 }:
 
 buildPythonPackage rec {
   pname = "affine";
-  version = "2.4.0";
+  version = "3.0.1";
 
   pyproject = true;
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-ok2BjWqDbBMZdtIvjCe408oy0K9kwdjSnet7r6TaHuo=";
+    hash = "sha256-4bPDjF1NPvUCShgqbRvx4MUasiGCV4HHQa600MB5p+I=";
   };
 
   nativeBuildInputs = [ flit-core ];
+  dependencies = [ attrs ];
 
   nativeCheckInputs = [ pytestCheckHook ];
 
