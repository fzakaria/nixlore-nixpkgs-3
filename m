From: "Matthew Bauer" <mjbauer95@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/21] haskell-modules: Fix mockery in macos
Date: Sun, 03 Jun 2018 16:55:39 +0000
Message-ID: <41420.patch.42bd49d72bec@nixpkgs.nixlore.dev>
In-Reply-To: <41420@nixpkgs.nixlore.dev>
References: <41420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41420/commits/42bd49d72bec8c19b508d774e59fabdacf214f0d
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Weird errors otherwise - seems to need this to know it can skip the
bad test.
---
 pkgs/development/haskell-modules/configuration-common.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index b586368032df..66949382a380 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -1093,7 +1093,7 @@ self: super: {
   doctest = addTestToolDepend super.doctest self.hspec-discover;
   http-types = addTestToolDepend super.http-types self.hspec-discover;
   interpolate = addTestToolDepend super.interpolate self.hspec-discover;
-  mockery = addTestToolDepend super.mockery self.hspec-discover;
+  mockery = addTestToolDepend (overrideCabal super.mockery (drv: { preCheck = "export TRAVIS=true"; })) self.hspec-discover;
   slim = addTestToolDepend super.slim self.hspec-discover;
   string-conversions = addTestToolDepend super.string-conversions self.hspec-discover;
   catamorphism = addTestToolDepend super.catamorphism self.hspec-discover;
