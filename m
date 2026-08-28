From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 027/100] python3Packages.pythonegardia: modernize
Date: Fri, 28 Aug 2026 20:54:53 +0000
Message-ID: <557507.patch.bf1416d43551@nixpkgs.nixlore.dev>
In-Reply-To: <557507@nixpkgs.nixlore.dev>
References: <557507@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557507/commits/bf1416d43551e64b703bacac461f688896bcba1b
X-GitHub-Login: llakala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260828205453.iuLESWseCVoBLYGFF3U7leQD0DZlrjudWas7p8ErSj0@z>

---
 .../python-modules/pythonegardia/default.nix    | 17 ++++++++++-------
 1 file changed, 10 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/python-modules/pythonegardia/default.nix b/pkgs/development/python-modules/pythonegardia/default.nix
index 57ec1268cdc6..6deb11665a87 100644
--- a/pkgs/development/python-modules/pythonegardia/default.nix
+++ b/pkgs/development/python-modules/pythonegardia/default.nix
@@ -3,26 +3,29 @@
   buildPythonPackage,
   fetchFromGitHub,
   requests,
+  setuptools,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "pythonegardia";
   version = "1.0.52";
-  format = "setuptools";
+  pyproject = true;
 
   src = fetchFromGitHub {
     owner = "jeroenterheerdt";
     repo = "python-egardia";
-    tag = "v${version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-lQ/7tH74MllwFe2kF5OcYSb4rQd+yJU1W6ztG4Z6Y0U=";
   };
 
   postPatch = ''
     substituteInPlace setup.py \
-      --replace-fail "version='1.0.51'," "version='${version}',"
+      --replace-fail "version='1.0.51'," "version='${finalAttrs.version}',"
   '';
 
-  propagatedBuildInputs = [ requests ];
+  build-system = [ setuptools ];
+
+  dependencies = [ requests ];
 
   # Project has no tests, only two test file for manual interaction
   doCheck = false;
@@ -32,8 +35,8 @@ buildPythonPackage rec {
   meta = {
     description = "Python interface with Egardia/Woonveilig alarms";
     homepage = "https://github.com/jeroenterheerdt/python-egardia";
-    changelog = "https://github.com/jeroenterheerdt/python-egardia/releases/tag/v${version}";
+    changelog = "https://github.com/jeroenterheerdt/python-egardia/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ fab ];
   };
-}
+})
