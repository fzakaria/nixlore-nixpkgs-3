From: "hensoko" <hensoko@gssws.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.glocaltokens: 0.7.3 -> 2.0.0
Date: Sun, 29 Nov 2026 07:37:37 +0000
Message-ID: <594930.patch.ced433f2063e@nixpkgs.nixlore.dev>
In-Reply-To: <594930@nixpkgs.nixlore.dev>
References: <594930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594930/commits/ced433f2063e523e49291435835afcf671b721d6
X-GitHub-Login: hensoko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/glocaltokens/default.nix           | 11 +++++++----
 1 file changed, 7 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/glocaltokens/default.nix b/pkgs/development/python-modules/glocaltokens/default.nix
index 118ef46fe4d7..3e111ef77e3f 100644
--- a/pkgs/development/python-modules/glocaltokens/default.nix
+++ b/pkgs/development/python-modules/glocaltokens/default.nix
@@ -8,28 +8,29 @@
   hatch-vcs,
 
   # dependencies
+  aiohttp,
   ghome-foyer-api,
   gpsoauth,
   grpcio,
   requests,
-  simplejson,
   zeroconf,
 
   # test dependencies
   pytestCheckHook,
   faker,
+  trustme,
 }:
 
 buildPythonPackage rec {
   pname = "glocaltokens";
-  version = "0.7.6";
+  version = "2.0.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "leikoilja";
     repo = "glocaltokens";
     tag = "v${version}";
-    hash = "sha256-+7HpyZUumu1r/UXM4awckjTkpVbCz7MsAJOp2JiJzho=";
+    hash = "sha256-u8ebqiafuf+4xq4GyMpvcH6yAEE8Ui/gmgrQ6TzpEd0=";
   };
 
   build-system = [
@@ -38,22 +39,24 @@ buildPythonPackage rec {
   ];
 
   dependencies = [
+    aiohttp
     ghome-foyer-api
     gpsoauth
     grpcio
     requests
-    simplejson
     zeroconf
   ];
 
   nativeCheckInputs = [
     pytestCheckHook
     faker
+    trustme
   ];
 
   pythonImportsCheck = [
     "glocaltokens"
     "glocaltokens.client"
+    "glocaltokens.exceptions"
     "glocaltokens.scanner"
   ];
 
