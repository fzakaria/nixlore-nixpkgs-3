From: "Mario Rodas" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] pythonPackages.sqlparse: 0.2.4 -> 0.3.0
Date: Wed, 10 Apr 2019 09:29:40 +0000
Message-ID: <59259.patch.6aea525e082d@nixpkgs.nixlore.dev>
In-Reply-To: <59259@nixpkgs.nixlore.dev>
References: <59259@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59259/commits/6aea525e082dbcb0823842a01e648f0a351c6c28
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 0606941fa5f988a9423e779b6201eefcf1be5fa8)
---
 pkgs/development/python-modules/sqlparse/default.nix | 8 ++------
 1 file changed, 2 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/sqlparse/default.nix b/pkgs/development/python-modules/sqlparse/default.nix
index 5858779b86ba..4fe22701b45e 100644
--- a/pkgs/development/python-modules/sqlparse/default.nix
+++ b/pkgs/development/python-modules/sqlparse/default.nix
@@ -2,16 +2,15 @@
 , buildPythonPackage
 , fetchPypi
 , pytest
-, isPy3k
 }:
 
 buildPythonPackage rec {
   pname = "sqlparse";
-  version = "0.2.4";
+  version = "0.3.0";
 
   src = fetchPypi {
     inherit pname version;
-    sha256 = "ce028444cfab83be538752a2ffdb56bc417b7784ff35bb9a3062413717807dec";
+    sha256 = "7c3dca29c022744e95b547e867cee89f4fce4373f3549ccd8797d8eb52cdb873";
   };
 
   checkInputs = [ pytest ];
@@ -19,9 +18,6 @@ buildPythonPackage rec {
     py.test
   '';
 
-  # Package supports 3.x, but tests are clearly 2.x only.
-  doCheck = !isPy3k;
-
   meta = with stdenv.lib; {
     description = "Non-validating SQL parser for Python";
     longDescription = ''
