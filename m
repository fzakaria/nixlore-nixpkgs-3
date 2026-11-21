From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 037/100] top-level/release-haskell: fix mergeable-next
Date: Sat, 21 Nov 2026 12:31:57 +0000
Message-ID: <591265.patch.37c8a79b3c6e@nixpkgs.nixlore.dev>
In-Reply-To: <591265@nixpkgs.nixlore.dev>
References: <591265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591265/commits/37c8a79b3c6e193701b34c50d482a54cdec4d66b
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261121123157.F8YWf9niy_aUS-FRZOMmDGkCCXe-X_zneRXEXiQq7MI@z>

I didn't actually understand how these jobsets work - to be able to
reference them in constituents, I need to create them as separate jobs
first.
---
 pkgs/top-level/release-haskell.nix | 66 ++++++++++++++++++++----------
 1 file changed, 45 insertions(+), 21 deletions(-)

diff --git a/pkgs/top-level/release-haskell.nix b/pkgs/top-level/release-haskell.nix
index e083e0fd6eb8..5fa675effafe 100644
--- a/pkgs/top-level/release-haskell.nix
+++ b/pkgs/top-level/release-haskell.nix
@@ -71,6 +71,11 @@ let
     ghc9142
   ];
 
+  # next default GHC version
+  next = with compilerNames; [
+    ghc9142
+  ];
+
   # packagePlatforms applied to `haskell.packages.*`
   #
   # This returns an attr set that looks like the following, where each Haskell
@@ -633,6 +638,25 @@ let
       random = [
         compilerNames.microhs
       ];
+
+      # For mergeable-next
+      cachix = next;
+      darcs = next;
+      hledger = next;
+      hledger-ui = next;
+      niv = next;
+      pandoc = next;
+      stack = next;
+      stylish-haskell = next;
+      ShellCheck = next;
+      cabal-plan = next;
+      distribution-nixpkgs = next;
+      hackage-db = next;
+      xmonad = next;
+      xmonad-contrib = next;
+      hopenssl = next;
+      hsemail = next;
+      hsyslog = next;
     })
     {
       mergeable = pkgs.releaseTools.aggregate {
@@ -686,30 +710,30 @@ let
           # haskell specific tests
           jobs.tests.haskell
           # important top-level packages
-          jobs.haskell.packages.ghc914.cabal-install
-          jobs.haskell.packages.ghc914.cabal2nix
-          jobs.haskell.packages.ghc914.cachix
-          jobs.haskell.packages.ghc914.darcs
-          jobs.haskell.packages.ghc914.haskell-language-server
-          jobs.haskell.packages.ghc914.hledger
-          jobs.haskell.packages.ghc914.hledger-ui
-          jobs.haskell.packages.ghc914.hpack
-          jobs.haskell.packages.ghc914.niv
-          jobs.haskell.packages.ghc914.pandoc
-          jobs.haskell.packages.ghc914.stack
-          jobs.haskell.packages.ghc914.stylish-haskell
-          jobs.haskell.packages.ghc914.ShellCheck
+          jobs.haskell.packages.ghc9142.cabal-install
+          jobs.haskell.packages.ghc9142.cabal2nix
+          jobs.haskell.packages.ghc9142.cachix
+          jobs.haskell.packages.ghc9142.darcs
+          jobs.haskell.packages.ghc9142.haskell-language-server
+          jobs.haskell.packages.ghc9142.hledger
+          jobs.haskell.packages.ghc9142.hledger-ui
+          jobs.haskell.packages.ghc9142.hpack
+          jobs.haskell.packages.ghc9142.niv
+          jobs.haskell.packages.ghc9142.pandoc
+          jobs.haskell.packages.ghc9142.stack
+          jobs.haskell.packages.ghc9142.stylish-haskell
+          jobs.haskell.packages.ghc9142.ShellCheck
           # important haskell (library) packages
-          jobs.haskell.packages.ghc914.cabal-plan
-          jobs.haskell.packages.ghc914.distribution-nixpkgs
-          jobs.haskell.packages.ghc914.hackage-db
-          jobs.haskell.packages.ghc914.xmonad
-          jobs.haskell.packages.ghc914.xmonad-contrib
+          jobs.haskell.packages.ghc9142.cabal-plan
+          jobs.haskell.packages.ghc9142.distribution-nixpkgs
+          jobs.haskell.packages.ghc9142.hackage-db
+          jobs.haskell.packages.ghc9142.xmonad
+          jobs.haskell.packages.ghc9142.xmonad-contrib
           # haskell packages maintained by @peti
           # imported from the old hydra jobset
-          jobs.haskell.packages.ghc914.hopenssl
-          jobs.haskell.packages.ghc914.hsemail
-          jobs.haskell.packages.ghc914.hsyslog
+          jobs.haskell.packages.ghc9142.hopenssl
+          jobs.haskell.packages.ghc9142.hsemail
+          jobs.haskell.packages.ghc9142.hsyslog
         ];
       };
 
