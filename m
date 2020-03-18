From: "Jared Tobin" <jared@jtobin.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/14] haskoin-core: remove from broken packages list
Date: Wed, 18 Mar 2020 12:43:50 +0000
Message-ID: <82849.patch.6d071e74596a@nixpkgs.nixlore.dev>
In-Reply-To: <82849@nixpkgs.nixlore.dev>
References: <82849@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82849/commits/6d071e74596af84e4fba29c83650a34bae467b44
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

e1408eb661 unbreaks secp256k1-haskell, which was the cause of this
package's failure to build.
---
 pkgs/development/haskell-modules/configuration-hackage2nix.yaml | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/development/haskell-modules/configuration-hackage2nix.yaml b/pkgs/development/haskell-modules/configuration-hackage2nix.yaml
index e0350c7a2e40..d03c6ae19f9c 100644
--- a/pkgs/development/haskell-modules/configuration-hackage2nix.yaml
+++ b/pkgs/development/haskell-modules/configuration-hackage2nix.yaml
@@ -5602,7 +5602,6 @@ broken-packages:
   - haskmon
   - haskoin
   - haskoin-bitcoind
-  - haskoin-core
   - haskoin-crypto
   - haskoin-node
   - haskoin-protocol
