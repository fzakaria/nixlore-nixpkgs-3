From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ccusage: 20.0.48 -> 20.1.4
Date: Fri, 13 Nov 2026 09:25:47 +0000
Message-ID: <587574.patch.87abd3b5f95c@nixpkgs.nixlore.dev>
In-Reply-To: <587574@nixpkgs.nixlore.dev>
References: <587574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587574/commits/87abd3b5f95c8d7fcad4674e8831637da285f761
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cc/ccusage/package.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/cc/ccusage/package.nix b/pkgs/by-name/cc/ccusage/package.nix
index 7c626e0a533e..35866539af43 100644
--- a/pkgs/by-name/cc/ccusage/package.nix
+++ b/pkgs/by-name/cc/ccusage/package.nix
@@ -25,8 +25,8 @@ let
   #
   # Both values below are kept in sync with the package version by
   # passthru.updateScript — do not edit them by hand.
-  litellmPricingUrl = "https://raw.githubusercontent.com/BerriAI/litellm/1046716b6d3d45f30d5efad42becbd440d6187ee/model_prices_and_context_window.json";
-  litellmPricingHash = "sha256-j4Bg2M56QMkbmVx01qJ2V1Q9SePBxTQw2r1VbyRDksY=";
+  litellmPricingUrl = "https://raw.githubusercontent.com/BerriAI/litellm/92e8285a7e92fdfb300419b406d6c397b00ceebd/model_prices_and_context_window.json";
+  litellmPricingHash = "sha256-XFcnS4s4jmxelKIv0bYItSNjxfrr+RWmp8BfCc4FfVY=";
   litellmPricing = fetchurl {
     url = litellmPricingUrl;
     hash = litellmPricingHash;
@@ -34,20 +34,20 @@ let
 in
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "ccusage";
-  version = "20.0.48";
+  version = "20.1.4";
 
   src = fetchFromGitHub {
     owner = "ccusage";
     repo = "ccusage";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-1Y8BoZqMvmBgRVYkT+faOivrSnvgqEu7Bx4KLrxilbY=";
+    hash = "sha256-ym74+S5/H1+yH7422Btoath1QqzKEWrcjgy/k3vb9XE=";
   };
 
   # The Cargo workspace lives in rust/, not at the repo root.
   cargoRoot = "rust";
   buildAndTestSubdir = "rust";
 
-  cargoHash = "sha256-B8dMFKe9lqXAlppHA7RldnzCh8vK/782MBZrLW7PPO4=";
+  cargoHash = "sha256-V+cwAMkh0QBNXI9xMZ8xljW7mpxFdtw6ksEg2Fb7BtY=";
 
   __structuredAttrs = true;
 
