From: "Profpatsch" <mail@profpatsch.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pythonPackages.rlp: revert to working 0.6.0
Date: Mon, 25 Jun 2018 08:57:04 +0000
Message-ID: <42556.patch.367a7ae138b5@nixpkgs.nixlore.dev>
In-Reply-To: <42556@nixpkgs.nixlore.dev>
References: <42556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42556/commits/367a7ae138b55193d4ddea60940d01f2b10a5cb0
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It is required by electrum.
---
 pkgs/development/python-modules/rlp/default.nix | 9 ++++-----
 1 file changed, 4 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/rlp/default.nix b/pkgs/development/python-modules/rlp/default.nix
index fd4816c3bb57..87a59cf73975 100644
--- a/pkgs/development/python-modules/rlp/default.nix
+++ b/pkgs/development/python-modules/rlp/default.nix
@@ -1,15 +1,15 @@
-{ lib, fetchPypi, buildPythonPackage, pytest, hypothesis }:
+{ lib, fetchPypi, buildPythonPackage, pytest }:
 
 buildPythonPackage rec {
   pname = "rlp";
-  version = "1.0.1";
+  version = "0.6.0";
 
   src = fetchPypi {
     inherit pname version;
-    sha256 = "492c11b18e89af42f98e96bca7671ffee4ad4cf5e69ea23b4d2221157d81b512";
+    sha256 = "0d3gx4mp8q4z369s5yk1n9c55sgfw9fidbwqxq67d6s7l45rm1w7";
   };
 
-  checkInputs = [ pytest hypothesis ];
+  checkInputs = [ pytest ];
   propagatedBuildInputs = [ ];
 
   meta = {
@@ -17,6 +17,5 @@ buildPythonPackage rec {
     homepage = "https://github.com/ethereum/pyrlp";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ gebner ];
-    broken = true; # Requires a chain of unpackaged dependencies.
   };
 }
