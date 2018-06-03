From: "Matthew Bauer" <mjbauer95@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 18/21] haskell-modules: Add more overrides
Date: Sun, 03 Jun 2018 16:55:44 +0000
Message-ID: <41420.patch.4590a3702aee@nixpkgs.nixlore.dev>
In-Reply-To: <41420@nixpkgs.nixlore.dev>
References: <41420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41420/commits/4590a3702aeea05f70241dc45b084a049ed7e3a1
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/haskell-modules/configuration-common.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index 7a3838132621..377adae1b31e 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -1139,6 +1139,9 @@ self: super: {
   bitcoin-types = addTestToolDepend super.bitcoin-types self.hspec-discover;
   quickcheck-arbitrary-adt = addTestToolDepend super.quickcheck-arbitrary-adt self.hspec-discover;
   haddock-library = addTestToolDepend super.haddock-library self.hspec-discover;
+  haddock-library_1_2_1 = addTestToolDepend super.haddock-library_1_2_1 self.hspec-discover;
+  haddock-library_1_4_3 = addTestToolDepend super.haddock-library_1_4_3 self.hspec-discover;
+  haddock-api_2_17_4 = addTestToolDepend super.haddock-api_2_17_4 self.hspec-discover;
   sum-type-boilerplate = addTestToolDepend super.sum-type-boilerplate self.hspec-discover;
   eve = addTestToolDepend super.eve self.hspec-discover;
   jvm = addTestToolDepend super.jvm self.hspec-discover;
@@ -1179,6 +1182,12 @@ self: super: {
   ulid = addTestToolDepend super.ulid self.hspec-discover;
   matrix-market-attoparsec = addTestToolDepend super.matrix-market-attoparsec self.hspec-discover;
   paymill = addTestToolDepend super.paymill self.hspec-discover;
+  bitcoin-tx = addTestToolDepend super.bitcoin-tx self.hspec-discover;
+  conduit-extra_1_2_3_2 = addTestToolDepend super.conduit-extra_1_2_3_2 self.hspec-discover;
+  algolia = addTestToolDepend super.algolia self.tasty-discover;
+  clckwrks = addTestToolDepend super.clckwrks self.hsx2hs;
+  HasBigDecimal = addTestToolDepend super.HasBigDecimal self.hspec-discover;
+  classy-prelude-conduit = addTestToolDepend super.classy-prelude-conduit self.hspec-discover;
 
 }
 
