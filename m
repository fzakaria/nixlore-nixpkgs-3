From: "Niclas Thall" <niclas.thall@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] shellcheck: renamed without camelCase
Date: Sat, 08 Oct 2016 09:13:09 +0000
Message-ID: <19356.patch.68ae705ce5ac@nixpkgs.nixlore.dev>
In-Reply-To: <19356@nixpkgs.nixlore.dev>
References: <19356@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19356/commits/68ae705ce5ace141360e3c8a483404240d948c0f
X-GitHub-Login: thall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I started to package this program because i coulnd find it,
I expected the package to have a non camelCase name.

In the Contributors Guide 10.2 states the name shouldnt be in uppercase.
---
 .../haskell-modules/configuration-hackage2nix.yaml        | 2 +-
 pkgs/development/haskell-modules/hackage-packages.nix     | 8 ++++----
 pkgs/top-level/all-packages.nix                           | 2 +-
 3 files changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/haskell-modules/configuration-hackage2nix.yaml b/pkgs/development/haskell-modules/configuration-hackage2nix.yaml
index e334fa526971..d9f34a645502 100644
--- a/pkgs/development/haskell-modules/configuration-hackage2nix.yaml
+++ b/pkgs/development/haskell-modules/configuration-hackage2nix.yaml
@@ -1553,7 +1553,7 @@ default-package-overrides:
   - shake-language-c ==0.10.0
   - shakespeare ==2.0.11.1
   - shell-conduit ==4.5.2
-  - ShellCheck ==0.4.4
+  - shellcheck ==0.4.4
   - shelly ==1.6.8
   - shortcut-links ==0.4.2.0
   - should-not-typecheck ==2.1.0
diff --git a/pkgs/development/haskell-modules/hackage-packages.nix b/pkgs/development/haskell-modules/hackage-packages.nix
index 8d861b98a7c0..5e99abfc6416 100644
--- a/pkgs/development/haskell-modules/hackage-packages.nix
+++ b/pkgs/development/haskell-modules/hackage-packages.nix
@@ -15087,7 +15087,7 @@ self: {
        hydraPlatforms = stdenv.lib.platforms.none;
      }) {};
 
-  "ShellCheck" = callPackage
+  "shellcheck" = callPackage
     ({ mkDerivation, base, containers, directory, json, mtl, parsec
      , process, QuickCheck, regex-tdfa
      }:
@@ -102972,7 +102972,7 @@ self: {
   "language-dockerfile" = callPackage
     ({ mkDerivation, base, bytestring, directory, filepath, free, Glob
      , hspec, HUnit, mtl, parsec, pretty, process, QuickCheck
-     , ShellCheck, split, template-haskell, test-framework
+     , shellcheck, split, template-haskell, test-framework
      , test-framework-hunit, th-lift, th-lift-instances, transformers
      }:
      mkDerivation {
@@ -102980,12 +102980,12 @@ self: {
        version = "0.3.4.0";
        sha256 = "94e6996d5e56b6fb73f967e09d47d1aa2dc5a8e31ce991f27b49f28a3d8953d0";
        libraryHaskellDepends = [
-         base bytestring free mtl parsec pretty ShellCheck split
+         base bytestring free mtl parsec pretty shellcheck split
          template-haskell th-lift th-lift-instances transformers
        ];
        testHaskellDepends = [
          base bytestring directory filepath free Glob hspec HUnit mtl parsec
-         pretty process QuickCheck ShellCheck split template-haskell
+         pretty process QuickCheck shellcheck split template-haskell
          test-framework test-framework-hunit th-lift th-lift-instances
          transformers
        ];
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 022de400d942..74b7c99d7a81 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -6293,7 +6293,7 @@ in
   sbt = callPackage ../development/tools/build-managers/sbt { };
   simpleBuildTool = sbt;
 
-  shellcheck = self.haskellPackages.ShellCheck;
+  shellcheck = self.haskellPackages.shellcheck;
 
   shncpd = callPackage ../tools/networking/shncpd { };
 
