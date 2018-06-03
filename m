From: "Matthew Bauer" <mjbauer95@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 17/21] haskell-modules: Add more test tool depends
Date: Sun, 03 Jun 2018 16:55:43 +0000
Message-ID: <41420.patch.2cb563374f96@nixpkgs.nixlore.dev>
In-Reply-To: <41420@nixpkgs.nixlore.dev>
References: <41420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41420/commits/2cb563374f9655929ffd59ac5f6cce48330b34fc
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../haskell-modules/configuration-common.nix   | 18 +++++++++++++++---
 1 file changed, 15 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index 3a57209c880c..7a3838132621 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -1082,6 +1082,7 @@ self: super: {
   hspec-attoparsec = addTestToolDepend super.hspec-attoparsec self.hspec-meta;
   hspec-contrib = addTestToolDepend super.hspec-contrib self.hspec-meta;
   hspec-wai = addTestToolDepend super.hspec-wai self.hspec-meta;
+  hspec-checkers = addTestToolDepend super.hspec-checkers self.hspec-meta;
 
   # The build-tool-depends this hacks around has been added on master.
   base-compat = addTestToolDepend super.base-compat self.hspec-discover;
@@ -1157,16 +1158,27 @@ self: super: {
   typenums = addTestToolDepend super.typenums self.hspec-discover;
   type-assertions = addTestToolDepend super.type-assertions self.hspec-discover;
   tsne = addTestToolDepend super.tsne self.hspec-discover;
-  tiphys = addTestToolDepend super.tipys self.hspec-discover;
+  tiphys = addTestToolDepend super.tiphys self.hspec-discover;
   ticker = addTestToolDepend super.ticker self.hspec-discover;
   thread-hierarchy = addTestToolDepend super.thread-hierarchy self.hspec-discover;
   th-to-exp = addTestToolDepend super.th-to-exp self.hspec-discover;
-  th-nowq = addTestToolDepend super.th-to-exp self.markdown-unlit;
+  th-nowq = addTestToolDepend super.th-nowq self.markdown-unlit;
   text-regex-replace = addTestToolDepend super.text-regex-replace self.hspec-discover;
   system-extra = addTestToolDepend super.system-extra self.hspec-discover;
   t3-game = addTestToolDepend super.t3-game self.hspec-discover;
   modern-uri = addTestToolDepend super.modern-uri self.hspec-discover;
-  heist = addTestToolDepend super.heist pkgs.pandoc;
+  dimensional = addTestToolDepend super.dimensional self.hspec-discover;
+  eventful-core = addTestToolDepend super.eventful-core self.hspec-discover;
+  gridbox = addTestToolDepend super.gridbox self.hspec-discover;
+  greskell-core = addTestToolDepend super.greskell-core self.hspec-discover;
+  dns = addTestToolDepend super.dns self.hspec-discover;
+  hapistrano = addTestToolDepend super.hapistrano self.hspec-discover;
+  hw-hspec-hedgehog = addTestToolDepend super.hw-hspec-hedgehog self.hspec-discover;
+  update-repos = addTestToolDepend super.update-repos self.hspec-discover;
+  invariant = addTestToolDepend super.invariant self.hspec-discover;
+  ulid = addTestToolDepend super.ulid self.hspec-discover;
+  matrix-market-attoparsec = addTestToolDepend super.matrix-market-attoparsec self.hspec-discover;
+  paymill = addTestToolDepend super.paymill self.hspec-discover;
 
 }
 
