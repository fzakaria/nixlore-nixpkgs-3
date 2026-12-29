From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.frilouz: use unittestHook, finalAttrs
Date: Tue, 29 Dec 2026 22:46:31 +0000
Message-ID: <609182.patch.9c7e2a15af10@nixpkgs.nixlore.dev>
In-Reply-To: <609182@nixpkgs.nixlore.dev>
References: <609182@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609182/commits/9c7e2a15af106f921d420299757af19127a7a975
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/frilouz/default.nix        | 20 +++++++++----------
 1 file changed, 9 insertions(+), 11 deletions(-)

diff --git a/pkgs/development/python-modules/frilouz/default.nix b/pkgs/development/python-modules/frilouz/default.nix
index eab6585d53e8..cf8483725ba4 100644
--- a/pkgs/development/python-modules/frilouz/default.nix
+++ b/pkgs/development/python-modules/frilouz/default.nix
@@ -4,10 +4,11 @@
   buildPythonPackage,
   fetchFromGitHub,
   setuptools,
+  unittestCheckHook,
   isPy3k,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "frilouz";
   version = "0.0.2";
   pyproject = true;
@@ -17,21 +18,18 @@ buildPythonPackage rec {
   src = fetchFromGitHub {
     owner = "QuantStack";
     repo = "frilouz";
-    rev = version;
+    tag = finalAttrs.version;
     hash = "sha256-PDZWgnbo9qtCn1IvAKH/HrgdgFehBGJ4TBmE9Un8WHA=";
   };
 
   build-system = [ setuptools ];
 
-  nativeCheckInputs = [ astunparse ];
+  nativeCheckInputs = [
+    unittestCheckHook
+    astunparse
+  ];
 
-  preCheck = "cd test";
-
-  checkPhase = ''
-    runHook preCheck
-    python -m unittest
-    runHook postCheck
-  '';
+  unittestFlags = [ "--start-directory=test" ];
 
   pythonImportsCheck = [ "frilouz" ];
 
@@ -41,4 +39,4 @@ buildPythonPackage rec {
     license = lib.licenses.bsd3;
     maintainers = with lib.maintainers; [ cpcloud ];
   };
-}
+})
