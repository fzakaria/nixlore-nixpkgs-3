From: "Pierre Radermecker" <pierrer@pi3r.be>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Update language-puppet to 1.1.1 from hackage
Date: Mon, 20 Apr 2015 19:29:46 +0000
Message-ID: <7490.patch.ca3f07f5a91f@nixpkgs.nixlore.dev>
In-Reply-To: <7490@nixpkgs.nixlore.dev>
References: <7490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7490/commits/ca3f07f5a91f041eed416a6611b29ae2afa1827c
X-GitHub-Login: PierreR
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../haskell-modules/hackage-packages.nix      | 30 +++++++++----------
 1 file changed, 14 insertions(+), 16 deletions(-)

diff --git a/pkgs/development/haskell-modules/hackage-packages.nix b/pkgs/development/haskell-modules/hackage-packages.nix
index 7ff4cbefc8be..c0e7ebc5a94a 100644
--- a/pkgs/development/haskell-modules/hackage-packages.nix
+++ b/pkgs/development/haskell-modules/hackage-packages.nix
@@ -78089,38 +78089,36 @@ self: {
   "language-puppet" = callPackage
     ({ mkDerivation, aeson, ansi-wl-pprint, attoparsec, base
      , base16-bytestring, bytestring, case-insensitive, containers
-     , cryptohash, Diff, directory, filecache, Glob, hashable, hruby
-     , hslogger, hslua, hspec, http-conduit, http-types, HUnit, iconv
-     , lens, lens-aeson, luautils, mtl, operational
-     , optparse-applicative, parallel-io, parsec, parsers, pcre-utils
-     , process, regex-pcre-builtin, scientific, split, stm
-     , strict-base-types, temporary, text, time, transformers-compat
-     , unix, unordered-containers, vector, yaml
+     , cryptohash, Diff, directory, either, exceptions, filecache, Glob
+     , hashable, hruby, hslogger, hslua, hspec, HUnit, lens, lens-aeson
+     , luautils, mtl, operational, optparse-applicative, parallel-io
+     , parsec, parsers, pcre-utils, process, regex-pcre-builtin
+     , scientific, servant, servant-client, split, stdenv, stm
+     , strict-base-types, temporary, text, time, transformers, unix
+     , unordered-containers, vector, yaml
      }:
      mkDerivation {
        pname = "language-puppet";
-       version = "1.1.0";
-       sha256 = "1mda3ip071qx7xfhv3d4q1pdivhycsdk9fxykm7hcs9a7a4c5jls";
+       version = "1.1.1";
+       sha256 = "14bfzzf4lspkb1haf0bdq75zii50hzwzcl4q5rxysmxfhvmgldh4";
        isLibrary = true;
        isExecutable = true;
        buildDepends = [
          aeson ansi-wl-pprint attoparsec base base16-bytestring bytestring
-         case-insensitive containers cryptohash Diff directory filecache
-         Glob hashable hruby hslogger hslua hspec http-conduit http-types
-         iconv lens lens-aeson luautils mtl operational optparse-applicative
+         case-insensitive containers cryptohash Diff directory either
+         exceptions filecache Glob hashable hruby hslogger hslua hspec lens
+         lens-aeson luautils mtl operational optparse-applicative
          parallel-io parsec parsers pcre-utils process regex-pcre-builtin
-         scientific split stm strict-base-types text time
-         transformers-compat unix unordered-containers vector yaml
+         scientific servant servant-client split stm strict-base-types text
+         time transformers unix unordered-containers vector yaml
        ];
        testDepends = [
          ansi-wl-pprint base Glob hspec HUnit lens parsec parsers
          strict-base-types temporary text unix unordered-containers vector
        ];
-       jailbreak = true;
        homepage = "http://lpuppet.banquise.net/";
        description = "Tools to parse and evaluate the Puppet DSL";
        license = stdenv.lib.licenses.bsd3;
-       hydraPlatforms = stdenv.lib.platforms.none;
      }) {};
 
   "language-python" = callPackage
