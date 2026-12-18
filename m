From: "Wolfgang Meier" <womeier@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/12] rocqPackages.CertiRocq: rename the package helper to certirocq_
Date: Fri, 18 Dec 2026 10:28:08 +0000
Message-ID: <604141.patch.74b471b2efba@nixpkgs.nixlore.dev>
In-Reply-To: <604141@nixpkgs.nixlore.dev>
References: <604141@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604141/commits/74b471b2efba53fbc9b00382e33dfcbe09cc0830
X-GitHub-Login: womeier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261218102808.lzKwj-X0PqKzQt1ucDThQqPQquIAy0JzlWZnAQZrRwA@z>

---
 pkgs/development/rocq-modules/CertiRocq/default.nix | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/rocq-modules/CertiRocq/default.nix b/pkgs/development/rocq-modules/CertiRocq/default.nix
index 8cc4fa1f1145..0114bae7ff61 100644
--- a/pkgs/development/rocq-modules/CertiRocq/default.nix
+++ b/pkgs/development/rocq-modules/CertiRocq/default.nix
@@ -43,7 +43,7 @@ let
     license = lib.licenses.mit;
   };
 
-  mkPackage =
+  certirocq_ =
     pname: description: args:
     mkRocqDerivation (
       {
@@ -66,7 +66,7 @@ let
       // args
     );
 
-  core = mkPackage "CertiRocq" "Verified compiler for Rocq, optimized plugin and C runtime" {
+  core = certirocq_ "CertiRocq" "Verified compiler for Rocq, optimized plugin and C runtime" {
     propagatedBuildInputs = [
       gmp
       wasmcert
@@ -87,17 +87,17 @@ let
     };
   };
 
-  vanilla = mkPackage "CertiRocq-vanilla" "CertiRocq plugin extracted without optimizations" {
+  vanilla = certirocq_ "CertiRocq-vanilla" "CertiRocq plugin extracted without optimizations" {
     propagatedBuildInputs = [ core ];
   };
 
-  compiler = mkPackage "CertiRocqc" "Bootstrapped CertiRocq compiler" {
+  compiler = certirocq_ "CertiRocqc" "Bootstrapped CertiRocq compiler" {
     propagatedBuildInputs = [ vanilla ];
   };
-  checker = mkPackage "CertiRocqchk" "Bootstrapped CertiRocq checker" {
+  checker = certirocq_ "CertiRocqchk" "Bootstrapped CertiRocq checker" {
     propagatedBuildInputs = [ vanilla ];
   };
-  cli = mkPackage "CertiRocq-cli" "Command-line interface to the CertiRocq compiler and checker" {
+  cli = certirocq_ "CertiRocq-cli" "Command-line interface to the CertiRocq compiler and checker" {
     propagatedBuildInputs = [
       compiler
       checker
