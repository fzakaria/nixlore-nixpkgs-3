From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.imapclient: 4.3.0 -> 5.0.0
Date: Mon, 28 Dec 2026 19:43:49 +0000
Message-ID: <608631.patch.3e34d761e3e1@nixpkgs.nixlore.dev>
In-Reply-To: <608631@nixpkgs.nixlore.dev>
References: <608631@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608631/commits/3e34d761e3e1b71eb71b0371a942929fadcecb07
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/mjs/imapclient/compare/4.3.0...5.0.0

Changelog: https://github.com/mjs/imapclient/releases/tag/5.0.0
---
 pkgs/development/python-modules/imapclient/default.nix | 9 ++-------
 1 file changed, 2 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/python-modules/imapclient/default.nix b/pkgs/development/python-modules/imapclient/default.nix
index d080303d9d8c..a52d4bedf26b 100644
--- a/pkgs/development/python-modules/imapclient/default.nix
+++ b/pkgs/development/python-modules/imapclient/default.nix
@@ -8,14 +8,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "imapclient";
-  version = "4.3.0";
+  version = "5.0.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "mjs";
     repo = "imapclient";
     tag = finalAttrs.version;
-    hash = "sha256-tKlqzUHvvC27Nbv1Go2MJd424JDLUpg5PAnYryl2G+o=";
+    hash = "sha256-J/VXN1A5yZj4WFjWVqlI9tfqdcsBkqvQkUsp5Kq9xXw=";
   };
 
   build-system = [ setuptools ];
@@ -29,11 +29,6 @@ buildPythonPackage (finalAttrs: {
     unset NIX_SSL_CERT_FILE
   '';
 
-  disabledTests = [
-    # only works on Python < 3.11
-    "test_python_38_rejects_connect_timeout"
-  ];
-
   pythonImportsCheck = [
     "imapclient"
     "imapclient.response_types"
