From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] python3Pacakges.adext: migrate to finalAttrs
Date: Thu, 17 Dec 2026 08:25:18 +0000
Message-ID: <603571.patch.571c4bf4b7f9@nixpkgs.nixlore.dev>
In-Reply-To: <603571@nixpkgs.nixlore.dev>
References: <603571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603571/commits/571c4bf4b7f9b3f34a65e5306f156321ca227df7
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261217082518.Bo8ImWLXPhsuGWwSq9pTOD3WLTDIX3s3BtUJyzUFJV8@z>

---
 pkgs/development/python-modules/adext/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/adext/default.nix b/pkgs/development/python-modules/adext/default.nix
index 2c4711e1bbd5..33a44161d12b 100644
--- a/pkgs/development/python-modules/adext/default.nix
+++ b/pkgs/development/python-modules/adext/default.nix
@@ -7,7 +7,7 @@
   pytestCheckHook,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "adext";
   version = "0.4.9";
   pyproject = true;
@@ -15,7 +15,7 @@ buildPythonPackage rec {
   src = fetchFromGitHub {
     owner = "ajschmidt8";
     repo = "adext";
-    tag = "v${version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-ZGAVeE7p6wiwFwB1vt3gtuTVRaQgH76b6+4WOUPeT1I=";
   };
 
@@ -30,8 +30,8 @@ buildPythonPackage rec {
   meta = {
     description = "Python extension for AlarmDecoder";
     homepage = "https://github.com/ajschmidt8/adext";
-    changelog = "https://github.com/ajschmidt8/adext/releases/tag/${src.tag}";
+    changelog = "https://github.com/ajschmidt8/adext/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ fab ];
   };
-}
+})
