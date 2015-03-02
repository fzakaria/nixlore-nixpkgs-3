From: "Peter Simons" <simons@cryp.to>
To: nixpkgs@nixlore.dev
Subject: [PATCH 059/100] haskell-configuration-ghc-7.9.x: improve configuration to fix some builds
Date: Mon, 02 Mar 2015 08:17:52 +0000
Message-ID: <6626.patch.7e43433012a8@nixpkgs.nixlore.dev>
In-Reply-To: <6626@nixpkgs.nixlore.dev>
References: <6626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6626/commits/7e43433012a8132171eb02f97653783d9746c7ce
X-GitHub-Login: falsifian
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 197e7672e647bf5f5492785048d7d8de1b14e227)
---
 .../haskell-modules/configuration-ghc-7.9.x.nix            | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/development/haskell-modules/configuration-ghc-7.9.x.nix b/pkgs/development/haskell-modules/configuration-ghc-7.9.x.nix
index 671bd87ba078..65da7abf05ec 100644
--- a/pkgs/development/haskell-modules/configuration-ghc-7.9.x.nix
+++ b/pkgs/development/haskell-modules/configuration-ghc-7.9.x.nix
@@ -33,6 +33,13 @@ self: super: {
   # haddock: internal error: expectJust getPackageDetails
   mkDerivation = drv: super.mkDerivation (drv // { noHaddock = true; });
 
+  # These used to be a core packages in GHC 7.8.x.
+  old-locale = self.old-locale_1_0_0_7;
+  old-time = self.old-time_1_1_0_3;
+
+  # We have transformers 4.x, so we can use the latest mtl.
+  mtl = self.mtl_2_2_1;
+
   # Setup: At least the following dependencies are missing: base <4.8
   hspec-expectations = overrideCabal super.hspec-expectations (drv: {
     patchPhase = "sed -i -e 's|base < 4.8|base|' hspec-expectations.cabal";
