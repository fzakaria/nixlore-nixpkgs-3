From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 015/100] python3Packages.esper: 3.7 -> 3.9
Date: Mon, 28 Dec 2026 00:54:51 +0000
Message-ID: <608285.patch.fef374dc3783@nixpkgs.nixlore.dev>
In-Reply-To: <608285@nixpkgs.nixlore.dev>
References: <608285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608285/commits/fef374dc3783622ce397571a3a8439ad7b092d96
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/esper/default.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/esper/default.nix b/pkgs/development/python-modules/esper/default.nix
index ed0dcde557d8..5219d8183744 100644
--- a/pkgs/development/python-modules/esper/default.nix
+++ b/pkgs/development/python-modules/esper/default.nix
@@ -8,18 +8,20 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "esper";
-  version = "3.7";
+  version = "3.9";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "benmoran56";
     repo = "esper";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-dOeF1CyWcR1wLjO0rTjBq6piJN8QXae4dBK4akdQIjk=";
+    hash = "sha256-DX1Q8MZ0k9a2PBFqjZJyK/CV4zGB8mttfqspgPYKnu0=";
   };
 
   build-system = [ flit-core ];
 
+  pythonRelaxBuildSystem = [ "flit-core" ];
+
   nativeCheckInputs = [ pytestCheckHook ];
   pythonImportsCheck = [ "esper" ];
 
