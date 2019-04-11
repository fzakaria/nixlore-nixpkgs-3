From: "Dhruv Dang" <hi@dhruv.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] elm: init at 0.18
Date: Thu, 11 Apr 2019 23:45:51 +0000
Message-ID: <59335.patch.b2e9ce8158f6@nixpkgs.nixlore.dev>
In-Reply-To: <59335@nixpkgs.nixlore.dev>
References: <59335@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59335/commits/b2e9ce8158f67ff07a61904828866c10a0bcf709
X-GitHub-Login: dhruvio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Add Elm 0.18;
- Update QuickCheck dependency for the Diff Haskell package, as Diff's tests break given an API change beginning with QuickCheck 2.12 (not working as expected, so I updated haskell-modules/configuration-common.nix to ignore Diff's tests;
- Added contravariant dependency to aeson as this is required when compiling with GHC < 8.6.
---
 .../compilers/elm_0_18/default.nix            |  40 +++++++++++
 .../compilers/elm_0_18/fetchElmDeps.nix       |  11 ++++
 .../compilers/elm_0_18/makeDotElm.nix         |  30 +++++++++
 .../elm_0_18/packages/elm-format.nix          |  36 ++++++++++
 .../compilers/elm_0_18/packages/elm-srcs.nix  |  62 ++++++++++++++++++
 .../compilers/elm_0_18/packages/elm.nix       |  41 ++++++++++++
 .../compilers/elm_0_18/packages/indents.nix   |  11 ++++
 .../compilers/elm_0_18/versions.dat           | Bin 0 -> 101346 bytes
 .../haskell-modules/configuration-common.nix  |   1 +
 .../haskell-modules/hackage-packages.nix      |  25 +++++--
 pkgs/top-level/all-packages.nix               |   2 +
 11 files changed, 255 insertions(+), 4 deletions(-)
 create mode 100644 pkgs/development/compilers/elm_0_18/default.nix
 create mode 100644 pkgs/development/compilers/elm_0_18/fetchElmDeps.nix
 create mode 100644 pkgs/development/compilers/elm_0_18/makeDotElm.nix
 create mode 100644 pkgs/development/compilers/elm_0_18/packages/elm-format.nix
 create mode 100644 pkgs/development/compilers/elm_0_18/packages/elm-srcs.nix
 create mode 100644 pkgs/development/compilers/elm_0_18/packages/elm.nix
 create mode 100644 pkgs/development/compilers/elm_0_18/packages/indents.nix
 create mode 100644 pkgs/development/compilers/elm_0_18/versions.dat

diff --git a/pkgs/development/compilers/elm_0_18/default.nix b/pkgs/development/compilers/elm_0_18/default.nix
new file mode 100644
index 000000000000..68d28fc5dc6f
--- /dev/null
+++ b/pkgs/development/compilers/elm_0_18/default.nix
@@ -0,0 +1,40 @@
+{ lib, stdenv, buildEnv
+, haskell, nodejs
+, fetchurl, makeWrapper, git }:
+
+let
+  fetchElmDeps = import ./fetchElmDeps.nix { inherit stdenv lib fetchurl; };
+  hsPkgs = haskell.packages.ghc822.override {
+    overrides = self: super: with haskell.lib;
+      let elmPkgs = {
+            elm = overrideCabal (self.callPackage ./packages/elm.nix { }) (drv: {
+              # sadly with parallelism most of the time breaks compilation
+              enableParallelBuilding = false;
+              preConfigure = self.fetchElmDeps {
+                elmPackages = (import ./packages/elm-srcs.nix);
+                versionsDat = ./versions.dat;
+              };
+              buildTools = drv.buildTools or [] ++ [ makeWrapper ];
+              jailbreak = true;
+              postInstall = ''
+                wrapProgram $out/bin/elm \
+                  --prefix PATH ':' ${lib.makeBinPath [ nodejs ]}
+              '';
+            });
+
+            /*
+            The elm-format expression is updated via a script in the https://github.com/avh4/elm-format repo:
+            `pacakge/nix/build.sh`
+            */
+            elm-format = justStaticExecutables (doJailbreak (self.callPackage ./packages/elm-format.nix {}));
+
+            inherit fetchElmDeps;
+            elmVersion = elmPkgs.elm.version;
+          };
+      in elmPkgs // {
+        inherit elmPkgs;
+        # Needed for elm-format
+        indents = self.callPackage ./packages/indents.nix {};
+      };
+  };
+in hsPkgs.elmPkgs
diff --git a/pkgs/development/compilers/elm_0_18/fetchElmDeps.nix b/pkgs/development/compilers/elm_0_18/fetchElmDeps.nix
new file mode 100644
index 000000000000..527c5f1a3d68
--- /dev/null
+++ b/pkgs/development/compilers/elm_0_18/fetchElmDeps.nix
@@ -0,0 +1,11 @@
+{stdenv, lib, fetchurl}:
+
+{elmPackages, versionsDat}:
+
+let
+  makeDotElm = import ./makeDotElm.nix {inherit stdenv lib fetchurl versionsDat;};
+
+in
+''
+  export ELM_HOME=`pwd`/.elm
+'' + (makeDotElm "0.18.0" elmPackages)
diff --git a/pkgs/development/compilers/elm_0_18/makeDotElm.nix b/pkgs/development/compilers/elm_0_18/makeDotElm.nix
new file mode 100644
index 000000000000..1bc8e61d27ca
--- /dev/null
+++ b/pkgs/development/compilers/elm_0_18/makeDotElm.nix
@@ -0,0 +1,30 @@
+{stdenv, lib, fetchurl, versionsDat}:
+
+ver: deps:
+  let cmds = lib.mapAttrsToList (name: info: let
+               pkg = stdenv.mkDerivation {
+                 name = lib.replaceChars ["/"] ["-"] name + "-${info.version}";
+
+                 src = fetchurl {
+                   url = "https://github.com/${name}/archive/${info.version}.tar.gz";
+                   meta.homepage = "https://github.com/${name}/";
+                   inherit (info) sha256;
+                 };
+
+                 phases = [ "unpackPhase" "installPhase" ];
+
+                 installPhase = ''
+                   mkdir -p $out
+                   cp -r * $out
+                 '';
+
+               };
+             in ''
+               mkdir -p .elm/${ver}/package/${name}
+               cp -R ${pkg} .elm/${ver}/package/${name}/${info.version}
+             '') deps;
+  in (lib.concatStrings cmds) + ''
+    mkdir -p .elm/${ver}/package;
+    cp ${versionsDat} .elm/${ver}/package/versions.dat;
+    chmod -R +w .elm
+  ''
diff --git a/pkgs/development/compilers/elm_0_18/packages/elm-format.nix b/pkgs/development/compilers/elm_0_18/packages/elm-format.nix
new file mode 100644
index 000000000000..d773736bba56
--- /dev/null
+++ b/pkgs/development/compilers/elm_0_18/packages/elm-format.nix
@@ -0,0 +1,36 @@
+{ mkDerivation, fetchgit, ansi-terminal, ansi-wl-pprint, base, binary
+, bytestring, Cabal, cmark, containers, directory, filepath, free
+, HUnit, indents, json, mtl, optparse-applicative, parsec, process
+, QuickCheck, quickcheck-io, split, stdenv, tasty, tasty-golden
+, tasty-hunit, tasty-quickcheck, text
+}:
+mkDerivation {
+  pname = "elm-format";
+  version = "0.8.1";
+  src = fetchgit {
+    url = "http://github.com/avh4/elm-format";
+    sha256 = "0p1dy1m6illsl7i04zsv5jqw7i4znv7pfpdfm53zy0k7mq0fk09j";
+    rev = "89694e858664329e3cbdaeb71b15c4456fd739ff";
+  };
+  postPatch = ''
+    sed -i "s|desc <-.*||" ./Setup.hs
+    sed -i "s|gitDescribe = .*|gitDescribe = \\\\\"0.8.1\\\\\"\"|" ./Setup.hs
+  '';
+  isLibrary = true;
+  isExecutable = true;
+  setupHaskellDepends = [ base Cabal directory filepath process ];
+  libraryHaskellDepends = [
+    ansi-terminal ansi-wl-pprint base binary bytestring containers
+    directory filepath free indents json mtl optparse-applicative
+    parsec process split text
+  ];
+  executableHaskellDepends = [ base ];
+  testHaskellDepends = [
+    base cmark containers HUnit mtl parsec QuickCheck quickcheck-io
+    split tasty tasty-golden tasty-hunit tasty-quickcheck text
+  ];
+  doHaddock = false;
+  homepage = "http://elm-lang.org";
+  description = "A source code formatter for Elm";
+  license = stdenv.lib.licenses.bsd3;
+}
diff --git a/pkgs/development/compilers/elm_0_18/packages/elm-srcs.nix b/pkgs/development/compilers/elm_0_18/packages/elm-srcs.nix
new file mode 100644
index 000000000000..e1f941626dd7
--- /dev/null
+++ b/pkgs/development/compilers/elm_0_18/packages/elm-srcs.nix
@@ -0,0 +1,62 @@
+{
+
+      "elm-explorations/markdown" = {
+        sha256 = "0k3110ixa4wwf3vkkdplagwah9ypr965qxr1y147rnsc1xsxmr6y";
+        version = "1.0.0";
+      };
+
+      "elm/json" = {
+        sha256 = "1g0hafkqf2q633r7ir9wxpb1lnlzskhpsyi0h5bkzj0gl072zfnb";
+        version = "1.0.0";
+      };
+
+      "elm/html" = {
+        sha256 = "1n3gpzmpqqdsldys4ipgyl1zacn0kbpc3g4v3hdpiyfjlgh8bf3k";
+        version = "1.0.0";
+      };
+
+      "elm/svg" = {
+        sha256 = "08x0v8p9wm699jjmsnbq69pxv3jh60j4f6fg7y6hyr7xxj85y390";
+        version = "1.0.0";
+      };
+
+      "elm/project-metadata-utils" = {
+        sha256 = "1d4rd4grrnbdvj9gf00h7dr6hbkjzawgkzpizfrkp1z1pyr3mvq9";
+        version = "1.0.0";
+      };
+
+      "elm/browser" = {
+        sha256 = "1apmvyax93nvmagwj00y16zx10kfv640cxpi64xgqbgy7d2wphy4";
+        version = "1.0.0";
+      };
+
+      "elm/core" = {
+        sha256 = "10kr86h4v5h4p0586q406a5wbl8xvr1jyrf6097zp2wb8sv21ylw";
+        version = "1.0.0";
+      };
+
+      "elm/http" = {
+        sha256 = "1igmm89ialzrjib1j8xagkxalq1x2gj4l0hfxcd66mpwmvg7psl8";
+        version = "1.0.0";
+      };
+
+      "elm/parser" = {
+        sha256 = "0k4zlq30lrvawqvzwbvsl0hrmwf9s832mb41z7fdspm4549dj7wc";
+        version = "1.0.0";
+      };
+
+      "elm/url" = {
+        sha256 = "0av8x5syid40sgpl5vd7pry2rq0q4pga28b4yykn9gd9v12rs3l4";
+        version = "1.0.0";
+      };
+
+      "elm/time" = {
+        sha256 = "0vch7i86vn0x8b850w1p69vplll1bnbkp8s383z7pinyg94cm2z1";
+        version = "1.0.0";
+      };
+
+      "elm/virtual-dom" = {
+        sha256 = "0hm8g92h7z39km325dlnhk8n00nlyjkqp3r3jppr37k2k13md6aq";
+        version = "1.0.0";
+      };
+}
diff --git a/pkgs/development/compilers/elm_0_18/packages/elm.nix b/pkgs/development/compilers/elm_0_18/packages/elm.nix
new file mode 100644
index 000000000000..1bae447823fb
--- /dev/null
+++ b/pkgs/development/compilers/elm_0_18/packages/elm.nix
@@ -0,0 +1,41 @@
+{ mkDerivation, aeson, aeson-pretty_0_7_2, ansi-terminal, ansi-wl-pprint
+, base, binary, bytestring, containers, directory, edit-distance
+, fetchgit, filemanip, filepath, HUnit, indents
+, language-ecmascript, language-glsl, mtl, parsec, pretty, process
+, QuickCheck , stdenv, test-framework, test-framework-hunit
+, test-framework-quickcheck2, text, union-find
+}:
+mkDerivation {
+  pname = "elm-compiler";
+  version = "0.18";
+  src = fetchgit {
+    url = "https://github.com/elm/compiler";
+    sha256 = "09fmrbfpc1kzc3p9h79w57b9qjhajdswc4jfm9gyjw95vsiwasgh";
+    rev = "eb97f2a5dd5421c708a91b71442e69d02453cc80";
+    fetchSubmodules = true;
+  };
+  isLibrary = true;
+  isExecutable = true;
+  libraryHaskellDepends = [
+    aeson aeson-pretty_0_7_2 ansi-terminal ansi-wl-pprint base binary
+    bytestring containers directory edit-distance filepath indents
+    language-ecmascript language-glsl mtl parsec pretty process text
+    union-find
+  ];
+  executableHaskellDepends = [
+    aeson base binary directory filepath process text
+  ];
+  testHaskellDepends = [
+    aeson aeson-pretty_0_7_2 ansi-terminal ansi-wl-pprint base binary
+    bytestring containers directory edit-distance filemanip filepath
+    HUnit indents language-ecmascript language-glsl mtl parsec pretty
+    process QuickCheck test-framework test-framework-hunit
+    test-framework-quickcheck2 text union-find
+  ];
+  homepage = "http://elm-lang.org";
+  description = "Values to help with elm-package, elm-make, and elm-lang.org.";
+  license = stdenv.lib.licenses.bsd3;
+  # Tests aren't passing, and the failing tests
+  # haven't been fixed upstream.
+  doCheck = false;
+}
diff --git a/pkgs/development/compilers/elm_0_18/packages/indents.nix b/pkgs/development/compilers/elm_0_18/packages/indents.nix
new file mode 100644
index 000000000000..6bf7fa7890e8
--- /dev/null
+++ b/pkgs/development/compilers/elm_0_18/packages/indents.nix
@@ -0,0 +1,11 @@
+{ mkDerivation, base, concatenative, mtl, parsec, stdenv }:
+mkDerivation {
+  pname = "indents";
+  version = "0.3.3";
+  sha256 = "b61f51ac894609cb5571cc3ded12db5de97185a8de236c69ec24c87457109f9a";
+  libraryHaskellDepends = [ base concatenative mtl parsec ];
+  doCheck = false;
+  homepage = "http://patch-tag.com/r/salazar/indents";
+  description = "indentation sensitive parser-combinators for parsec";
+  license = stdenv.lib.licenses.bsd3;
+}
diff --git a/pkgs/development/compilers/elm_0_18/versions.dat b/pkgs/development/compilers/elm_0_18/versions.dat
new file mode 100644
index 0000000000000000000000000000000000000000..c7dbaaf426c56e7100c4beedd37c74bf9c4e18cf
GIT binary patch
literal 101346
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%0D=GE^EzC&FhB=l$wKN&Dfg&+a7ra~pY6+-V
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%0A4~2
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
BplAR9

literal 0
HcmV?d00001

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index 10a38e12d902..c100267fa6e5 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -860,6 +860,7 @@ self: super: {
 
   # test suite does not compile with recent versions of QuickCheck
   integer-logarithms = dontCheck (super.integer-logarithms);
+  Diff = dontCheck super.Diff;
 
   # missing dependencies: blaze-html >=0.5 && <0.9, blaze-markup >=0.5 && <0.8
   digestive-functors-blaze = doJailbreak super.digestive-functors-blaze;
diff --git a/pkgs/development/haskell-modules/hackage-packages.nix b/pkgs/development/haskell-modules/hackage-packages.nix
index d839b73cfc5a..c747cca7560c 100644
--- a/pkgs/development/haskell-modules/hackage-packages.nix
+++ b/pkgs/development/haskell-modules/hackage-packages.nix
@@ -4295,7 +4295,7 @@ self: {
 
   "Diff" = callPackage
     ({ mkDerivation, array, base, directory, pretty, process
-     , QuickCheck, test-framework, test-framework-quickcheck2
+     , QuickCheck_2_11_3, test-framework, test-framework-quickcheck2
      }:
      mkDerivation {
        pname = "Diff";
@@ -4303,7 +4303,7 @@ self: {
        sha256 = "0bqcdvhxx8dmqc3793m6axg813wv9ldz2j37f1wygbbrbbndmdvp";
        libraryHaskellDepends = [ array base pretty ];
        testHaskellDepends = [
-         array base directory pretty process QuickCheck test-framework
+         array base directory pretty process QuickCheck_2_11_3 test-framework
          test-framework-quickcheck2
        ];
        description = "O(ND) diff algorithm in haskell";
@@ -15715,6 +15715,23 @@ self: {
        hydraPlatforms = stdenv.lib.platforms.none;
      }) {};
 
+  "QuickCheck_2_11_3" = callPackage
+    ({ mkDerivation, base, containers, deepseq, random
+     , template-haskell, tf-random, transformers
+     }:
+     mkDerivation {
+       pname = "QuickCheck";
+       version = "2.11.3";
+       sha256 = "0xhqk35fkzlbjcqbabg6962jkv8d688nzmz7ng4bm84x2d95d328";
+       libraryHaskellDepends = [
+         base containers deepseq random template-haskell tf-random
+         transformers
+       ];
+       testHaskellDepends = [ base ];
+       description = "Automatic testing of Haskell programs";
+       license = stdenv.lib.licenses.bsd3;
+     }) {};
+
   "QuickCheck" = callPackage
     ({ mkDerivation, base, containers, deepseq, erf, process, random
      , template-haskell, tf-random, transformers
@@ -22686,7 +22703,7 @@ self: {
 
   "aeson" = callPackage
     ({ mkDerivation, attoparsec, base, base-compat, base-orphans
-     , base16-bytestring, bytestring, containers, deepseq, directory
+     , base16-bytestring, bytestring, containers, contravariant, deepseq, directory
      , dlist, filepath, generic-deriving, ghc-prim, hashable
      , hashable-time, integer-logarithms, primitive, QuickCheck
      , quickcheck-instances, scientific, tagged, tasty, tasty-hunit
@@ -22700,7 +22717,7 @@ self: {
        revision = "1";
        editedCabalFile = "067y82gq86740j2zj4y6v7z9b5860ncg2g9lfnrpsnb9jqm7arl1";
        libraryHaskellDepends = [
-         attoparsec base base-compat bytestring containers deepseq dlist
+         attoparsec base base-compat bytestring containers contravariant deepseq dlist
          ghc-prim hashable primitive scientific tagged template-haskell text
          th-abstraction time time-locale-compat unordered-containers
          uuid-types vector
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index bc6801b563a5..2a5ce818dd54 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -6911,6 +6911,8 @@ in
 
   elmPackages = recurseIntoAttrs (callPackage ../development/compilers/elm { });
 
+  elmPackages_0_18 = recurseIntoAttrs (callPackage ../development/compilers/elm_0_18 { });
+
   apache-flex-sdk = callPackage ../development/compilers/apache-flex-sdk { };
 
   fasm = pkgsi686Linux.callPackage ../development/compilers/fasm {
