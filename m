From: "Silvan Mosberger" <infinisil@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.zeep: fix build
Date: Thu, 09 Aug 2018 21:19:10 +0000
Message-ID: <44843.patch.e86d325d8d4f@nixpkgs.nixlore.dev>
In-Reply-To: <44843@nixpkgs.nixlore.dev>
References: <44843@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44843/commits/e86d325d8d4f9e6d2e80aa4b0edf1a1767e71723
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/zeep/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/zeep/default.nix b/pkgs/development/python-modules/zeep/default.nix
index f283479c8de8..b14e0226d732 100644
--- a/pkgs/development/python-modules/zeep/default.nix
+++ b/pkgs/development/python-modules/zeep/default.nix
@@ -20,6 +20,7 @@
 , pytestcov
 , requests-mock
 , tornado
+, attrs
 }:
 
 buildPythonPackage rec {
@@ -32,6 +33,7 @@ buildPythonPackage rec {
   };
 
   propagatedBuildInputs = [
+    attrs
     appdirs
     cached-property
     defusedxml
