From: "Matthieu Coudron" <mattator@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/11] will it ever work ?
Date: Wed, 30 May 2018 17:07:43 +0000
Message-ID: <41264.patch.1402fd578743@nixpkgs.nixlore.dev>
In-Reply-To: <41264@nixpkgs.nixlore.dev>
References: <41264@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41264/commits/1402fd57874313177395cc0a7e3a5b2bf968adfa
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../libraries/science/networking/ns3/default.nix          | 1 +
 pkgs/development/tools/castxml/default.nix                | 1 -
 pkgs/top-level/all-packages.nix                           | 8 +++++---
 3 files changed, 6 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/libraries/science/networking/ns3/default.nix b/pkgs/development/libraries/science/networking/ns3/default.nix
index 3926ac87f897..537fdbf9f0bb 100644
--- a/pkgs/development/libraries/science/networking/ns3/default.nix
+++ b/pkgs/development/libraries/science/networking/ns3/default.nix
@@ -59,6 +59,7 @@ stdenv.mkDerivation rec {
   propagatedBuildInputs = [
     # stdenv.cc ?
     pythonEnv
+    # llvmPackages.libcxx
   ];
 
 
diff --git a/pkgs/development/tools/castxml/default.nix b/pkgs/development/tools/castxml/default.nix
index 92c414e7b280..91b243e4d3e6 100644
--- a/pkgs/development/tools/castxml/default.nix
+++ b/pkgs/development/tools/castxml/default.nix
@@ -30,7 +30,6 @@ stdenv.mkDerivation rec {
 
   propagatedbuildInputs = [
     llvmPackages.libclang
-    llvmPackages.libcxx
   ];
 
   # 97% tests passed, 96 tests failed out of 2866
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 4796615c9525..c1d22859a87c 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -21719,12 +21719,14 @@ with pkgs;
 
   megam = callPackage ../applications/science/misc/megam { };
 
-  ns-3 = callPackage ../development/libraries/science/networking/ns3 { };
+  ns-3 = callPackage ../development/libraries/science/networking/ns3 {
+    modules = [ "core" "network" "internet" "point-to-point"];
+  };
 
   ns3clang = ns-3.override {
     # can't find pyembed with it
-    # stdenv = llvmPackages.libcxxStdenv; # fails
-    stdenv = clangStdenv;
+    stdenv = llvmPackages.libcxxStdenv; # fails
+    # stdenv = clangStdenv;
   };
 
   root = callPackage ../applications/science/misc/root {
