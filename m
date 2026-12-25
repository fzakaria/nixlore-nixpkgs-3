From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.esper: 3.7 -> 3.9
Date: Fri, 25 Dec 2026 22:56:26 +0000
Message-ID: <607427.patch.2400000376b7@nixpkgs.nixlore.dev>
In-Reply-To: <607427@nixpkgs.nixlore.dev>
References: <607427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607427/commits/2400000376b7cbe25b60b7ba5e492b0f42776f0d
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/esper/default.nix | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/esper/default.nix b/pkgs/development/python-modules/esper/default.nix
index ed0dcde557d8..a202f772710e 100644
--- a/pkgs/development/python-modules/esper/default.nix
+++ b/pkgs/development/python-modules/esper/default.nix
@@ -8,16 +8,21 @@
 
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
 
+  postPatch = ''
+   substituteInPlace pyproject.toml \
+     --replace-fail "flit_core >=3.2,<4" "flit_core"
+  '';
+
   build-system = [ flit-core ];
 
   nativeCheckInputs = [ pytestCheckHook ];
