From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 038/100] top-level/release-haskell: fix maintained-next
Date: Sat, 21 Nov 2026 12:31:58 +0000
Message-ID: <591265.patch.5f85e121e9fe@nixpkgs.nixlore.dev>
In-Reply-To: <591265@nixpkgs.nixlore.dev>
References: <591265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591265/commits/5f85e121e9fe255de8526b39bf5d2da851768734
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261121123158.tse77FKT_eJQFMvWu6Ut6fISiAzIBkdeqp3qJt9y1rM@z>

See previous commit's message.
---
 pkgs/top-level/release-haskell.nix | 305 +++++++++++++++--------------
 1 file changed, 153 insertions(+), 152 deletions(-)

diff --git a/pkgs/top-level/release-haskell.nix b/pkgs/top-level/release-haskell.nix
index 5fa675effafe..24c136afa968 100644
--- a/pkgs/top-level/release-haskell.nix
+++ b/pkgs/top-level/release-haskell.nix
@@ -507,157 +507,156 @@ let
             };
       };
     })
-    (versionedCompilerJobs {
-      # Packages which should be checked on more than the
-      # default GHC version. This list can be used to test
-      # the state of the package set with newer compilers
-      # and to confirm that critical packages for the
-      # package sets (like Cabal, jailbreak-cabal) are
-      # working as expected.
-      cabal-install = lib.subtractLists [
-        # It is recommended to use pkgs.cabal-install instead of cabal-install
-        # from the package sets. Due to (transitively) requiring recent versions
-        # of core packages, it is not always reasonable to get cabal-install to
-        # work with older compilers.
-        compilerNames.ghc948
-        compilerNames.ghc967
-        compilerNames.ghc984
-        compilerNames.ghc9103
-      ] released;
-      Cabal_3_10_3_0 = lib.subtractLists [
-        # time < 1.13 conflicts with time == 1.14.* || == 1.15.*
-        compilerNames.ghc9125
-        compilerNames.ghc9142
-      ] released;
-      Cabal_3_12_1_0 = lib.subtractLists [
-        # time < 1.15 conflicts with time == 1.15.*
-        compilerNames.ghc9142
-      ] released;
-      Cabal_3_14_2_0 = lib.subtractLists [
-        # time < 1.15 conflicts with time == 1.15.*
-        compilerNames.ghc9142
-      ] released;
-      Cabal_3_16_1_0 = released;
-      Cabal_3_18_2_0 = released;
-      cabal2nix = released;
-      cabal2nix-unstable = released;
-      funcmp = released;
-      # haddock-{api,library} are core packages as of GHC >= 9.12
-      haddock-api = [
-        compilerNames.ghc94
-        compilerNames.ghc96
-        # No version compatible with 9.8 nor 9.10 released to Hackage
-      ];
-      haddock-library = [
-        compilerNames.ghc94
-        compilerNames.ghc96
-        compilerNames.ghc98
-        compilerNames.ghc910
-      ];
-      haskell-debugger = [
-        compilerNames.ghc9142
-      ];
-      haskell-language-server = released;
-      hoogle = released;
-      hlint = lib.subtractLists [
-        # https://github.com/ndmitchell/hlint/issues/1672
-        # https://github.com/ndmitchell/hlint/pull/1673
-        compilerNames.ghc9142
-      ] released;
-      hpack = released;
-      hsdns = released;
-      iserv-proxy = released;
-      jailbreak-cabal = released;
-      language-nix = released;
-      nix-paths = released;
-      titlecase = released;
-      ghc-exactprint = released;
-      ghc-lib = released;
-      ghc-lib-parser = released;
-      ghc-lib-parser-ex = released;
-      ghc-source-gen = released;
-      ghc-tags = released;
-      hashable = released;
-      primitive = released;
-      scrod = [
-        compilerNames.ghc9142
-      ];
-      semaphore-compat = [
-        # Compiler < 9.8 don't have the semaphore-compat core package, but
-        # requires unix >= 2.8.1.0 which implies GHC >= 9.6 for us.
-        compilerNames.ghc967
-      ];
-      weeder = released;
-
-      # MicroHs core packages
-      ghc-compat = [
-        compilerNames.microhs
-      ];
-      MicroCabal = [
-        compilerNames.microhs
-      ];
-
-      # MicroHs-specific replacement packages
-      array = [
-        compilerNames.microhs
-      ];
-
-      # GHC boot packages known to be compatible with MicroHs
-      containers = [
-        compilerNames.microhs
-      ];
-      exceptions = [
-        compilerNames.microhs
-      ];
-      filepath = [
-        compilerNames.microhs
-      ];
-      mtl = [
-        compilerNames.microhs
-      ];
-      os-string = [
-        compilerNames.microhs
-      ];
-      parsec = [
-        compilerNames.microhs
-      ];
-      terminfo = [
-        compilerNames.microhs
-      ];
-      time = [
-        compilerNames.microhs
-      ];
-      transformers = [
-        compilerNames.microhs
-      ];
-
-      # MicroHs upstream tested
-      hscolour = [
-        compilerNames.microhs
-      ];
-      random = [
-        compilerNames.microhs
-      ];
-
-      # For mergeable-next
-      cachix = next;
-      darcs = next;
-      hledger = next;
-      hledger-ui = next;
-      niv = next;
-      pandoc = next;
-      stack = next;
-      stylish-haskell = next;
-      ShellCheck = next;
-      cabal-plan = next;
-      distribution-nixpkgs = next;
-      hackage-db = next;
-      xmonad = next;
-      xmonad-contrib = next;
-      hopenssl = next;
-      hsemail = next;
-      hsyslog = next;
-    })
+    (versionedCompilerJobs (
+      (lib.genAttrs (maintainedPkgNames pkgs.haskell.packages.ghc9142) (_: next))
+      // {
+        # Packages which should be checked on more than the
+        # default GHC version. This list can be used to test
+        # the state of the package set with newer compilers
+        # and to confirm that critical packages for the
+        # package sets (like Cabal, jailbreak-cabal) are
+        # working as expected.
+        cabal-install = lib.subtractLists [
+          # It is recommended to use pkgs.cabal-install instead of cabal-install
+          # from the package sets. Due to (transitively) requiring recent versions
+          # of core packages, it is not always reasonable to get cabal-install to
+          # work with older compilers.
+          compilerNames.ghc948
+          compilerNames.ghc967
+          compilerNames.ghc984
+          compilerNames.ghc9103
+        ] released;
+        Cabal_3_10_3_0 = lib.subtractLists [
+          # time < 1.13 conflicts with time == 1.14.* || == 1.15.*
+          compilerNames.ghc9125
+          compilerNames.ghc9142
+        ] released;
+        Cabal_3_12_1_0 = lib.subtractLists [
+          # time < 1.15 conflicts with time == 1.15.*
+          compilerNames.ghc9142
+        ] released;
+        Cabal_3_14_2_0 = lib.subtractLists [
+          # time < 1.15 conflicts with time == 1.15.*
+          compilerNames.ghc9142
+        ] released;
+        Cabal_3_16_1_0 = released;
+        Cabal_3_18_2_0 = released;
+        cabal2nix = released;
+        cabal2nix-unstable = released;
+        funcmp = released;
+        # haddock-{api,library} are core packages as of GHC >= 9.12
+        haddock-api = [
+          compilerNames.ghc94
+          compilerNames.ghc96
+          # No version compatible with 9.8 nor 9.10 released to Hackage
+        ];
+        haddock-library = [
+          compilerNames.ghc94
+          compilerNames.ghc96
+          compilerNames.ghc98
+          compilerNames.ghc910
+        ];
+        haskell-debugger = [
+          compilerNames.ghc9142
+        ];
+        haskell-language-server = released;
+        hoogle = released;
+        hlint = released;
+        hpack = released;
+        hsdns = released;
+        iserv-proxy = released;
+        jailbreak-cabal = released;
+        language-nix = released;
+        nix-paths = released;
+        titlecase = released;
+        ghc-exactprint = released;
+        ghc-lib = released;
+        ghc-lib-parser = released;
+        ghc-lib-parser-ex = released;
+        ghc-source-gen = released;
+        ghc-tags = released;
+        hashable = released;
+        primitive = released;
+        scrod = [
+          compilerNames.ghc9142
+        ];
+        semaphore-compat = [
+          # Compiler < 9.8 don't have the semaphore-compat core package, but
+          # requires unix >= 2.8.1.0 which implies GHC >= 9.6 for us.
+          compilerNames.ghc967
+        ];
+        weeder = released;
+
+        # MicroHs core packages
+        ghc-compat = [
+          compilerNames.microhs
+        ];
+        MicroCabal = [
+          compilerNames.microhs
+        ];
+
+        # MicroHs-specific replacement packages
+        array = [
+          compilerNames.microhs
+        ];
+
+        # GHC boot packages known to be compatible with MicroHs
+        containers = [
+          compilerNames.microhs
+        ];
+        exceptions = [
+          compilerNames.microhs
+        ];
+        filepath = [
+          compilerNames.microhs
+        ];
+        mtl = [
+          compilerNames.microhs
+        ];
+        os-string = [
+          compilerNames.microhs
+        ];
+        parsec = [
+          compilerNames.microhs
+        ];
+        terminfo = [
+          compilerNames.microhs
+        ];
+        time = [
+          compilerNames.microhs
+        ];
+        transformers = [
+          compilerNames.microhs
+        ];
+
+        # MicroHs upstream tested
+        hscolour = [
+          compilerNames.microhs
+        ];
+        random = [
+          compilerNames.microhs
+        ];
+
+        # For mergeable-next
+        cachix = next;
+        darcs = next;
+        hledger = next;
+        hledger-ui = next;
+        niv = next;
+        pandoc = next;
+        stack = next;
+        stylish-haskell = next;
+        ShellCheck = next;
+        cabal-plan = next;
+        distribution-nixpkgs = next;
+        hackage-db = next;
+        xmonad = next;
+        xmonad-contrib = next;
+        hopenssl = next;
+        hsemail = next;
+        hsyslog = next;
+      }
+    ))
     {
       mergeable = pkgs.releaseTools.aggregate {
         name = "haskell-updates-mergeable";
@@ -755,7 +754,9 @@ let
           teams = [ lib.teams.haskell ];
         };
         constituents = accumulateDerivations (
-          map (name: jobs.haskellPackages."${name}") (maintainedPkgNames pkgs.haskell.packages.ghc914)
+          map (name: jobs.haskell.packages.ghc9142."${name}") (
+            maintainedPkgNames pkgs.haskell.packages.ghc9142
+          )
         );
       };
 
