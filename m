From: "rntpts" <git@rntpts.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 26/47] lightning-terminal: enable structuredAttrs
Date: Wed, 23 Dec 2026 17:30:41 +0000
Message-ID: <606552.patch.7143a1528e65@nixpkgs.nixlore.dev>
In-Reply-To: <606552@nixpkgs.nixlore.dev>
References: <606552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606552/commits/7143a1528e6500712d795584e64aa5babf91750f
X-GitHub-Login: rntpts
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/lightning-terminal/package.nix | 12 +++++++-----
 1 file changed, 7 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/li/lightning-terminal/package.nix b/pkgs/by-name/li/lightning-terminal/package.nix
index d0b311e955f0..6e58f68c6a71 100644
--- a/pkgs/by-name/li/lightning-terminal/package.nix
+++ b/pkgs/by-name/li/lightning-terminal/package.nix
@@ -66,14 +66,14 @@ buildGoModule rec {
 
   # ldflags based on metadata from git and source
   preBuild = ''
-    ldflags+=" -X github.com/lightninglabs/loop.Commit=$(cat LOOP_COMMIT)"
-    ldflags+=" -X github.com/lightninglabs/pool.Commit=$(cat POOL_COMMIT)"
-    ldflags+=" -X github.com/lightninglabs/taproot-assets.Commit=$(cat TAP_COMMIT)"
+    ldflags+=("-X github.com/lightninglabs/loop.Commit=$(cat LOOP_COMMIT)")
+    ldflags+=("-X github.com/lightninglabs/pool.Commit=$(cat POOL_COMMIT)")
+    ldflags+=("-X github.com/lightninglabs/taproot-assets.Commit=$(cat TAP_COMMIT)")
     # Note that this is build.Commit, not Commit,
     # this may be why Makefile uses COMMIT and not LND_COMMIT here,
     # so let's do the same.
-    ldflags+=" -X github.com/lightningnetwork/lnd/build.Commit=${src.tag}"
-    ldflags+=" -X github.com/lightningnetwork/lnd/build.CommitHash=$(cat COMMIT)"
+    ldflags+=("-X github.com/lightningnetwork/lnd/build.Commit=${src.tag}")
+    ldflags+=("-X github.com/lightningnetwork/lnd/build.CommitHash=$(cat COMMIT)")
   '';
 
   subPackages = [
@@ -193,6 +193,8 @@ buildGoModule rec {
     '';
   };
 
+  __structuredAttrs = true;
+
   meta = {
     description = "All-in-one Lightning node management tool that includes LND, Loop, Pool, Faraday, and Tapd";
     homepage = "https://github.com/lightninglabs/lightning-terminal";
