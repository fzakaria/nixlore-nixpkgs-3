From: "Guilhem Saurel" <guilhem.saurel@laas.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python3Packages.safelz4: 0.3.0 -> 0.3.1
Date: Sun, 13 Dec 2026 11:09:09 +0000
Message-ID: <601803.patch.3c4e71137ebd@nixpkgs.nixlore.dev>
In-Reply-To: <601803@nixpkgs.nixlore.dev>
References: <601803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601803/commits/3c4e71137ebd25a253632e73341b981d4e2d3842
X-GitHub-Login: nim65s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/LVivona/safelz4/compare/v0.3.0...v0.3.1
---
 pkgs/development/python-modules/safelz4/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/safelz4/default.nix b/pkgs/development/python-modules/safelz4/default.nix
index 18b1c8c1b31c..f73539b90450 100644
--- a/pkgs/development/python-modules/safelz4/default.nix
+++ b/pkgs/development/python-modules/safelz4/default.nix
@@ -13,19 +13,19 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "safelz4";
-  version = "0.3.0";
+  version = "0.3.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "LVivona";
     repo = "safelz4";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-f9NSeY49jmurNbaxl9wH12Y1KeZxitIYerpUJXXHznk=";
+    hash = "sha256-JfwN2aLGRz3pytE2ha9WVL6ZoTA8vDASL3F+pCU8P9c=";
   };
 
   cargoDeps = rustPlatform.fetchCargoVendor {
     inherit (finalAttrs) pname version src;
-    hash = "sha256-K+DGRk1fWmEAWG2vtNQNSBNXX7vsVxSh0mZy7vQ/nNU=";
+    hash = "sha256-tlx1P/Ks3TSCBqFniGaxS+jwql1IGJZneeNN6ycDSac=";
   };
 
   build-system = [
