From: "Peter Simons" <simons@cryp.to>
To: nixpkgs@nixlore.dev
Subject: [PATCH 062/100] haskell-snowball: re-generate with cabal2nix
Date: Sun, 02 Mar 2014 12:04:02 +0000
Message-ID: <1866.patch.189fe46ab181@nixpkgs.nixlore.dev>
In-Reply-To: <1866@nixpkgs.nixlore.dev>
References: <1866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1866/commits/189fe46ab181be33ffe8b39bace0f8255b8218e9
X-GitHub-Login: ashalkhakov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/haskell/snowball/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/haskell/snowball/default.nix b/pkgs/development/libraries/haskell/snowball/default.nix
index 2f44e5c606a7..36a4231109df 100644
--- a/pkgs/development/libraries/haskell/snowball/default.nix
+++ b/pkgs/development/libraries/haskell/snowball/default.nix
@@ -5,13 +5,13 @@
 cabal.mkDerivation (self: {
   pname = "snowball";
   version = "1.0.0.1";
-  doCheck = false;
   sha256 = "0fvxzm14ffjqq6n51bi5cmq5yrlggpkbb9rbbw522l6cjgv0apbx";
   buildDepends = [ text textIcu ];
   testDepends = [
     HUnit QuickCheck quickcheckInstances testFrameworkHunit
     testFrameworkQuickcheck2 testFrameworkTh text
   ];
+  doCheck = false;
   meta = {
     homepage = "http://hub.darcs.net/dag/snowball";
     description = "Bindings to the Snowball library";
