From: "Malte Brandy" <malte.brandy@maralorn.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] haskellPackages.ghcide: Fix ghcide and hie-bios
Date: Sun, 03 May 2020 15:18:53 +0000
Message-ID: <86659.patch.4363f710e383@nixpkgs.nixlore.dev>
In-Reply-To: <86659@nixpkgs.nixlore.dev>
References: <86659@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86659/commits/4363f710e38384c9ff1f553ab05549a5a1ce868e
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../haskell-modules/configuration-common.nix  | 15 ++++++
 .../configuration-hackage2nix.yaml            |  4 +-
 .../haskell-modules/configuration-nix.nix     |  2 +
 .../haskell-modules/hackage-packages.nix      | 54 +++++++++++++++++--
 4 files changed, 68 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index 1f5a6089cd97..1359103d2a5d 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -1440,6 +1440,21 @@ self: super: {
     HsYAML = self.HsYAML_0_2_1_0;
   };
 
+  # Needed for ghcide
+  haskell-lsp_0_19_0_0 = super.haskell-lsp_0_19_0_0.override {
+    haskell-lsp-types = self.haskell-lsp-types_0_19_0_0;
+  };
+
+  # this will probably need to get updated with every ghcide update,
+  # we need an override because ghcide is tracking haskell-lsp closely.
+  ghcide = dontCheck (super.ghcide.override rec {
+    haskell-lsp-types = self.haskell-lsp-types_0_19_0_0;
+    haskell-lsp = self.haskell-lsp_0_19_0_0;
+    regex-tdfa = self.regex-tdfa_1_3_1_0;
+    haddock-library = self.haddock-library_1_8_0;
+  });
+
+
   # 20.03 broken packages
 
   envy-extensible = markBroken super.envy-extensible;
diff --git a/pkgs/development/haskell-modules/configuration-hackage2nix.yaml b/pkgs/development/haskell-modules/configuration-hackage2nix.yaml
index afc9c43a75c9..b8d8bfc627fc 100644
--- a/pkgs/development/haskell-modules/configuration-hackage2nix.yaml
+++ b/pkgs/development/haskell-modules/configuration-hackage2nix.yaml
@@ -2523,6 +2523,8 @@ extra-packages:
   - happy <1.19.6                       # newer versions break Agda
   - happy == 1.19.9                     # for purescript
   - haskell-gi-overloading == 0.0       # gi-* packages use this dependency to disable overloading support
+  - haskell-lsp == 0.19.*               # required for ghcide
+  - haskell-lsp-types == 0.19.*         # required for ghcide
   - haskell-src-exts == 1.19.*          # required by hindent and structured-haskell-mode
   - hinotify == 0.3.9                   # for xmonad-0.26: https://github.com/kolmodin/hinotify/issues/29
   - hoogle == 5.0.14                    # required by hie-hoogle
@@ -5056,7 +5058,6 @@ broken-packages:
   - ghci-lib
   - ghci-ng
   - ghci-pretty
-  - ghcide
   - ghcjs-base-stub
   - ghcjs-dom-jsffi
   - ghcjs-fetch
@@ -5806,7 +5807,6 @@ broken-packages:
   - hiccup
   - hichi
   - hid-examples
-  - hie-bios
   - hie-core
   - hieraclus
   - hierarchical-clustering
diff --git a/pkgs/development/haskell-modules/configuration-nix.nix b/pkgs/development/haskell-modules/configuration-nix.nix
index bc78409b3ec0..8be40425bef0 100644
--- a/pkgs/development/haskell-modules/configuration-nix.nix
+++ b/pkgs/development/haskell-modules/configuration-nix.nix
@@ -688,4 +688,6 @@ self: super: builtins.intersectAttrs super {
   # checks SQL statements at compile time, and so requires a running PostgreSQL
   # database to run it's test suite
   postgresql-typed = dontCheck super.postgresql-typed;
+
+  hie-bios = dontCheck super.hie-bios;
 }
diff --git a/pkgs/development/haskell-modules/hackage-packages.nix b/pkgs/development/haskell-modules/hackage-packages.nix
index 9bf660173a07..ca40de633ae7 100644
--- a/pkgs/development/haskell-modules/hackage-packages.nix
+++ b/pkgs/development/haskell-modules/hackage-packages.nix
@@ -96013,8 +96013,6 @@ self: {
        ];
        description = "The core of an IDE";
        license = stdenv.lib.licenses.asl20;
-       hydraPlatforms = stdenv.lib.platforms.none;
-       broken = true;
      }) {};
 
   "ghcjs-ajax" = callPackage
@@ -107671,7 +107669,6 @@ self: {
        testToolDepends = [ hspec-discover ];
        description = "Library exposing some functionality of Haddock";
        license = stdenv.lib.licenses.bsd2;
-       hydraPlatforms = stdenv.lib.platforms.none;
      }) {};
 
   "haddock-test" = callPackage
@@ -112103,6 +112100,37 @@ self: {
        license = stdenv.lib.licenses.mit;
      }) {};
 
+  "haskell-lsp_0_19_0_0" = callPackage
+    ({ mkDerivation, aeson, async, attoparsec, base, bytestring
+    , containers, data-default, directory, filepath, hashable
+    , haskell-lsp-types, hslogger, hspec, hspec-discover, lens, mtl
+    , network-uri, QuickCheck, quickcheck-instances, rope-utf16-splay
+    , sorted-list, stdenv, stm, temporary, text, time
+    , unordered-containers
+    }:
+    mkDerivation {
+      pname = "haskell-lsp";
+      version = "0.19.0.0";
+      sha256 = "91885a0707e977ca4e6ab2bda4af3cc0ab5d7394e34c970d93e8e5d158965532";
+      isLibrary = true;
+      isExecutable = true;
+      libraryHaskellDepends = [
+        aeson async attoparsec base bytestring containers data-default
+        directory filepath hashable haskell-lsp-types hslogger lens mtl
+        network-uri rope-utf16-splay sorted-list stm temporary text time
+        unordered-containers
+      ];
+      testHaskellDepends = [
+        aeson base bytestring containers data-default directory filepath
+        hashable hspec lens network-uri QuickCheck quickcheck-instances
+        rope-utf16-splay sorted-list stm text
+      ];
+      testToolDepends = [ hspec-discover ];
+      homepage = "https://github.com/alanz/haskell-lsp";
+      description = "Haskell library for the Microsoft Language Server Protocol";
+      license = stdenv.lib.licenses.mit;
+    }) {};
+
   "haskell-lsp_0_20_0_1" = callPackage
     ({ mkDerivation, aeson, async, attoparsec, base, bytestring
      , containers, data-default, directory, filepath, hashable
@@ -112190,6 +112218,24 @@ self: {
        hydraPlatforms = stdenv.lib.platforms.none;
      }) {};
 
+  "haskell-lsp-types_0_19_0_0" = callPackage
+    ({ mkDerivation, aeson, base, bytestring, data-default, deepseq
+    , filepath, hashable, lens, network-uri, scientific, stdenv, text
+    , unordered-containers
+    }:
+    mkDerivation {
+      pname = "haskell-lsp-types";
+      version = "0.19.0.0";
+      sha256 = "a942ab1e504d8ae61b586c9b048e3b1422ab793bd908062332180af01beb3921";
+      libraryHaskellDepends = [
+        aeson base bytestring data-default deepseq filepath hashable lens
+        network-uri scientific text unordered-containers
+      ];
+      homepage = "https://github.com/alanz/haskell-lsp";
+      description = "Haskell library for the Microsoft Language Server Protocol, data types";
+      license = stdenv.lib.licenses.mit;
+    }) {};
+
   "haskell-menu" = callPackage
     ({ mkDerivation, base, containers }:
      mkDerivation {
@@ -120259,8 +120305,6 @@ self: {
        ];
        description = "Set up a GHC API session";
        license = stdenv.lib.licenses.bsd3;
-       hydraPlatforms = stdenv.lib.platforms.none;
-       broken = true;
      }) {};
 
   "hie-core" = callPackage
