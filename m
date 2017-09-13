From: "Savanni D'Gerinel" <savanni@luminescent-dreams.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] haskellPackages.statgrab: fix #29297 system library dependency failure
Date: Wed, 13 Sep 2017 16:01:27 +0000
Message-ID: <29318.patch.92ebaf5d7c80@nixpkgs.nixlore.dev>
In-Reply-To: <29318@nixpkgs.nixlore.dev>
References: <29318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29318/commits/92ebaf5d7c80481220b85e3bea70d1f55ba6ea2c
X-GitHub-Login: savannidgerinel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

statgrab depends on a system library named statgrab. In the nixpkgs
namespaces, this is actually nixpkgs.libstatgrab. However, that was not
being passed in to the statgrab package. Instead, a `statgrab` parameter
was being passed in and used as the system library dependency, but was
also being nulled out.

I changed the parameter to libstatgrab for clarity and to avoid
collisions with the haskell package, and removed the nulling out of the
statgrab parameter.
---
 pkgs/development/haskell-modules/hackage-packages.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/haskell-modules/hackage-packages.nix b/pkgs/development/haskell-modules/hackage-packages.nix
index d3b406831989..4a227436d086 100644
--- a/pkgs/development/haskell-modules/hackage-packages.nix
+++ b/pkgs/development/haskell-modules/hackage-packages.nix
@@ -178206,7 +178206,7 @@ self: {
      }) {applicative = null;};
 
   "statgrab" = callPackage
-    ({ mkDerivation, async, base, bytestring, statgrab, time
+    ({ mkDerivation, async, base, bytestring, libstatgrab, time
      , transformers
      }:
      mkDerivation {
@@ -178216,12 +178216,12 @@ self: {
        libraryHaskellDepends = [
          async base bytestring time transformers
        ];
-       librarySystemDepends = [ statgrab ];
+       librarySystemDepends = [ libstatgrab ];
        homepage = "http://github.com/brendanhay/statgrab";
        description = "Collect system level metrics and statistics";
        license = "unknown";
        hydraPlatforms = stdenv.lib.platforms.none;
-     }) {statgrab = null;};
+     }) {};
 
   "static-canvas" = callPackage
     ({ mkDerivation, base, double-conversion, free, mtl, text }:
