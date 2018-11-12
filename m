From: "Frederik Rietdijk" <fridh@fridh.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 076/100] python: rsa: 3.4.2 -> 4.0
Date: Mon, 12 Nov 2018 13:20:28 +0000
Message-ID: <50269.patch.5c841345a026@nixpkgs.nixlore.dev>
In-Reply-To: <50269@nixpkgs.nixlore.dev>
References: <50269@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50269/commits/5c841345a0264262b6e050e50ef15055165f5513
X-GitHub-Login: Synthetica9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/rsa/default.nix | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/rsa/default.nix b/pkgs/development/python-modules/rsa/default.nix
index 82eedf70cb09..c062aad4c4be 100644
--- a/pkgs/development/python-modules/rsa/default.nix
+++ b/pkgs/development/python-modules/rsa/default.nix
@@ -3,18 +3,19 @@
 , fetchPypi
 , unittest2
 , pyasn1
+, mock
 }:
 
 buildPythonPackage rec {
   pname = "rsa";
-  version = "3.4.2";
+  version = "4.0";
 
   src = fetchPypi {
     inherit pname version;
-    sha256 = "1dcxvszbikgzh99ybdc7jq0zb9wspy2ds8z9mjsqiyv3q884xpr5";
+    sha256 = "1a836406405730121ae9823e19c6e806c62bbad73f890574fff50efa4122c487";
   };
 
-  nativeBuildInputs = [ unittest2 ];
+  checkInputs = [ unittest2 mock ];
   propagatedBuildInputs = [ pyasn1 ];
 
   meta = with stdenv.lib; {
