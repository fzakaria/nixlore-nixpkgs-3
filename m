From: "hensoko" <hensoko@gssws.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.glocaltokens: 0.7.3 -> 2.0.0
Date: Sun, 29 Nov 2026 07:37:37 +0000
Message-ID: <594930.patch.d954d2039242@nixpkgs.nixlore.dev>
In-Reply-To: <594930@nixpkgs.nixlore.dev>
References: <594930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594930/commits/d954d20392428a13876788f45cd2838d4d154990
X-GitHub-Login: hensoko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/glocaltokens/default.nix      | 16 +++++++++++-----
 1 file changed, 11 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/glocaltokens/default.nix b/pkgs/development/python-modules/glocaltokens/default.nix
index 118ef46fe4d7..1a257471b788 100644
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
@@ -38,22 +39,27 @@ buildPythonPackage rec {
   ];
 
   dependencies = [
+    aiohttp
     ghome-foyer-api
     gpsoauth
     grpcio
     requests
-    simplejson
-    zeroconf
   ];
 
+  optional-dependencies = {
+    discovery = [ zeroconf ];
+  };
+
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
 
