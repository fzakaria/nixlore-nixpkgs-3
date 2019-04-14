From: "montag451" <montag451@laposte.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] Cosmetic changes
Date: Sun, 14 Apr 2019 11:35:07 +0000
Message-ID: <59466.patch.767ddae15df1@nixpkgs.nixlore.dev>
In-Reply-To: <59466@nixpkgs.nixlore.dev>
References: <59466@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59466/commits/767ddae15df11f266b69412ee45ff398cce5d24f
X-GitHub-Login: montag451
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/humanfriendly/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/humanfriendly/default.nix b/pkgs/development/python-modules/humanfriendly/default.nix
index 818e99fb0db4..9a6ed2011646 100644
--- a/pkgs/development/python-modules/humanfriendly/default.nix
+++ b/pkgs/development/python-modules/humanfriendly/default.nix
@@ -1,4 +1,4 @@
-{ stdenv
+{ lib
 , pythonOlder
 , buildPythonPackage
 , fetchPypi
@@ -21,9 +21,9 @@ buildPythonPackage rec {
   # build this package so we have to disable the test suite :(
   doCheck = false;
 
-  meta = with stdenv.lib; {
+  meta = with lib; {
     description = "Human friendly output for text interfaces using Python";
-    homepage = https://pypi.org/project/humanfriendly/;
+    homepage = https://humanfriendly.readthedocs.io/;
     license = licenses.mit;
     maintainers = with maintainers; [ montag451 ];
   };
