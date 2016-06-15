From: "rushmorem" <rushmore@webenchanter.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] s3ql: 1.17.1 -> 1.18.1
Date: Wed, 15 Jun 2016 09:45:31 +0000
Message-ID: <16241.patch.c71057c84bc3@nixpkgs.nixlore.dev>
In-Reply-To: <16241@nixpkgs.nixlore.dev>
References: <16241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16241/commits/c71057c84bc3a7c47724c0ad7de17c76de9a6896
X-GitHub-Login: rushmorem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/backup/s3ql/default.nix | 14 +++++++-------
 1 file changed, 7 insertions(+), 7 deletions(-)

diff --git a/pkgs/tools/backup/s3ql/default.nix b/pkgs/tools/backup/s3ql/default.nix
index 9b2adc1d39f9..009a245b5441 100644
--- a/pkgs/tools/backup/s3ql/default.nix
+++ b/pkgs/tools/backup/s3ql/default.nix
@@ -1,23 +1,23 @@
-{ stdenv, fetchurl, python3Packages, sqlite  }:
+{ stdenv, fetchurl, python27Packages, sqlite  }:
 
-python3Packages.buildPythonApplication rec {
+python27Packages.buildPythonApplication rec {
   name = "${pname}-${version}";
   pname = "s3ql";
-  version = "2.17.1";
+  version = "1.18.1";
 
   src = fetchurl {
     url = "https://bitbucket.org/nikratio/${pname}/downloads/${name}.tar.bz2";
-    sha256 = "049vpvvkyia7v4v97rg2l01n43shrdxc1ik38bmjb2q4fvsh1pgx";
+    sha256 = "19bp3cz7by8025dar5d4lnqxyimsn0v10myqykhl4c818g9bi778";
   };
 
-  propagatedBuildInputs = with python3Packages;
-    [ sqlite apsw pycrypto requests2 defusedxml dugong llfuse ];
+  propagatedBuildInputs = with python27Packages;
+    [ sqlite apsw pycrypto pycryptopp requests2 defusedxml dugong llfuse ];
 
   meta = with stdenv.lib; {
     description = "A full-featured file system for online data storage";
     homepage = "https://bitbucket.org/nikratio/s3ql";
     license = licenses.gpl3;
-    maintainers = with maintainers; [ rushmorem ];
+    maintainers = [ maintainers.rushmorem ];
     platforms = platforms.linux;
   };
 }
