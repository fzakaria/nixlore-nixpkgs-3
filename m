From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python37Packages.ldap3: 2.5.2 -> 2.6
Date: Tue, 02 Apr 2019 14:10:48 +0000
Message-ID: <58798.patch.6542a4cb8e0a@nixpkgs.nixlore.dev>
In-Reply-To: <58798@nixpkgs.nixlore.dev>
References: <58798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58798/commits/6542a4cb8e0a2262cbdf5a1a8b28baf89831baf8
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/python-modules/ldap3/default.nix | 16 ++++------------
 1 file changed, 4 insertions(+), 12 deletions(-)

diff --git a/pkgs/development/python-modules/ldap3/default.nix b/pkgs/development/python-modules/ldap3/default.nix
index 6fe52f885743..fc5b0b2fe045 100644
--- a/pkgs/development/python-modules/ldap3/default.nix
+++ b/pkgs/development/python-modules/ldap3/default.nix
@@ -1,20 +1,12 @@
 { stdenv, fetchPypi, fetchFromGitHub, buildPythonPackage, pyasn1 }:
 
 buildPythonPackage rec {
-  version = "2.5.2";
   pname = "ldap3";
+  version = "2.6";
 
-## This should work, but 2.5.2 has a weird tarball with empty source files
-## where upstream repository has non-empty ones
-# src = fetchPypi {
-#   inherit pname version;
-#   sha256 = "063dacy01mphc3n7z2qc2avykjavqm1gllkbvy7xzw5ihlqwhrrz";
-# };
-  src = fetchFromGitHub {
-    owner = "cannatag";
-    repo = pname;
-    rev = "v${version}";
-    sha256 = "0p5l4bhy6j2nvvlxz5zvznbaqb72x791v9la2jr2wpwr60mzz9hw";
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "1f0v82584b7gkzrnnnl4fc88w4i73x7cxqbzy0r0bknm33yfwcq5";
   };
 
   propagatedBuildInputs = [ pyasn1 ];
