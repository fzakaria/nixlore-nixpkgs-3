From: "Nikolay Amiantov" <ab@fmap.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] haskell-ng: regenerate from Hackage
Date: Wed, 08 Apr 2015 09:36:32 +0000
Message-ID: <7259.patch.c2bbbf414337@nixpkgs.nixlore.dev>
In-Reply-To: <7259@nixpkgs.nixlore.dev>
References: <7259@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7259/commits/c2bbbf4143373a4dce52c91ce0c1808f74b496c9
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../haskell-modules/hackage-packages.nix      | 485 +++++++++---------
 1 file changed, 241 insertions(+), 244 deletions(-)

diff --git a/pkgs/development/haskell-modules/hackage-packages.nix b/pkgs/development/haskell-modules/hackage-packages.nix
index 2feb9f0326bc..11cdfc5efa3d 100644
--- a/pkgs/development/haskell-modules/hackage-packages.nix
+++ b/pkgs/development/haskell-modules/hackage-packages.nix
@@ -5954,8 +5954,8 @@ self: {
     ({ mkDerivation, base, bytestring, fuse, unix }:
      mkDerivation {
        pname = "HFuse";
-       version = "0.2.4.4";
-       sha256 = "1wsrf9y90dk27da9pm9m11hnrxwrqwvq6c9799b91a91mc2lxslc";
+       version = "0.2.4.5";
+       sha256 = "1894dk7flfdblyyrx0d1acznrdbjw41dnal45cqvrxz5vy4hd3p2";
        isLibrary = true;
        isExecutable = true;
        buildDepends = [ base bytestring unix ];
@@ -7604,8 +7604,8 @@ self: {
      }:
      mkDerivation {
        pname = "HaskellNet";
-       version = "0.4.2";
-       sha256 = "0mhzj2cxhbi2qi7llc81milsdc44cxhga3ypy227niky19xcwwlc";
+       version = "0.4.3";
+       sha256 = "1y7i7yi2c025l89hrrj2avzrszgfdjl8a4pii04lnxngq4b3nhmz";
        buildDepends = [
          array base base64-string bytestring cryptohash mime-mail mtl
          network old-time pretty text
@@ -12366,8 +12366,8 @@ self: {
      }:
      mkDerivation {
        pname = "Rasterific";
-       version = "0.5.2";
-       sha256 = "0d7s2p3lis7mndsjw2v4jkn9s9sicq6dwmg4l3hd361d7paxkqb4";
+       version = "0.5.2.1";
+       sha256 = "1wd12l4vpav3jsjf2mib5yrblys5aifwq6xniqm4l92qs5vjh4a2";
        buildDepends = [
          base dlist FontyFruity free JuicyPixels mtl primitive vector
          vector-algorithms
@@ -12696,7 +12696,7 @@ self: {
        description = "Binding to libSDL-ttf";
        license = stdenv.lib.licenses.mit;
        hydraPlatforms = stdenv.lib.platforms.none;
-     }) { inherit (pkgs) SDL2;  inherit (pkgs) SDL2_ttf;};
+     }) { inherit (pkgs) SDL2;  SDL2_ttf = null;};
 
   "SFML" = callPackage
     ({ mkDerivation, base, csfml-audio, csfml-graphics, csfml-network
@@ -16246,8 +16246,8 @@ self: {
     ({ mkDerivation, base, parsec, random, random-shuffle, text }:
      mkDerivation {
        pname = "acme-lolcat";
-       version = "0.1";
-       sha256 = "1v071plkm1drjcpg9qpvavpkc4mb2d6sc60jw9dr3qjdyyp3gl18";
+       version = "0.1.1";
+       sha256 = "08issbr9lgc2saqvgs80sxl1sgi7ig5jg6iykv1g1zl5k1kv2a32";
        buildDepends = [ base parsec random random-shuffle text ];
        homepage = "https://github.com/llelf/acme-lolcat";
        description = "LOLSPEAK translator";
@@ -16819,8 +16819,8 @@ self: {
      }:
      mkDerivation {
        pname = "aeson-casing";
-       version = "0.1.0.0";
-       sha256 = "0mlgrs6rb9vz67ggyrc51z1bm4586m6gwx54wg9dp8qb8jv3pknr";
+       version = "0.1.0.1";
+       sha256 = "0paspgxayshz007gibijrh4j141q0lxshl6h9nyn24lbkrs62nnb";
        buildDepends = [ aeson base ];
        testDepends = [
          aeson base tasty tasty-hunit tasty-quickcheck tasty-th
@@ -22271,8 +22271,8 @@ self: {
     ({ mkDerivation, base, ghc-prim, hspec, QuickCheck, setenv }:
      mkDerivation {
        pname = "base-compat";
-       version = "0.7.0";
-       sha256 = "1i52zamyalcyaq0sg38m7m5f1667yzdxi6shsf9rw7vr820pnbn4";
+       version = "0.7.1";
+       sha256 = "1kw3s8j8wljbbjx9gyxd2z5yyhcyj87s867gd6r0afz9m08mm6qa";
        buildDepends = [ base ghc-prim setenv ];
        testDepends = [ base hspec QuickCheck ];
        description = "A compatibility layer for base";
@@ -22479,8 +22479,8 @@ self: {
     ({ mkDerivation, base, deepseq, generics-sop, QuickCheck, text }:
      mkDerivation {
        pname = "basic-sop";
-       version = "0.1.0.4";
-       sha256 = "0gyg6801lwchksd5xvfjy45ygi7ah1z49gq7a485cjn5b7hpbxfh";
+       version = "0.1.0.5";
+       sha256 = "0zmjd11jckaknkifyif4zq5833cs2kxpm98j43viqc09w63brcx3";
        buildDepends = [ base deepseq generics-sop QuickCheck text ];
        description = "Basic examples and functions for generics-sop";
        license = stdenv.lib.licenses.bsd3;
@@ -29131,18 +29131,17 @@ self: {
 
   "cgi" = callPackage
     ({ mkDerivation, base, bytestring, containers, exceptions, mtl
-     , multipart, network, network-uri, old-locale, old-time, parsec
-     , xhtml
+     , mtl-compat, multipart, network, network-uri, old-locale, old-time
+     , parsec, xhtml
      }:
      mkDerivation {
        pname = "cgi";
-       version = "3001.2.2.1";
-       sha256 = "1cpljh62mw2fim5gwpd0ag9ais9953iyiiwqfbd2nb6swy5k1z1m";
+       version = "3001.2.2.2";
+       sha256 = "0q1pxpa8gi42c0hsidcdkhk5xr5anfrvhqsn3iksr9c0rllhz193";
        buildDepends = [
-         base bytestring containers exceptions mtl multipart network
-         network-uri old-locale old-time parsec xhtml
+         base bytestring containers exceptions mtl mtl-compat multipart
+         network network-uri old-locale old-time parsec xhtml
        ];
-       jailbreak = true;
        homepage = "https://github.com/cheecheeo/haskell-cgi";
        description = "A library for writing CGI programs";
        license = stdenv.lib.licenses.bsd3;
@@ -30292,10 +30291,9 @@ self: {
      }:
      mkDerivation {
        pname = "clash-prelude-quickcheck";
-       version = "0.1.0.0";
-       sha256 = "0rn02hf5vj4yirh13y9h2jh2818lhchpabg5v6yqhngdj8rxys34";
+       version = "0.1.1.0";
+       sha256 = "1yccczs5bpg5qc4zdp4qpgfy5mnf6h17s16dv77d54k4c3r90adz";
        buildDepends = [ base clash-prelude containers mtl QuickCheck ];
-       jailbreak = true;
        description = "QuickCheck instances for various types in the CλaSH Prelude";
        license = "unknown";
      }) {};
@@ -34248,21 +34246,6 @@ self: {
        hydraPlatforms = stdenv.lib.platforms.none;
      }) {};
 
-  "cpphs_1_18_9" = callPackage
-    ({ mkDerivation, base, directory, old-locale, old-time, polyparse
-     }:
-     mkDerivation {
-       pname = "cpphs";
-       version = "1.18.9";
-       sha256 = "0bf9p5izkag6iqlpf59znsv8107hg1xghgas4crw2gxai1z7bfq6";
-       isLibrary = true;
-       isExecutable = true;
-       buildDepends = [ base directory old-locale old-time polyparse ];
-       homepage = "http://projects.haskell.org/cpphs/";
-       description = "A liberalised re-implementation of cpp, the C pre-processor";
-       license = "LGPL";
-     }) {};
-
   "cpphs" = callPackage
     ({ mkDerivation, base, directory, old-locale, old-time, polyparse
      }:
@@ -35636,6 +35619,19 @@ self: {
        license = stdenv.lib.licenses.mit;
      }) {};
 
+  "cube" = callPackage
+    ({ mkDerivation, base, bytestring, cereal, containers, hspec, STL
+     }:
+     mkDerivation {
+       pname = "cube";
+       version = "0.1.0";
+       sha256 = "1rjn548g324hsb95wv31nybck3hs4sxgqjp4wl62cfs5glrsx1j6";
+       buildDepends = [ base bytestring cereal containers STL ];
+       testDepends = [ base bytestring cereal containers hspec STL ];
+       description = "Cubic DSL for 3D printing";
+       license = stdenv.lib.licenses.bsd3;
+     }) {};
+
   "cubical" = callPackage
     ({ mkDerivation, alex, array, base, BNFC, directory, filepath
      , happy, haskeline, mtl, transformers
@@ -43907,24 +43903,6 @@ self: {
        license = stdenv.lib.licenses.bsd3;
      }) {};
 
-  "equivalence_0_2_5" = callPackage
-    ({ mkDerivation, base, containers, mtl, QuickCheck, STMonadTrans
-     , template-haskell, test-framework, test-framework-quickcheck2
-     }:
-     mkDerivation {
-       pname = "equivalence";
-       version = "0.2.5";
-       sha256 = "014r9v81r7nj5pynfk3wa4lm4hk04123fgxkhb9a945wi6d9m5h3";
-       buildDepends = [ base containers mtl STMonadTrans ];
-       testDepends = [
-         base containers mtl QuickCheck STMonadTrans template-haskell
-         test-framework test-framework-quickcheck2
-       ];
-       homepage = "https://bitbucket.org/paba/equivalence/";
-       description = "Maintaining an equivalence relation implemented as union-find using STT";
-       license = stdenv.lib.licenses.bsd3;
-     }) {};
-
   "equivalence" = callPackage
     ({ mkDerivation, base, containers, mtl, QuickCheck, STMonadTrans
      , template-haskell, test-framework, test-framework-quickcheck2
@@ -44228,8 +44206,8 @@ self: {
      }:
      mkDerivation {
        pname = "esqueleto";
-       version = "2.1.2.2";
-       sha256 = "1sklvl3fl7sq64i5k5jrhc6xvfa4a1a6dfbnzl2alq65x73jzna6";
+       version = "2.1.2.3";
+       sha256 = "0pa4j9xd8hk2imfggkjxk08314jpi0fh9z0pkr7f8mix6rvqm8ir";
        buildDepends = [
          base conduit monad-logger persistent resourcet tagged text
          transformers unordered-containers
@@ -47227,10 +47205,13 @@ self: {
      mkDerivation {
        pname = "flow";
        version = "1.0.0";
+       revision = "1";
        sha256 = "15vr7d1fyabr9v9r9vnh9m2x0r2i0ggg714cc7r6zxhjbrrc9rbn";
+       editedCabalFile = "acf5b2b49db56bf047774bc90e57e6c81c5c4d413849d4cdff9dfaf4c71246ab";
        buildDepends = [ base ];
        testDepends = [ base doctest QuickCheck template-haskell ];
-       description = "Functions and operators for more understandable Haskell";
+       homepage = "http://taylor.fausak.me/flow/";
+       description = "Write more understandable Haskell";
        license = stdenv.lib.licenses.mit;
      }) {};
 
@@ -50807,8 +50788,8 @@ self: {
      }:
      mkDerivation {
        pname = "git-annex";
-       version = "5.20150327";
-       sha256 = "1yhqb6iig5ny90dg5ql0wbpdjza0qn8l6005d20k9dkyc9k98c0y";
+       version = "5.20150406.1";
+       sha256 = "11r4i1bwkkwwffqqk0s9w9brbc7xnkjr6qw7amzagk4lfvcvpsvi";
        isLibrary = false;
        isExecutable = true;
        buildDepends = [
@@ -51631,23 +51612,6 @@ self: {
        hydraPlatforms = stdenv.lib.platforms.none;
      }) {};
 
-  "gloss_1_9_2_1" = callPackage
-    ({ mkDerivation, base, bmp, bytestring, containers, ghc-prim
-     , gloss-rendering, GLUT, OpenGL
-     }:
-     mkDerivation {
-       pname = "gloss";
-       version = "1.9.2.1";
-       sha256 = "1fk7472lw4621gv64fv4mna8z1av15f7d0didpc9r22rdlkpa80l";
-       buildDepends = [
-         base bmp bytestring containers ghc-prim gloss-rendering GLUT OpenGL
-       ];
-       jailbreak = true;
-       homepage = "http://gloss.ouroborus.net";
-       description = "Painless 2D vector graphics, animations and simulations";
-       license = stdenv.lib.licenses.mit;
-     }) {};
-
   "gloss" = callPackage
     ({ mkDerivation, base, bmp, bytestring, containers, ghc-prim
      , gloss-rendering, GLUT, OpenGL
@@ -55379,12 +55343,12 @@ self: {
      , pandoc-citeproc, parsec, process, QuickCheck, random, regex-base
      , regex-tdfa, snap-core, snap-server, system-filepath, tagsoup
      , test-framework, test-framework-hunit, test-framework-quickcheck2
-     , text, time
+     , text, time, time-locale-compat
      }:
      mkDerivation {
        pname = "hakyll";
-       version = "4.6.7.1";
-       sha256 = "125yp7ng3w91n6gvalbm3g1fj7p4zfx6fzdjcdgil2fsrcsxbcy6";
+       version = "4.6.8.0";
+       sha256 = "13wpz0n0jx7slbmhffidsq1xiykp4l68grw70rxg8xn2sbql443q";
        isLibrary = true;
        isExecutable = true;
        buildDepends = [
@@ -55393,6 +55357,7 @@ self: {
          http-conduit http-types lrucache mtl network network-uri old-locale
          old-time pandoc pandoc-citeproc parsec process random regex-base
          regex-tdfa snap-core snap-server system-filepath tagsoup text time
+         time-locale-compat
        ];
        testDepends = [
          base binary blaze-html blaze-markup bytestring cmdargs containers
@@ -57854,10 +57819,8 @@ self: {
      }:
      mkDerivation {
        pname = "haskell-src-meta";
-       version = "0.6.0.8";
-       revision = "1";
-       sha256 = "1fv228n9zbqa52aif7pkylrqgz2n63xhxly9f828i18xf02rmxnk";
-       editedCabalFile = "98609677e15a08af231b3bb957670cb1de50132625a36ef1fc83d530fb319f8a";
+       version = "0.6.0.9";
+       sha256 = "18dhgfaski58lxgfga9dy1kcmb049758z2r55y0yyw855rdi1rxf";
        buildDepends = [
          base haskell-src-exts pretty syb template-haskell th-orphans
          uniplate
@@ -59529,49 +59492,54 @@ self: {
      }) {};
 
   "hbro" = callPackage
-    ({ mkDerivation, base, bytestring, classy-prelude, cond, containers
-     , data-default, dyre, errors, glib, gtk3, hslogger, integer-simple
-     , lens, lifted-async, lifted-base, monad-control, mtl, network-uri
-     , pango, parsec, process, safe, semigroups, stm, system-fileio
-     , text, time, transformers, transformers-base, unix, webkitgtk3
-     , zeromq4-haskell
+    ({ mkDerivation, aeson, base, bytestring, classy-prelude, cond
+     , containers, data-default-class, dyre, errors, fast-logger, glib
+     , gtk3, integer-simple, lens, lifted-async, lifted-base
+     , monad-control, monad-logger, mtl, network-uri
+     , optparse-applicative, pango, parsec, process, resourcet, safe
+     , semigroups, stm-chans, system-fileio, text, time, transformers
+     , transformers-base, unix, webkitgtk3, zeromq4-haskell
      }:
      mkDerivation {
        pname = "hbro";
-       version = "1.2.0.0";
-       sha256 = "1cjg35rx9j7cg36ln2sbzdaiz4sqblgcc13k5giklrw4qfp0vccy";
+       version = "1.3.0.0";
+       sha256 = "114g9dz9f7s59s9d8hb38qffmdif617nhbs2z9vsdqmylgirirmz";
        isLibrary = true;
        isExecutable = true;
        buildDepends = [
-         base bytestring classy-prelude cond containers data-default dyre
-         errors glib gtk3 hslogger integer-simple lens lifted-async
-         lifted-base monad-control mtl network-uri pango parsec process safe
-         semigroups stm system-fileio text time transformers
+         aeson base bytestring classy-prelude cond containers
+         data-default-class dyre errors fast-logger glib gtk3 integer-simple
+         lens lifted-async lifted-base monad-control monad-logger mtl
+         network-uri optparse-applicative pango parsec process resourcet
+         safe semigroups stm-chans system-fileio text time transformers
          transformers-base unix webkitgtk3 zeromq4-haskell
        ];
        jailbreak = true;
-       homepage = "https://bitbucket.org/k0ral/hbro";
-       description = "Minimal KISS-compliant browser";
+       homepage = "https://github.com/k0ral/hbro";
+       description = "Minimal extensible web-browser";
        license = "unknown";
        broken = true;
      }) { integer-simple = null;};
 
   "hbro-contrib" = callPackage
-    ({ mkDerivation, base, classy-prelude, containers, glib, gtk3, hbro
-     , monad-control, mtl, network-uri, pango, parsec, process, safe
+    ({ mkDerivation, aeson, aeson-pretty, base, bytestring
+     , classy-prelude, containers, glib, gtk3, hbro, lens, monad-control
+     , mtl, network-uri, pango, parsec, process, resourcet, safe
      , system-fileio, text, time, transformers-base, unix, webkitgtk3
      }:
      mkDerivation {
        pname = "hbro-contrib";
-       version = "1.2.0.0";
-       sha256 = "1hall154r07jribdipp68mf71yrdw77bm7h48scm127950z4y0rz";
+       version = "1.3.0.0";
+       revision = "1";
+       sha256 = "09q7n5x61gsrjcv7ixh36daq3hj4sip5iph5ll7pfwpqd9mhxq95";
+       editedCabalFile = "1df0341291f1e2820b8b0833b4951a555a96df54b3ef7cee754d32a6e53c69f0";
        buildDepends = [
-         base classy-prelude containers glib gtk3 hbro monad-control mtl
-         network-uri pango parsec process safe system-fileio text time
-         transformers-base unix webkitgtk3
+         aeson aeson-pretty base bytestring classy-prelude containers glib
+         gtk3 hbro lens monad-control mtl network-uri pango parsec process
+         resourcet safe system-fileio text time transformers-base unix
+         webkitgtk3
        ];
-       jailbreak = true;
-       homepage = "https://bitbucket.org/k0ral/hbro-contrib";
+       homepage = "https://github.com/k0ral/hbro-contrib";
        description = "Third-party extensions to hbro";
        license = "unknown";
      }) {};
@@ -59934,15 +59902,15 @@ self: {
      }:
      mkDerivation {
        pname = "hdevtools";
-       version = "0.1.0.6";
-       sha256 = "1plpkdhjv2493zy7fdn3a6cwdava0yrqqkzyn3wddi9f70xd62ak";
+       version = "0.1.0.7";
+       sha256 = "1amjhk81v3p9b9p3fyi11rqqd8isaq5ckb43v86zasb5crmyx2q9";
        isLibrary = false;
        isExecutable = true;
        buildDepends = [
          base Cabal cmdargs directory filepath ghc ghc-paths network syb
          time unix
        ];
-       homepage = "https://github.com/bitc/hdevtools/";
+       homepage = "https://github.com/schell/hdevtools/";
        description = "Persistent GHC powered background server for FAST haskell development tools";
        license = stdenv.lib.licenses.mit;
      }) {};
@@ -63322,8 +63290,8 @@ self: {
      }:
      mkDerivation {
        pname = "hoauth2";
-       version = "0.4.6";
-       sha256 = "1sn2m1vpbkbiv7lyhffgkcs1ck7680qqgi7d8hk2b02ca53lw8wp";
+       version = "0.4.7";
+       sha256 = "1y4bp6b7jxm4cx0xx27kff835jzxdnxiivf9kky2f2q65aj3q9xq";
        isLibrary = true;
        isExecutable = true;
        buildDepends = [
@@ -67927,8 +67895,8 @@ self: {
      }:
      mkDerivation {
        pname = "html-conduit";
-       version = "1.1.1.1";
-       sha256 = "1bsr0fsy7k606m477c4rxdh7j71nyrp86f1lg9wlwnbm31vrhw00";
+       version = "1.1.1.2";
+       sha256 = "116sg4wig2irqqaha257h99ajgqdq6i3jbksvqn1ywqzq96lcx34";
        buildDepends = [
          base bytestring conduit conduit-extra containers resourcet
          system-filepath tagstream-conduit text transformers xml-conduit
@@ -68201,8 +68169,8 @@ self: {
      }:
      mkDerivation {
        pname = "http-client";
-       version = "0.4.10";
-       sha256 = "1llvhchjv86zfhyrf8zc4lnq3z3ryl9cg5lwy4fphnf537zg2c2c";
+       version = "0.4.11";
+       sha256 = "0lzrvkja3na2s6r4ixgnj7fx8gjm02bxxs101d69d6s3b0n80phb";
        buildDepends = [
          array base base64-bytestring blaze-builder bytestring
          case-insensitive clock containers cookie data-default-class deepseq
@@ -70248,8 +70216,8 @@ self: {
      }:
      mkDerivation {
        pname = "ide-backend";
-       version = "0.9.0.6";
-       sha256 = "0dskhqcxhl7vq4mgbbb4bcfn78xlrf8gii4jlrx5i4psi583jqzq";
+       version = "0.9.0.7";
+       sha256 = "0z85pxf4hmk0b374y3wrxsjx7lvmqhgb3k5153yfd08rh606p0s3";
        isLibrary = true;
        isExecutable = true;
        buildDepends = [
@@ -73683,8 +73651,8 @@ self: {
      }:
      mkDerivation {
        pname = "jose";
-       version = "0.3.41.0";
-       sha256 = "035kbwskcf36phcj2s33kx4jjw6km2sw0rm8jbad82d33h67yxah";
+       version = "0.3.41.1";
+       sha256 = "1grb1yq3knm7hniqiivkx76mxkgacyq2qa12mv5lz097w7bldf4l";
        buildDepends = [
          aeson attoparsec base base64-bytestring bifunctors byteable
          bytestring crypto-pubkey crypto-pubkey-types crypto-random
@@ -73715,8 +73683,8 @@ self: {
      }:
      mkDerivation {
        pname = "jose-jwt";
-       version = "0.4.2";
-       sha256 = "1vz32w4yd5yfk3wcsdicfy3qczwcf9hldx19jwf4ihsfyk4hdpzr";
+       version = "0.5";
+       sha256 = "0pk6fq3wsbl6pl79dcyns1c94xmv98acfr6rbxhyfqmc5lys759s";
        buildDepends = [
          aeson base base64-bytestring byteable bytestring cereal cipher-aes
          containers crypto-cipher-types crypto-numbers crypto-pubkey
@@ -74058,6 +74026,7 @@ self: {
          mtl QuickCheck stm stm-conduit test-framework
          test-framework-quickcheck2 text unordered-containers
        ];
+       jailbreak = true;
        homepage = "https://github.com/xenog/json-rpc";
        description = "Fully-featured JSON-RPC 2.0 library";
        license = stdenv.lib.licenses.publicDomain;
@@ -74136,13 +74105,12 @@ self: {
      }:
      mkDerivation {
        pname = "json-sop";
-       version = "0.1.0.3";
-       sha256 = "1i23k96ncy0qb6fc3wb851zqck4qcf18vm569i0qinbxd8w9bgaq";
+       version = "0.1.0.4";
+       sha256 = "02x65fh0s3gl8adij8xg8mgqp7p3jj4yjhhvch51zgbhcflsb7cv";
        buildDepends = [
          aeson base generics-sop lens-sop tagged text time transformers
          unordered-containers vector
        ];
-       jailbreak = true;
        description = "Generics JSON (de)serialization using generics-sop";
        license = stdenv.lib.licenses.bsd3;
      }) {};
@@ -74351,8 +74319,8 @@ self: {
      }:
      mkDerivation {
        pname = "jukebox";
-       version = "0.1.2";
-       sha256 = "01gdb7wi65idws4q2bbxzna07s3y0wd4p7npawm7rdiyfp3pg92k";
+       version = "0.1.3";
+       sha256 = "024q90vsphh3ka4p2l0xmyvp874jp5a61s4gwmg985v5b54srzh5";
        isLibrary = true;
        isExecutable = true;
        buildDepends = [
@@ -76081,8 +76049,8 @@ self: {
      }:
      mkDerivation {
        pname = "language-c-quote";
-       version = "0.10.2";
-       sha256 = "036jjhzx98k1vgdlkx1mlwvb2wz3sw8sflb7c4wxcg05hjnb05ki";
+       version = "0.10.2.1";
+       sha256 = "0klr7b4sdi8bsln9hw3xa56d3s1h869zkyqnm97fiyvzar91g532";
        buildDepends = [
          array base bytestring containers exception-mtl
          exception-transformers filepath haskell-src-meta mainland-pretty
@@ -79304,19 +79272,19 @@ self: {
      }) {};
 
   "llvm-extra" = callPackage
-    ({ mkDerivation, base, containers, cpuid, llvm-tf, tfp
+    ({ mkDerivation, base, containers, cpuid, llvm-tf, non-empty, tfp
      , transformers, unsafe, utility-ht
      }:
      mkDerivation {
        pname = "llvm-extra";
-       version = "0.5";
-       sha256 = "0zbzc5y0wd5wkyf1nnvafm5r6g6asrnnkn66qqin9awvz0prkmy4";
+       version = "0.6";
+       sha256 = "0nlh5l070zc7y1jpwnyxnc0223w8xaw0z92agmigiw6bm8vcs568";
        isLibrary = true;
        isExecutable = true;
        buildDepends = [
-         base containers cpuid llvm-tf tfp transformers unsafe utility-ht
+         base containers cpuid llvm-tf non-empty tfp transformers unsafe
+         utility-ht
        ];
-       jailbreak = true;
        homepage = "http://code.haskell.org/~thielema/llvm-extra/";
        description = "Utility functions for the llvm interface";
        license = stdenv.lib.licenses.bsd3;
@@ -79346,8 +79314,8 @@ self: {
      }:
      mkDerivation {
        pname = "llvm-general";
-       version = "3.4.5.1";
-       sha256 = "13fnr4dpflbfywmdq1r7fxv16lcywwv4a300j8z59xclcskvpajr";
+       version = "3.4.5.2";
+       sha256 = "1n6c1dna2lw3z36y6pnx15qsqwdmdd0cki0snh4yhbfjvcz5lack";
        buildDepends = [
          array base bytestring containers llvm-general-pure mtl parsec
          setenv template-haskell transformers transformers-compat
@@ -79372,8 +79340,8 @@ self: {
      }:
      mkDerivation {
        pname = "llvm-general-pure";
-       version = "3.4.5.1";
-       sha256 = "0j08pff3lrzbxpfz73ywxh27ps79c875qvp49swjm14zc6kbsyvy";
+       version = "3.4.5.2";
+       sha256 = "1ybrn3y10nz69jsmhhzv652skyd4d4xb6b89zlc4n5xvrpxxg36j";
        buildDepends = [
          base containers mtl parsec setenv template-haskell transformers
          transformers-compat
@@ -79482,19 +79450,19 @@ self: {
      }) {};
 
   "llvm-tf" = callPackage
-    ({ mkDerivation, base, containers, llvm-base, process, tfp
-     , transformers
+    ({ mkDerivation, base, containers, llvm-ffi, non-empty, process
+     , storable-record, tfp, transformers, utility-ht
      }:
      mkDerivation {
        pname = "llvm-tf";
-       version = "3.0.2";
-       sha256 = "1hm1yk5zmp9g8c6ddgpa4hyf9skj0ixra1d0wjnw2vylr48g0rj5";
+       version = "3.0.3.1";
+       sha256 = "0bkx86gv5f7w14hxny6h36balsklscxzm3qakv8f2ana0bk1sv09";
        isLibrary = true;
        isExecutable = true;
        buildDepends = [
-         base containers llvm-base process tfp transformers
+         base containers llvm-ffi non-empty process storable-record tfp
+         transformers utility-ht
        ];
-       jailbreak = true;
        description = "Bindings to the LLVM compiler toolkit using type families";
        license = stdenv.lib.licenses.bsd3;
      }) {};
@@ -81475,8 +81443,8 @@ self: {
      }:
      mkDerivation {
        pname = "mangopay";
-       version = "1.10.2";
-       sha256 = "0lf5f47h4hiqsdr36z2hsq5lrx6xp0imwy6g7qq4zcs3fgz6fdsh";
+       version = "1.11";
+       sha256 = "1ipw08z1p4kl9b682jl061g87df8kljxn4cdbfz6fx7g82ab58g3";
        isLibrary = true;
        isExecutable = true;
        buildDepends = [
@@ -81495,7 +81463,6 @@ self: {
          template-haskell text time tls transformers transformers-base
          unordered-containers utf8-string vector wai warp x509-system
        ];
-       jailbreak = true;
        homepage = "https://github.com/prowdsponsor/mangopay";
        description = "Bindings to the MangoPay API";
        license = stdenv.lib.licenses.bsd3;
@@ -82403,6 +82370,30 @@ self: {
        license = stdenv.lib.licenses.bsd3;
      }) {};
 
+  "memcache-haskell" = callPackage
+    ({ mkDerivation, attoparsec, base, bytestring, containers, hashable
+     , hashtables, HUnit, mtl, network, network-conduit, QuickCheck
+     , resourcet, split, stm, test-framework, test-framework-hunit
+     , test-framework-quickcheck2, test-framework-th, transformers
+     }:
+     mkDerivation {
+       pname = "memcache-haskell";
+       version = "0.0.10";
+       sha256 = "1k853wc1rqwq4wrsk72qs4gravd7scdgi4cvsjzjg8w0vn0scqm2";
+       isLibrary = true;
+       isExecutable = true;
+       buildDepends = [
+         attoparsec base bytestring containers hashable hashtables mtl
+         network network-conduit resourcet split stm transformers
+       ];
+       testDepends = [
+         base bytestring HUnit network QuickCheck split test-framework
+         test-framework-hunit test-framework-quickcheck2 test-framework-th
+       ];
+       jailbreak = true;
+       license = stdenv.lib.licenses.mit;
+     }) {};
+
   "memcached" = callPackage
     ({ mkDerivation, base, bytestring, network, utf8-light }:
      mkDerivation {
@@ -84367,8 +84358,8 @@ self: {
      }:
      mkDerivation {
        pname = "monad-unlift";
-       version = "0.1.0.0";
-       sha256 = "188xs20whrq9kqqc2rwlxframxsw19qc9fv0cdz1c7dk6h1s8anz";
+       version = "0.1.0.1";
+       sha256 = "0mgz9yxyvsrxp7l01frr7qdlpqg2krci472fj4id2ndnn7gk4mmf";
        buildDepends = [
          base constraints exceptions monad-control mtl mutable-containers
          stm transformers transformers-base
@@ -86420,7 +86411,8 @@ self: {
        homepage = "https://github.com/bos/mysql";
        description = "A low-level MySQL client library";
        license = stdenv.lib.licenses.bsd3;
-     }) { mysql = null;  inherit (pkgs) openssl;  inherit (pkgs) zlib;};
+     }) { inherit (pkgs) mysql;  inherit (pkgs) openssl;
+          inherit (pkgs) zlib;};
 
   "mysql-effect" = callPackage
     ({ mkDerivation, base, bytestring, extensible-effects, mysql
@@ -86479,8 +86471,8 @@ self: {
      }:
      mkDerivation {
        pname = "mysql-simple-typed";
-       version = "0.1.0.0";
-       sha256 = "1glqiimxv0b4s0isd5c9n365j7nmy7k9bqkm2ccsi6rxhzlm9aqw";
+       version = "0.1.1.1";
+       sha256 = "0cizs7c51884j05409nc8ldzlsbjcwpwc1ral1p1g1c98y1mpkcc";
        buildDepends = [
          base haskell-src-meta mysql mysql-simple template-haskell
          typedquery utf8-string
@@ -87118,14 +87110,14 @@ self: {
      }:
      mkDerivation {
        pname = "nested-routes";
-       version = "0.0.2";
-       sha256 = "0gajlb66cqnsi8svs98cil7clhlwdwh5fhdx19vy8mlvl99d9ri8";
+       version = "0.1";
+       sha256 = "0fz6lshm79iy62bxgg22bgrn8irgfalp5a3dllzlhbci8q5xs02k";
        buildDepends = [
          aeson base blaze-html bytestring containers http-types lucid mtl
          pseudo-trie semigroups text transformers wai wai-extra
        ];
        testDepends = [ base hspec QuickCheck quickcheck-instances ];
-       description = "Like scotty, but nested";
+       description = "Declarative, compositional Wai responses";
        license = stdenv.lib.licenses.bsd3;
      }) {};
 
@@ -87554,8 +87546,8 @@ self: {
      }:
      mkDerivation {
        pname = "network-bitcoin";
-       version = "1.8.0";
-       sha256 = "00gffxnsij6m7mr539983ry8n6n8zm6hk6fwlh6fxsj5kv34nprj";
+       version = "1.8.1";
+       sha256 = "0gw04wh24j4vpyvx0wy0bdhh3dkwdxrg2laq7vsvwlpzwgcny99h";
        isLibrary = true;
        isExecutable = true;
        buildDepends = [
@@ -90123,8 +90115,8 @@ self: {
      }:
      mkDerivation {
        pname = "optimal-blocks";
-       version = "0.0.1";
-       sha256 = "0hn60fapmldk1dhg56n0j1vch07pqii49hk2k3d23v7sliv8bhwy";
+       version = "0.1.0";
+       sha256 = "1863sh22yfy7i5ibqjsp3bzbaxjd7vwhy2j3r523qrcci0xs8n9b";
        isLibrary = true;
        isExecutable = true;
        buildDepends = [ base bytestring cryptohash deepseq hex vector ];
@@ -90424,19 +90416,21 @@ self: {
      }) {};
 
   "orgmode-parse" = callPackage
-    ({ mkDerivation, attoparsec, base, free, HUnit, old-locale, tasty
-     , tasty-hunit, text, thyme, unordered-containers
+    ({ mkDerivation, aeson, attoparsec, base, bytestring, containers
+     , free, hashable, HUnit, old-locale, tasty, tasty-hunit, text
+     , thyme, unordered-containers
      }:
      mkDerivation {
        pname = "orgmode-parse";
-       version = "0.0.2.1";
-       sha256 = "0jlajb6gvlh5w0b011129vqq46mb6kl5lh1bnih3k19hm0kd50fz";
+       version = "0.1.0";
+       sha256 = "1n1azp4ymsc9z89x39ycxx45hax8h2pqyr18q9sc88rawr31k4f8";
        buildDepends = [
-         attoparsec base free old-locale text thyme unordered-containers
+         aeson attoparsec base bytestring containers free hashable
+         old-locale text thyme unordered-containers
        ];
        testDepends = [
-         attoparsec base HUnit old-locale tasty tasty-hunit text thyme
-         unordered-containers
+         aeson attoparsec base bytestring containers hashable HUnit
+         old-locale tasty tasty-hunit text thyme unordered-containers
        ];
        jailbreak = true;
        description = "A parser and writer for org-mode flavored documents";
@@ -90557,8 +90551,8 @@ self: {
     ({ mkDerivation, base, containers, parsec, split, uniplate }:
      mkDerivation {
        pname = "ottparse-pretty";
-       version = "0.1.2.4";
-       sha256 = "0zwqwx19k4zq87fnpj9akdqnqpmbfmyw0m24ghxn0nvs51vbp3lh";
+       version = "0.1.2.5";
+       sha256 = "1dwl9jbrhw5b7z2imlnkn8qjk36z06gqca4y9h8r85phsdkyzbm4";
        isLibrary = false;
        isExecutable = true;
        buildDepends = [ base containers parsec split uniplate ];
@@ -93326,8 +93320,8 @@ self: {
      }:
      mkDerivation {
        pname = "pinboard";
-       version = "0.6.4";
-       sha256 = "1v870whyk96imsx0ld6a3yc2am6ywjwmixh0g7b916xf8vdh727w";
+       version = "0.6.5";
+       sha256 = "0xnxdnr2ifn0z78jzibg64znki2jppfy13fsl7s8vwrw0i5ys7a8";
        buildDepends = [
          aeson base bytestring containers either haskell-src-exts HsOpenSSL
          http-streams http-types io-streams mtl network old-locale random
@@ -94204,8 +94198,8 @@ self: {
     ({ mkDerivation, base, template-haskell, th-expand-syns }:
      mkDerivation {
        pname = "plugins-multistage";
-       version = "0.5.1";
-       sha256 = "024lm002rywwkjyvz38j9xlgqbvbzjppj349kipwy0xicf2hdv2c";
+       version = "0.5.2";
+       sha256 = "0ij2yyf7kw0a3hhcih1fc96vsjxy7bd6ny0rbnikildydld5842g";
        buildDepends = [ base template-haskell th-expand-syns ];
        description = "Dynamic linking for embedded DSLs with staged compilation";
        license = stdenv.lib.licenses.bsd3;
@@ -96913,17 +96907,12 @@ self: {
      }) {};
 
   "pseudo-trie" = callPackage
-    ({ mkDerivation, base, data-default, hspec, QuickCheck
-     , quickcheck-instances, semigroups
-     }:
+    ({ mkDerivation, base, semigroups }:
      mkDerivation {
        pname = "pseudo-trie";
-       version = "0.0.4";
-       sha256 = "0v1j9ml746h3lpj5cvcwcwjan7vwqaadvblxnb0gl9in4k2kk0yz";
-       buildDepends = [ base QuickCheck quickcheck-instances semigroups ];
-       testDepends = [
-         base data-default hspec QuickCheck quickcheck-instances semigroups
-       ];
+       version = "0.0.4.2";
+       sha256 = "0b09qxgxv86wmcsns2rl00pna0a3jfngddyzk9dfjk1xjaq8cb59";
+       buildDepends = [ base semigroups ];
        description = "A tagged rose-tree with short circuited unique leaves";
        license = stdenv.lib.licenses.bsd3;
      }) {};
@@ -98781,8 +98770,8 @@ self: {
      }:
      mkDerivation {
        pname = "rasterific-svg";
-       version = "0.1.0.3";
-       sha256 = "1qzvqbkgj97wdiknlas57z2lfi311v0b5w68z6ni2il8hnnjrj64";
+       version = "0.1.1";
+       sha256 = "16nnvy3vvks4bc6nbm7m5cc0z195z2xk2qbnlar06axv7kqvwps6";
        isLibrary = true;
        isExecutable = true;
        buildDepends = [
@@ -98790,7 +98779,6 @@ self: {
          JuicyPixels lens linear mtl optparse-applicative Rasterific
          scientific svg-tree text transformers vector
        ];
-       jailbreak = true;
        description = "SVG renderer based on Rasterific";
        license = stdenv.lib.licenses.bsd3;
      }) {};
@@ -99084,8 +99072,8 @@ self: {
      }:
      mkDerivation {
        pname = "reactive-banana";
-       version = "0.8.0.4";
-       sha256 = "1rvdf8gg7yiq9ajy7k5a95vdggwvig6snrnav2vfvdzvcp6ha8i9";
+       version = "0.8.1.0";
+       sha256 = "166bw6lr3jd0m7b9hfr45lwyvyrggkz0xqh6ybqwvcpmc5h99dcg";
        buildDepends = [
          base containers hashable pqueue transformers unordered-containers
          vault
@@ -104580,7 +104568,7 @@ self: {
        description = "Binding to libSDL2-ttf";
        license = stdenv.lib.licenses.mit;
        hydraPlatforms = stdenv.lib.platforms.none;
-     }) { inherit (pkgs) SDL2;  inherit (pkgs) SDL2_ttf;};
+     }) { inherit (pkgs) SDL2;  SDL2_ttf = null;};
 
   "sdnv" = callPackage
     ({ mkDerivation, base, binary, bytestring }:
@@ -108149,7 +108137,9 @@ self: {
      mkDerivation {
        pname = "snap";
        version = "0.14.0.2";
+       revision = "1";
        sha256 = "1yv1snkibsqd7cdxyqi7c8gvnv1hzzhw5jlk19kps526n5xvay7r";
+       editedCabalFile = "1640756ec7bfd3130869dce451904d6cc762ab6c8b8128982933fba80f325c92";
        isLibrary = true;
        isExecutable = true;
        buildDepends = [
@@ -109711,7 +109701,9 @@ self: {
      mkDerivation {
        pname = "sourcemap";
        version = "0.1.3.0";
+       revision = "1";
        sha256 = "1flfsjs2z2zjzqwvmc2vcibvxh19s89ah4s560xr2s5mhdqwbkk5";
+       editedCabalFile = "aa8b674ddb6f30642da0a391ad3481b44241f9f1cb2ee661503e59dac3ca2053";
        buildDepends = [
          aeson attoparsec base bytestring process text unordered-containers
          utf8-string
@@ -110902,11 +110894,12 @@ self: {
      }:
      mkDerivation {
        pname = "stack-prism";
-       version = "0.1.2";
-       sha256 = "01iz7x2f3pyagk42baryj9qgklcif8ias05cipyn349x3wgaqzz6";
+       version = "0.1.3";
+       sha256 = "0v69gd81b7qaci3f9bmlvpvhnzdksqx4nvazxghrmdq04f28gfjm";
        buildDepends = [
          base profunctors tagged template-haskell transformers
        ];
+       testDepends = [ base template-haskell ];
        homepage = "https://github.com/MedeaMelana/stack-prism";
        description = "Stack prisms";
        license = stdenv.lib.licenses.bsd3;
@@ -110957,8 +110950,8 @@ self: {
      }:
      mkDerivation {
        pname = "stackage-curator";
-       version = "0.7.2.1";
-       sha256 = "0ynx9xmhnb5vjzpz41b7n2wzfpindn8zs2lf9rf2yajvd1rnq3hr";
+       version = "0.7.3";
+       sha256 = "0qyd08c4npnyjbqs3lga1kzwr31xsxxi3m1jkhyjia0s49aijv8m";
        isLibrary = true;
        isExecutable = true;
        buildDepends = [
@@ -111476,8 +111469,8 @@ self: {
      }:
      mkDerivation {
        pname = "steeloverseer";
-       version = "1.1.0.3";
-       sha256 = "12rivdszviksp1czxj71scbzj1b2xan6kq0f5aqlyrjcnbyrxa7s";
+       version = "1.1.0.4";
+       sha256 = "1wqhjg6xw2k863fkfhq0i706c399xsv7z7gaf61x7l9wrc91pcbn";
        isLibrary = false;
        isExecutable = true;
        buildDepends = [
@@ -111574,24 +111567,25 @@ self: {
 
   "stm-conduit" = callPackage
     ({ mkDerivation, async, base, cereal, cereal-conduit, conduit
-     , conduit-extra, directory, HUnit, lifted-async, lifted-base
-     , monad-control, monad-loops, QuickCheck, resourcet, stm, stm-chans
-     , test-framework, test-framework-hunit, test-framework-quickcheck2
-     , transformers
+     , conduit-combinators, conduit-extra, directory, doctest, ghc-prim
+     , HUnit, lifted-async, lifted-base, monad-control, monad-loops
+     , QuickCheck, resourcet, stm, stm-chans, test-framework
+     , test-framework-hunit, test-framework-quickcheck2, transformers
+     , void
      }:
      mkDerivation {
        pname = "stm-conduit";
-       version = "2.5.4";
-       sha256 = "1pwsv9724b6g80l53wwziv2sajaxc2mwl3mxldpzd0v48zaajflk";
+       version = "2.6.0";
+       sha256 = "0lhqhsvisyn4wgj5qk0slzbgy7lbmzgcryi4vlw1d058nsjnpxwj";
        buildDepends = [
-         async base cereal cereal-conduit conduit conduit-extra directory
-         lifted-async lifted-base monad-control monad-loops resourcet stm
-         stm-chans transformers
+         async base cereal cereal-conduit conduit conduit-combinators
+         conduit-extra directory ghc-prim lifted-async lifted-base
+         monad-control monad-loops resourcet stm stm-chans transformers void
        ];
        testDepends = [
-         base conduit directory HUnit QuickCheck resourcet stm stm-chans
-         test-framework test-framework-hunit test-framework-quickcheck2
-         transformers
+         base conduit conduit-combinators directory doctest HUnit QuickCheck
+         resourcet stm stm-chans test-framework test-framework-hunit
+         test-framework-quickcheck2 transformers
        ];
        homepage = "https://github.com/wowus/stm-conduit";
        description = "Introduces conduits to channels, and promotes using conduits concurrently";
@@ -112974,8 +112968,8 @@ self: {
      }:
      mkDerivation {
        pname = "svg-tree";
-       version = "0.1.1";
-       sha256 = "19bh640jzpw03k5vc9471qh2cf4nr3nz8s5axk0bxpss1dpz26fs";
+       version = "0.2";
+       sha256 = "1qn1xq1lbbqpy0jpw67gq9f8ng46hyxm43lvb8q0ifn5ll2grn36";
        buildDepends = [
          attoparsec base bytestring containers JuicyPixels lens linear mtl
          scientific text transformers vector xml
@@ -113702,15 +113696,15 @@ self: {
 
   "synthesizer-llvm" = callPackage
     ({ mkDerivation, base, containers, event-list, filepath, llvm-extra
-     , llvm-tf, midi, non-empty, non-negative, numeric-prelude, random
-     , sox, storable-record, storable-tuple, storablevector
-     , synthesizer-core, synthesizer-midi, tfp, transformers, unsafe
-     , utility-ht, vault
+     , llvm-tf, midi, non-empty, non-negative, numeric-prelude
+     , QuickCheck, random, sox, storable-record, storable-tuple
+     , storablevector, synthesizer-core, synthesizer-midi, tfp
+     , transformers, unsafe, utility-ht, vault
      }:
      mkDerivation {
        pname = "synthesizer-llvm";
-       version = "0.6";
-       sha256 = "1cbqcabgxc358799l2ch9hzcgd1chwz226wbg79ndl0f17kf9hg8";
+       version = "0.7.0.1";
+       sha256 = "04mzsdwf8n31nqjlv7ryylx64mvhcfkx6r8jq1yijvnb1pih4vk2";
        isLibrary = true;
        isExecutable = true;
        buildDepends = [
@@ -113719,6 +113713,10 @@ self: {
          storable-tuple storablevector synthesizer-core synthesizer-midi tfp
          transformers unsafe utility-ht vault
        ];
+       testDepends = [
+         base llvm-extra llvm-tf numeric-prelude QuickCheck random
+         storablevector synthesizer-core tfp utility-ht
+       ];
        jailbreak = true;
        homepage = "http://www.haskell.org/haskellwiki/Synthesizer";
        description = "Efficient signal processing using runtime compilation";
@@ -114939,20 +114937,20 @@ self: {
   "tasty-silver" = callPackage
     ({ mkDerivation, ansi-terminal, async, base, bytestring, containers
      , deepseq, directory, filepath, mtl, optparse-applicative, process
-     , process-extras, stm, tagged, tasty, tasty-hunit, temporary-rc
-     , text, transformers
+     , process-extras, stm, tagged, tasty, tasty-hunit, temporary, text
+     , transformers
      }:
      mkDerivation {
        pname = "tasty-silver";
-       version = "3.1.2";
-       sha256 = "0yghvl3ld09fzkyn4w6y8bb7715gqsrmk92lb2n5w9z9bc1azxvg";
+       version = "3.1.3";
+       sha256 = "18ciqnj2h77cyr07wypyjdbry5g4m88zmlrxqavhqxz4008biqlx";
        buildDepends = [
          ansi-terminal async base bytestring containers deepseq directory
          filepath mtl optparse-applicative process process-extras stm tagged
-         tasty temporary-rc text
+         tasty temporary text
        ];
        testDepends = [
-         base directory filepath process tasty tasty-hunit temporary-rc
+         base directory filepath process tasty tasty-hunit temporary
          transformers
        ];
        homepage = "https://github.com/phile314/tasty-silver";
@@ -116057,8 +116055,8 @@ self: {
      }:
      mkDerivation {
        pname = "text-and-plots";
-       version = "0.2.0.0";
-       sha256 = "1wmb3myk1002qhnwsybca6mhzc36c7kxk4ykcnfqb9728x4jrcms";
+       version = "0.2.1.0";
+       sha256 = "0fjwjdr6pbqfzlyi75apfclsq07qld4yj4h574pgyc22lnk2z9z8";
        buildDepends = [
          base blaze-html bytestring containers markdown text
          unordered-containers
@@ -116460,14 +116458,13 @@ self: {
      }) {};
 
   "tfp" = callPackage
-    ({ mkDerivation, base }:
+    ({ mkDerivation, base, QuickCheck, utility-ht }:
      mkDerivation {
        pname = "tfp";
-       version = "0.8";
-       sha256 = "0rmq41xfrmnmvgqnp97ccbaik73n7b2h91784xin6fir56bf2ggp";
-       isLibrary = true;
-       isExecutable = true;
-       buildDepends = [ base ];
+       version = "1.0";
+       sha256 = "03jf2dk7sgggnr72wk6chxs3l4aycpmnapdjfm5f9i8wr0spga4l";
+       buildDepends = [ base utility-ht ];
+       testDepends = [ base QuickCheck ];
        homepage = "http://www.haskell.org/haskellwiki/Type_arithmetic";
        description = "Type-level integers, booleans, lists using type families";
        license = stdenv.lib.licenses.bsd3;
@@ -116480,6 +116477,7 @@ self: {
        version = "0.8";
        sha256 = "139dcwvik8yfpl3i71ddjml1xn126qrx1mbxa4mcwfm6q81fvkzm";
        buildDepends = [ base template-haskell tfp ];
+       jailbreak = true;
        homepage = "http://www.haskell.org/haskellwiki/Type_arithmetic";
        description = "Template-Haskell code for tfp";
        license = stdenv.lib.licenses.bsd3;
@@ -122140,12 +122138,12 @@ self: {
      }) {};
 
   "users" = callPackage
-    ({ mkDerivation, aeson, base, path-pieces, text, time }:
+    ({ mkDerivation, aeson, base, bcrypt, path-pieces, text, time }:
      mkDerivation {
        pname = "users";
-       version = "0.1.0.0";
-       sha256 = "1svybj4sdkvcf1d5hm82szrc3s1rql9fcd8xxl1873qrvj4idjqq";
-       buildDepends = [ aeson base path-pieces text time ];
+       version = "0.2.0.1";
+       sha256 = "0h0265yynj22p6m84gb9by4axby90awsf7zr2s2g0sb9j38z2b4p";
+       buildDepends = [ aeson base bcrypt path-pieces text time ];
        homepage = "https://github.com/agrafix/users";
        description = "A library simplifying user management for web applications";
        license = stdenv.lib.licenses.mit;
@@ -122157,8 +122155,8 @@ self: {
      }:
      mkDerivation {
        pname = "users-postgresql-simple";
-       version = "0.1.0.1";
-       sha256 = "1k0dmh3m7998x7rqrxiwfgvsw26cwk3fw923m2dyxrifyaqzc5lk";
+       version = "0.2.0.0";
+       sha256 = "162bk3nswnnzblksx4n8fz2yvxaqry7jknb2gkypv15r6kw1pi43";
        buildDepends = [
          aeson base bytestring mtl postgresql-simple text time users uuid
        ];
@@ -122172,8 +122170,8 @@ self: {
     ({ mkDerivation, aeson, base, hspec, text, users }:
      mkDerivation {
        pname = "users-test";
-       version = "0.1.0.0";
-       sha256 = "0r3k89j5ljdp24286xirkx6arcaagljvfvgi1qzc6r6imcnbgim6";
+       version = "0.2.0.0";
+       sha256 = "1fli5h9i5bjx945pixnlicsy2y2caw1595isq98vwv7rsarkj8dx";
        buildDepends = [ aeson base hspec text users ];
        homepage = "https://github.com/agrafix/users";
        description = "Library to test backends for the users library";
@@ -129667,8 +129665,8 @@ self: {
      }:
      mkDerivation {
        pname = "yesod-mangopay";
-       version = "1.10";
-       sha256 = "18vph90izbf3fyipn0ja2mig8akdic96sjsmvv7d6pqbmz2m5qhh";
+       version = "1.11";
+       sha256 = "1j6dibg7l0g3hykwvhxm9n898gg06mrgyg89yjbv31pm4mfvycsn";
        isLibrary = true;
        isExecutable = true;
        buildDepends = [
@@ -129681,7 +129679,6 @@ self: {
          wai-logger warp yaml yesod yesod-auth yesod-core yesod-form
          yesod-persistent yesod-static
        ];
-       jailbreak = true;
        homepage = "https://github.com/prowdsponsor/mangopay";
        description = "Yesod library for MangoPay API access";
        license = stdenv.lib.licenses.bsd3;
@@ -130862,7 +130859,7 @@ self: {
        description = "Bindings to ZeroMQ 2.1.x";
        license = stdenv.lib.licenses.mit;
        hydraPlatforms = stdenv.lib.platforms.none;
-     }) { inherit (pkgs) zeromq;};
+     }) { zeromq = null;};
 
   "zeromq3-conduit" = callPackage
     ({ mkDerivation, base, bytestring, conduit, lifted-base
@@ -130904,7 +130901,7 @@ self: {
        description = "Bindings to ZeroMQ 3.x";
        license = stdenv.lib.licenses.mit;
        hydraPlatforms = stdenv.lib.platforms.none;
-     }) { inherit (pkgs) zeromq;};
+     }) { zeromq = null;};
 
   "zeromq4-haskell" = callPackage
     ({ mkDerivation, async, base, bytestring, containers, exceptions
@@ -130925,7 +130922,7 @@ self: {
        homepage = "http://github.com/twittner/zeromq-haskell/";
        description = "Bindings to ZeroMQ 4.x";
        license = stdenv.lib.licenses.mit;
-     }) { inherit (pkgs) zeromq;};
+     }) { zeromq = null;};
 
   "zeroth" = callPackage
     ({ mkDerivation, base, Cabal, derive, directory, filepath
