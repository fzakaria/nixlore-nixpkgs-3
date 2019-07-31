From: "Changlin Li" <mail@changlinli.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/10] Use gccStdenv instead of stdenv
Date: Wed, 31 Jul 2019 02:19:11 +0000
Message-ID: <65619.patch.7a92e77ecac0@nixpkgs.nixlore.dev>
In-Reply-To: <65619@nixpkgs.nixlore.dev>
References: <65619@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65619/commits/7a92e77ecac041e38e1ae3565e2a1951e9748709
X-GitHub-Login: changlinli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This uses a standard library function instead of a custom override
---
 pkgs/applications/science/logic/ls4/default.nix | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/science/logic/ls4/default.nix b/pkgs/applications/science/logic/ls4/default.nix
index 685a7911eec3..536d267a50f7 100644
--- a/pkgs/applications/science/logic/ls4/default.nix
+++ b/pkgs/applications/science/logic/ls4/default.nix
@@ -1,6 +1,9 @@
-{ zlib, gcc, stdenv, fetchFromGitHub, overrideCC }:
+{ zlib, gcc, fetchFromGitHub, gccStdenv }:
 
-(overrideCC stdenv gcc).mkDerivation rec {
+# We require GCC because the source code uses GCC specific features that e.g.
+# clang lacks, which causes a build failure on darwin (where clang is the C
+# compiler provided by stdenv).
+gccStdenv.mkDerivation rec {
   pname = "ls4";
 
   version = "unstable-2019-07-31";
@@ -28,7 +31,7 @@
     sha256 = "11j34qia9pb9jqfqggzpypi7y6bq7pdhx9pvl845n9cysc8zsdfj";
   };
 
-  meta = with stdenv.lib; {
+  meta = with gccStdenv.lib; {
     description = "A solver for temporal logic, in particular a PLTL-prover based on labelled superposition with partial model guidance. Based off of minisat";
     homepage = "https://github.com/quickbeam123/ls4";
     license = licenses.mit;
