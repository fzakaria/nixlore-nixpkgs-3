From: "Matthew Bauer" <mjbauer95@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/21] haskell-modules: Add many more overrides for hspec-discover
Date: Sun, 03 Jun 2018 16:55:40 +0000
Message-ID: <41420.patch.10f10638d88c@nixpkgs.nixlore.dev>
In-Reply-To: <41420@nixpkgs.nixlore.dev>
References: <41420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41420/commits/10f10638d88c3704b67c6597a6e59eb27b2dd097
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is needed for picking up hspec-discover in strictDeps generic-builder.nix.
---
 .../haskell-modules/configuration-common.nix  | 22 +++++++++++++++++++
 1 file changed, 22 insertions(+)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index 66949382a380..5cde3565f929 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -1081,6 +1081,7 @@ self: super: {
   hspec-smallcheck = addTestToolDepend super.hspec-smallcheck self.hspec-meta;
   hspec-attoparsec = addTestToolDepend super.hspec-attoparsec self.hspec-meta;
   hspec-contrib = addTestToolDepend super.hspec-contrib self.hspec-meta;
+  hspec-wai = addTestToolDepend super.hspec-wai self.hspec-meta;
 
   # The build-tool-depends this hacks around has been added on master.
   base-compat = addTestToolDepend super.base-compat self.hspec-discover;
@@ -1144,6 +1145,27 @@ self: super: {
   wild-bind = addTestToolDepend super.wild-bind self.hspec-discover;
   test-fixture = addTestToolDepend super.test-fixture self.hspec-discover;
   streaming-binary = addTestToolDepend super.streaming-binary self.hspec-discover;
+  yesod-persistent = addTestToolDepend super.yesod-persistent self.hspec-discover;
+  wss-client = addTestToolDepend super.wss-client self.hspec-discover;
+  word-trie = addTestToolDepend super.word-trie self.hspec-discover;
+  woot = addTestToolDepend super.woot self.hspec-discover;
+  wikicfp-scraper = addTestToolDepend super.wikicfp-scraper self.hspec-discover;
+  hopfli = addTestToolDepend super.hopfli self.hspec-discover;
+  webex-teams-api = addTestToolDepend super.webex-teams-api self.hspec-discover;
+  wave = addTestToolDepend super.wave self.hspec-discover;
+  clay = addTestToolDepend super.clay self.hspec-discover;
+  typenums = addTestToolDepend super.typenums self.hspec-discover;
+  type-assertions = addTestToolDepend super.type-assertions self.hspec-discover;
+  tsne = addTestToolDepend super.tsne self.hspec-discover;
+  tiphys = addTestToolDepend super.tipys self.hspec-discover;
+  ticker = addTestToolDepend super.ticker self.hspec-discover;
+  thread-hierarchy = addTestToolDepend super.thread-hierarchy self.hspec-discover;
+  th-to-exp = addTestToolDepend super.th-to-exp self.hspec-discover;
+  th-nowq = addTestToolDepend super.th-to-exp self.markdown-unlit;
+  text-regex-replace = addTestToolDepend super.text-regex-replace self.hspec-discover;
+  system-extra = addTestToolDepend super.system-extra self.hspec-discover;
+  t3-game = addTestToolDepend super.t3-game self.hspec-discover;
+
 }
 
 //
