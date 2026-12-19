From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] haskell.packages.{ghc96,ghc98}.haskell-language-server: fix build with strictDeps
Date: Sat, 19 Dec 2026 21:16:53 +0000
Message-ID: <604803.patch.d54db6e636b2@nixpkgs.nixlore.dev>
In-Reply-To: <604803@nixpkgs.nixlore.dev>
References: <604803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604803/commits/d54db6e636b2927bbe48a7348976f8c50475177e
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

markdown-unlit is a build tool *as well as* a dependency.
---
 .../haskell-modules/configuration-ghc-9.6.x.nix | 17 ++++++++++-------
 .../haskell-modules/configuration-ghc-9.8.x.nix | 17 ++++++++++-------
 2 files changed, 20 insertions(+), 14 deletions(-)

diff --git a/pkgs/development/haskell-modules/configuration-ghc-9.6.x.nix b/pkgs/development/haskell-modules/configuration-ghc-9.6.x.nix
index 65787f089468..ad91ccb65537 100644
--- a/pkgs/development/haskell-modules/configuration-ghc-9.6.x.nix
+++ b/pkgs/development/haskell-modules/configuration-ghc-9.6.x.nix
@@ -226,13 +226,16 @@ in
         floskell = doJailbreak super.floskell;
         fourmolu = dontCheck (doJailbreak self.fourmolu_0_15_0_0);
         ghcide = super.ghcide;
-        haskell-language-server = addBuildDepends [
-          self.retrie
-          self.floskell
-          self.markdown-unlit
-          self.stan
-          self.trial
-        ] super.haskell-language-server;
+        haskell-language-server = lib.pipe super.haskell-language-server [
+          (addBuildDepends [
+            self.retrie
+            self.floskell
+            self.markdown-unlit
+            self.stan
+            self.trial
+          ])
+          (addBuildTool self.buildHaskellPackages.markdown-unlit)
+        ];
         hls-plugin-api = super.hls-plugin-api;
         hlint = self.hlint_3_8;
         lsp-types = super.lsp-types;
diff --git a/pkgs/development/haskell-modules/configuration-ghc-9.8.x.nix b/pkgs/development/haskell-modules/configuration-ghc-9.8.x.nix
index 1bb216ec79d1..c1ad0a3b020c 100644
--- a/pkgs/development/haskell-modules/configuration-ghc-9.8.x.nix
+++ b/pkgs/development/haskell-modules/configuration-ghc-9.8.x.nix
@@ -130,13 +130,16 @@ in
         floskell = doJailbreak super.floskell;
         fourmolu = dontCheck (doJailbreak self.fourmolu_0_15_0_0);
         ghcide = super.ghcide;
-        haskell-language-server = addBuildDepends [
-          self.retrie
-          self.floskell
-          self.markdown-unlit
-          self.stan
-          self.trial
-        ] super.haskell-language-server;
+        haskell-language-server = lib.pipe super.haskell-language-server [
+          (addBuildDepends [
+            self.retrie
+            self.floskell
+            self.markdown-unlit
+            self.stan
+            self.trial
+          ])
+          (addBuildTool self.buildHaskellPackages.markdown-unlit)
+        ];
         hls-plugin-api = super.hls-plugin-api;
         hlint = self.hlint_3_8;
         lsp-types = super.lsp-types;
