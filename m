From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.uncertainties: use finalAttrs
Date: Wed, 30 Dec 2026 17:02:31 +0000
Message-ID: <609503.patch.acb00eca0394@nixpkgs.nixlore.dev>
In-Reply-To: <609503@nixpkgs.nixlore.dev>
References: <609503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609503/commits/acb00eca03948cb10ad9e98f5151c0ce88babeba
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/uncertainties/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/uncertainties/default.nix b/pkgs/development/python-modules/uncertainties/default.nix
index 346885fdbe14..82a246e65bf3 100644
--- a/pkgs/development/python-modules/uncertainties/default.nix
+++ b/pkgs/development/python-modules/uncertainties/default.nix
@@ -15,7 +15,7 @@
   scipy,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "uncertainties";
   version = "3.2.4";
   pyproject = true;
@@ -23,7 +23,7 @@ buildPythonPackage rec {
   src = fetchFromGitHub {
     owner = "lmfit";
     repo = "uncertainties";
-    tag = version;
+    tag = finalAttrs.version;
     hash = "sha256-XfEiE27azEBNCZ6sIBncJI1cYocoXwgxEkclVgR5O34=";
   };
 
@@ -38,7 +38,7 @@ buildPythonPackage rec {
     pytestCheckHook
     scipy
   ]
-  ++ optional-dependencies.arrays;
+  ++ finalAttrs.passthru.optional-dependencies.arrays;
 
   disabledTests = [
     # Flaky tests, see: https://github.com/lmfit/uncertainties/issues/343
@@ -56,4 +56,4 @@ buildPythonPackage rec {
     ];
     license = lib.licenses.bsd3;
   };
-}
+})
