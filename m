From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] top-level/release-haskell: add mergeable-next jobset
Date: Sun, 20 Dec 2026 13:05:36 +0000
Message-ID: <605061.patch.f9e2a8884580@nixpkgs.nixlore.dev>
In-Reply-To: <605061@nixpkgs.nixlore.dev>
References: <605061@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605061/commits/f9e2a88845806ba8eac82f4022b5ec94a1c01532
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This allows us to track progress for the *next* GHC major version,
*before* we make the switch in a haskell-updates PR. This should reduce
the time need to get a bump of the default GHC version into a mergeable
state.
---
 pkgs/top-level/release-haskell.nix | 39 ++++++++++++++++++++++++++++++
 1 file changed, 39 insertions(+)

diff --git a/pkgs/top-level/release-haskell.nix b/pkgs/top-level/release-haskell.nix
index e1554308b67b..029f44bea1b5 100644
--- a/pkgs/top-level/release-haskell.nix
+++ b/pkgs/top-level/release-haskell.nix
@@ -644,6 +644,7 @@ let
           '';
           teams = [ lib.teams.haskell ];
         };
+        # Keep this list in-sync with mergeable-next below
         constituents = accumulateDerivations [
           # haskell specific tests
           jobs.tests.haskell
@@ -674,6 +675,44 @@ let
           jobs.haskellPackages.hsyslog
         ];
       };
+
+      mergeable-next = pkgs.releaseTools.aggregate {
+        name = "haskell-updates-mergeable-next";
+        meta = {
+          description = "Preview of the mergeable jobset with the next GHC version";
+          teams = [ lib.teams.haskell ];
+        };
+        constituents = accumulateDerivations [
+          # haskell specific tests
+          jobs.tests.haskell
+          # important top-level packages
+          jobs.haskell.packages.ghc914.cabal-install
+          jobs.haskell.packages.ghc914.cabal2nix
+          jobs.haskell.packages.ghc914.cachix
+          jobs.haskell.packages.ghc914.darcs
+          jobs.haskell.packages.ghc914.haskell-language-server
+          jobs.haskell.packages.ghc914.hledger
+          jobs.haskell.packages.ghc914.hledger-ui
+          jobs.haskell.packages.ghc914.hpack
+          jobs.haskell.packages.ghc914.niv
+          jobs.haskell.packages.ghc914.pandoc
+          jobs.haskell.packages.ghc914.stack
+          jobs.haskell.packages.ghc914.stylish-haskell
+          jobs.haskell.packages.ghc914.ShellCheck
+          # important haskell (library) packages
+          jobs.haskell.packages.ghc914.cabal-plan
+          jobs.haskell.packages.ghc914.distribution-nixpkgs
+          jobs.haskell.packages.ghc914.hackage-db
+          jobs.haskell.packages.ghc914.xmonad
+          jobs.haskell.packages.ghc914.xmonad-contrib
+          # haskell packages maintained by @peti
+          # imported from the old hydra jobset
+          jobs.haskell.packages.ghc914.hopenssl
+          jobs.haskell.packages.ghc914.hsemail
+          jobs.haskell.packages.ghc914.hsyslog
+        ];
+      };
+
       maintained = pkgs.releaseTools.aggregate {
         name = "maintained-haskell-packages";
         meta = {
