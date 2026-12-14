From: "Sergei Zimmerman" <sergei@zimmerman.foo>
To: nixpkgs@nixlore.dev
Subject: [PATCH 31/49] treewide: drop unnecessary boost,nlohmann_json buildInput from nix reverse dependencies
Date: Mon, 14 Dec 2026 21:11:15 +0000
Message-ID: <602490.patch.e20bcd6baf0d@nixpkgs.nixlore.dev>
In-Reply-To: <602490@nixpkgs.nixlore.dev>
References: <602490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602490/commits/e20bcd6baf0dc30351670688ed53447e851a382a
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261214211115.PJVPmcZBNKnApCquB8Q3FK8qHuvHQTcPuGV2eubzh10@z>

The boost dependency was not actually used, since nix propagates the real boost used
and the nixpkgs-scope default boost was selected - not what nix actually uses so
it would have been wrong either way.

nlohmann_json is also propagated.
---
 pkgs/by-name/ni/nix-heuristic-gc/package.nix             | 2 --
 pkgs/by-name/ni/nix-inspect/package.nix                  | 4 ----
 pkgs/by-name/ni/nix-plugins/package.nix                  | 2 --
 pkgs/by-name/ni/nix-scheduler-hook/package.nix           | 2 --
 pkgs/by-name/ni/nix-unit/package.nix                     | 4 ----
 pkgs/development/tools/language-servers/nixd/default.nix | 6 ------
 pkgs/tools/package-management/nix-eval-jobs/default.nix  | 2 --
 7 files changed, 22 deletions(-)

diff --git a/pkgs/by-name/ni/nix-heuristic-gc/package.nix b/pkgs/by-name/ni/nix-heuristic-gc/package.nix
index 7f3622b24099..79846824c36d 100644
--- a/pkgs/by-name/ni/nix-heuristic-gc/package.nix
+++ b/pkgs/by-name/ni/nix-heuristic-gc/package.nix
@@ -5,7 +5,6 @@
   fetchFromGitHub,
   nixVersions,
   pkg-config,
-  boost,
   python3Packages,
 }:
 python3Packages.buildPythonPackage rec {
@@ -24,7 +23,6 @@ python3Packages.buildPythonPackage rec {
   env.NIX_SYSTEM = nixVersions.nixComponents_2_35.nix-store.stdenv.hostPlatform.system;
 
   buildInputs = [
-    boost
     nixVersions.nixComponents_2_35.nix-store
     nixVersions.nixComponents_2_35.nix-main
     python3Packages.pybind11
diff --git a/pkgs/by-name/ni/nix-inspect/package.nix b/pkgs/by-name/ni/nix-inspect/package.nix
index ddc336cde920..d796f1268517 100644
--- a/pkgs/by-name/ni/nix-inspect/package.nix
+++ b/pkgs/by-name/ni/nix-inspect/package.nix
@@ -2,8 +2,6 @@
   lib,
   rustPlatform,
   fetchFromGitHub,
-  boost,
-  nlohmann_json,
   nixVersions,
   pkg-config,
   meson,
@@ -39,8 +37,6 @@ let
     ];
 
     buildInputs = [
-      boost
-      nlohmann_json
       nixComponents.nix-main
       nixComponents.nix-store
       nixComponents.nix-expr
diff --git a/pkgs/by-name/ni/nix-plugins/package.nix b/pkgs/by-name/ni/nix-plugins/package.nix
index 2fc40f61e252..31f18e04db61 100644
--- a/pkgs/by-name/ni/nix-plugins/package.nix
+++ b/pkgs/by-name/ni/nix-plugins/package.nix
@@ -7,7 +7,6 @@
   nixComponents ? nixVersions.nixComponents_2_34,
   cmake,
   pkg-config,
-  boost,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -45,7 +44,6 @@ stdenv.mkDerivation (finalAttrs: {
     nixComponents.nix-main
     nixComponents.nix-store
     nixComponents.nix-cmd
-    boost
   ];
 
   meta = {
diff --git a/pkgs/by-name/ni/nix-scheduler-hook/package.nix b/pkgs/by-name/ni/nix-scheduler-hook/package.nix
index d4d79ce2a8fc..e7c4b6a91ee7 100644
--- a/pkgs/by-name/ni/nix-scheduler-hook/package.nix
+++ b/pkgs/by-name/ni/nix-scheduler-hook/package.nix
@@ -7,7 +7,6 @@
   meson,
   cmake,
   ninja,
-  boost,
   pkg-config,
   nlohmann_json,
   curl,
@@ -51,7 +50,6 @@ clangStdenv.mkDerivation rec {
   ];
 
   buildInputs = [
-    boost
     curl
     nix.libs.nix-util
     nix.libs.nix-store
diff --git a/pkgs/by-name/ni/nix-unit/package.nix b/pkgs/by-name/ni/nix-unit/package.nix
index 1b9afcebbb79..4e2f752b3fc9 100644
--- a/pkgs/by-name/ni/nix-unit/package.nix
+++ b/pkgs/by-name/ni/nix-unit/package.nix
@@ -1,7 +1,6 @@
 {
   stdenv,
   lib,
-  boost,
   clang-tools,
   cmake,
   difftastic,
@@ -9,7 +8,6 @@
   meson,
   ninja,
   nixVersions,
-  nlohmann_json,
   pkg-config,
   fetchFromGitHub,
 }:
@@ -36,8 +34,6 @@ stdenv.mkDerivation (finalAttrs: {
     nixComponents.nix-expr
     nixComponents.nix-cmd
     nixComponents.nix-flake
-    nlohmann_json
-    boost
   ];
 
   nativeBuildInputs = [
diff --git a/pkgs/development/tools/language-servers/nixd/default.nix b/pkgs/development/tools/language-servers/nixd/default.nix
index 96264a2c41d5..8f41f53d2325 100644
--- a/pkgs/development/tools/language-servers/nixd/default.nix
+++ b/pkgs/development/tools/language-servers/nixd/default.nix
@@ -3,7 +3,6 @@
   stdenv,
   fetchFromGitHub,
   versionCheckHook,
-  boost,
   gtest,
   llvmPackages,
   meson,
@@ -14,7 +13,6 @@
   nixd,
   nixf,
   nixt,
-  nlohmann_json,
   pkg-config,
   testers,
   python3,
@@ -82,8 +80,6 @@ in
       buildInputs = [
         nixComponents.nix-expr
         gtest
-        boost
-        nlohmann_json
       ];
 
       passthru.tests.pkg-config = testers.testMetaPkgConfig nixf;
@@ -114,7 +110,6 @@ in
         nixComponents.nix-cmd
         nixComponents.nix-flake
         gtest
-        boost
       ];
 
       passthru.tests.pkg-config = testers.testMetaPkgConfig nixt;
@@ -142,7 +137,6 @@ in
         nixt
         llvmPackages.llvm
         gtest
-        boost
         libxml2
         zlib
       ];
diff --git a/pkgs/tools/package-management/nix-eval-jobs/default.nix b/pkgs/tools/package-management/nix-eval-jobs/default.nix
index 06f532992b1d..d54eb745ab42 100644
--- a/pkgs/tools/package-management/nix-eval-jobs/default.nix
+++ b/pkgs/tools/package-management/nix-eval-jobs/default.nix
@@ -1,6 +1,5 @@
 {
   lib,
-  boost,
   fetchFromGitHub,
   meson,
   ninja,
@@ -26,7 +25,6 @@ stdenv.mkDerivation (finalAttrs: {
   };
 
   buildInputs = [
-    boost
     curl
     mimalloc
     nlohmann_json
