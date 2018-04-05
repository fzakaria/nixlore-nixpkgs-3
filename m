From: "Matthias Beyer" <mail@beyermatthias.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/15] fixup! pythonPackages.Babel: Move package
Date: Thu, 05 Apr 2018 10:24:19 +0000
Message-ID: <38456.patch.840413739c2c@nixpkgs.nixlore.dev>
In-Reply-To: <38456@nixpkgs.nixlore.dev>
References: <38456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38456/commits/840413739c2c8ff1ba7065b1dfe4a7d73d2af93f
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/Babel/default.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/Babel/default.nix b/pkgs/development/python-modules/Babel/default.nix
index 06c0ec7079db..a7ea5a586f70 100644
--- a/pkgs/development/python-modules/Babel/default.nix
+++ b/pkgs/development/python-modules/Babel/default.nix
@@ -1,4 +1,4 @@
-{ stdenv, fetchPypi, buildPythonPackage }:
+{ stdenv, fetchPypi, buildPythonPackage, pythonPackages }:
 
 buildPythonPackage rec {
   pname = "Babel";
@@ -9,14 +9,14 @@ buildPythonPackage rec {
     sha256 = "050zyi300wsyqq1cj0ajrskb5kkv0wxblz124g9yv4s3vmpwpr4c";
   };
 
-  buildInputs = with self; [ pytest freezegun ];
-  propagatedBuildInputs = with self; [ pytz ];
+  buildInputs = with pythonPackages; [ pytest freezegun ];
+  propagatedBuildInputs = with pythonPackages; [ pytz ];
 
-  meta = {
+  meta = with stdenv.lib; {
     homepage = http://babel.edgewall.org;
     description = "A collection of tools for internationalizing Python applications";
     license = licenses.bsd3;
-    maintainers = with maintainers; [ garbas ];
+    maintainers = [ garbas ];
   };
 }
 
