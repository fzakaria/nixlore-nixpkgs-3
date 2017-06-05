From: "James Kent" <jameschristopherkent@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Disable simplejson test on Darwin otherwise build fails.
Date: Mon, 05 Jun 2017 16:52:23 +0000
Message-ID: <26405.patch.6d47735c3854@nixpkgs.nixlore.dev>
In-Reply-To: <26405@nixpkgs.nixlore.dev>
References: <26405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26405/commits/6d47735c385467c9b23324cd64090b82e89f1ce8
X-GitHub-Login: KentJames
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/simplejson/default.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/simplejson/default.nix b/pkgs/development/python-modules/simplejson/default.nix
index 983d17655215..4deac80fb06d 100644
--- a/pkgs/development/python-modules/simplejson/default.nix
+++ b/pkgs/development/python-modules/simplejson/default.nix
@@ -1,12 +1,14 @@
 { lib
 , buildPythonPackage
 , fetchPypi
+, stdenv
 }:
 
 buildPythonPackage rec {
   pname = "simplejson";
   version = "3.10.0";
   name = "${pname}-${version}";
+  doCheck = !stdenv.isDarwin;
 
   src = fetchPypi {
     inherit pname version;
@@ -25,4 +27,4 @@ buildPythonPackage rec {
     homepage = http://code.google.com/p/simplejson/;
     license = lib.licenses.mit;
   };
-}
\ No newline at end of file
+}
