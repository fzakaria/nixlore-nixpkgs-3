From: "Changlin Li" <mail@changlinli.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/10] Apply suggestions from code review
Date: Wed, 31 Jul 2019 02:19:12 +0000
Message-ID: <65619.patch.479011b30148@nixpkgs.nixlore.dev>
In-Reply-To: <65619@nixpkgs.nixlore.dev>
References: <65619@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65619/commits/479011b30148f00d64efc99e4266e29a7f479111
X-GitHub-Login: changlinli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Sandro <sandro.jaeckel@gmail.com>
---
 pkgs/applications/science/logic/ls4/default.nix | 5 ++---
 pkgs/top-level/all-packages.nix                 | 2 +-
 2 files changed, 3 insertions(+), 4 deletions(-)

diff --git a/pkgs/applications/science/logic/ls4/default.nix b/pkgs/applications/science/logic/ls4/default.nix
index 536d267a50f7..a294ea2d61e5 100644
--- a/pkgs/applications/science/logic/ls4/default.nix
+++ b/pkgs/applications/science/logic/ls4/default.nix
@@ -15,8 +15,7 @@ gccStdenv.mkDerivation rec {
     # These object files were committed into the git repo, perhaps accidentally
     # They are also not built by the included Makefile, so we're manually 
     # regenerating them here.
-    rm -f aiger.o
-    rm -f aiger.o_32
+    rm aiger.o aiger.o_32
     gcc -g -O3 -c aiger.c
   '';
 
@@ -31,7 +30,7 @@ gccStdenv.mkDerivation rec {
     sha256 = "11j34qia9pb9jqfqggzpypi7y6bq7pdhx9pvl845n9cysc8zsdfj";
   };
 
-  meta = with gccStdenv.lib; {
+  meta = with lib; {
     description = "A solver for temporal logic, in particular a PLTL-prover based on labelled superposition with partial model guidance. Based off of minisat";
     homepage = "https://github.com/quickbeam123/ls4";
     license = licenses.mit;
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 3e74c39358f8..9240e01b6de4 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -23238,7 +23238,7 @@ in
 
   logisim = callPackage ../applications/science/logic/logisim {};
 
-  ls4 = callPackage ../applications/science/logic/ls4 {};
+  ls4 = callPackage ../applications/science/logic/ls4 { };
 
   ltl2ba = callPackage ../applications/science/logic/ltl2ba {};
 
