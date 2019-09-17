From: "Justin Humm" <justin.humm@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/10] haskell-hakyll: add two missing files
Date: Tue, 17 Sep 2019 22:55:54 +0000
Message-ID: <68990.patch.e7334491b6b0@nixpkgs.nixlore.dev>
In-Reply-To: <68990@nixpkgs.nixlore.dev>
References: <68990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68990/commits/e7334491b6b054378bf03dd33e2c90e654669869
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can be reverted, when https://github.com/jaspervdj/hakyll/pull/732 makes
in into a release.
---
 .../haskell-modules/configuration-common.nix  | 21 ++++++++++++++++++-
 .../configuration-hackage2nix.yaml            |  1 -
 2 files changed, 20 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index c315a3ea271e..cd73870470d8 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -150,7 +150,26 @@ self: super: {
     then dontCheck (overrideCabal super.hakyll (drv: {
       testToolDepends = [];
     }))
-    else super.hakyll;
+    else (overrideCabal super.hakyll (_: {
+      # This postPatch adds two missing files, that are present in the official
+      # sources but got not included in the hackage tarball.  It can be
+      # removed, when https://github.com/jaspervdj/hakyll/pull/732
+      # makes it into a release.
+      postPatch = let
+        embed = pkgs.fetchurl {
+          url = "https://github.com/jaspervdj/hakyll/raw/4819618ef24c44748bbeecb4a92fa4e2369f04f9/tests/data/embed.html";
+          sha256 = "14gj42za0caxfa8ncw6zvglqdwvf33551493c8hpj0ha11s2c1yb";
+        };
+        tomorrow = pkgs.fetchurl {
+          url = "https://github.com/jaspervdj/hakyll/raw/4819618ef24c44748bbeecb4a92fa4e2369f04f9/tests/data/posts/2019/05/10/tomorrow.md";
+          sha256 = "1zbx5qk8hbya9alcswkr67wyf73drls1qs3mqsnafcmihc99ppxw";
+        };
+      in ''
+        ln -s ${embed} tests/data/embed.html
+        mkdir -p tests/data/posts/2019/05/10
+        ln -s ${tomorrow} tests/data/posts/2019/05/10/tomorrow.md
+      '';
+    }));
 
   double-conversion = if !pkgs.stdenv.isDarwin
     then super.double-conversion
diff --git a/pkgs/development/haskell-modules/configuration-hackage2nix.yaml b/pkgs/development/haskell-modules/configuration-hackage2nix.yaml
index 9a37d623933f..7b0045c5b6b2 100644
--- a/pkgs/development/haskell-modules/configuration-hackage2nix.yaml
+++ b/pkgs/development/haskell-modules/configuration-hackage2nix.yaml
@@ -5373,7 +5373,6 @@ broken-packages:
   - hakismet
   - hakka
   - hako
-  - hakyll
   - hakyll-agda
   - hakyll-blaze-templates
   - hakyll-contrib
