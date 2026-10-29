From: "rntpts" <git@rntpts.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] lightning-terminal: enable structuredAttrs
Date: Thu, 29 Oct 2026 11:37:07 +0000
Message-ID: <580477.patch.97b9e8746814@nixpkgs.nixlore.dev>
In-Reply-To: <580477@nixpkgs.nixlore.dev>
References: <580477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580477/commits/97b9e8746814b5322adda4f88b09c789c0cdc468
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
