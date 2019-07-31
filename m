From: "Changlin Li" <mail@changlinli.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/10] Fix issues based on comments on PR
Date: Wed, 31 Jul 2019 02:19:04 +0000
Message-ID: <65619.patch.ecb5ad89e8d9@nixpkgs.nixlore.dev>
In-Reply-To: <65619@nixpkgs.nixlore.dev>
References: <65619@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65619/commits/ecb5ad89e8d95a921239ec6020c035e7bf4b3859
X-GitHub-Login: changlinli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

See discussion at https://github.com/NixOS/nixpkgs/pull/65619 for more
details
---
 pkgs/applications/science/logic/ls4/default.nix | 15 +++++++++------
 1 file changed, 9 insertions(+), 6 deletions(-)

diff --git a/pkgs/applications/science/logic/ls4/default.nix b/pkgs/applications/science/logic/ls4/default.nix
index 0c41884ef343..4b7cf6f6fcf9 100644
--- a/pkgs/applications/science/logic/ls4/default.nix
+++ b/pkgs/applications/science/logic/ls4/default.nix
@@ -1,24 +1,27 @@
 { zlib, stdenv, fetchFromGitHub }:
 
 stdenv.mkDerivation rec {
-  name = "ls4-${version}";
+  pname = "ls4";
 
-  version = "1.0";
+  version = "unstable-2019-07-31";
 
   buildInputs = [ zlib ];
 
-  buildPhase = ''
+  preBuild = ''
   cd core
   # These object files were committed into the git repo, perhaps accidentally
   rm -f aiger.o
   rm -f aiger.o_32
   gcc -g -O3 -c aiger.c
+  '';
+
+  buildPhase = ''
+  runHook preBuild
   make
   '';
 
   installPhase = ''
-  mkdir -p $out/bin
-  cp ls4 $out/bin
+  install -D ls4 $out/bin/ls4
   '';
 
   src = fetchFromGitHub {
@@ -29,7 +32,7 @@ stdenv.mkDerivation rec {
   };
 
   meta = with stdenv.lib; {
-    description = "A solver for temporal logic, in particular a PLTL-prover based on labelled superposition with partial model guidance. Based off of minisat.";
+    description = "A solver for temporal logic, in particular a PLTL-prover based on labelled superposition with partial model guidance. Based off of minisat";
     homepage = "https://github.com/quickbeam123/ls4";
     license = licenses.mit;
     platforms = platforms.unix;
