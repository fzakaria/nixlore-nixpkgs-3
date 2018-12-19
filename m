From: "Samuel Dionne-Riel" <samuel@dionne-riel.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] nixos/release-combined: adds aarch64-linux as supported
Date: Wed, 19 Dec 2018 18:35:19 +0000
Message-ID: <52534.patch.36a0c13cf3bf@nixpkgs.nixlore.dev>
In-Reply-To: <52534@nixpkgs.nixlore.dev>
References: <52534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52534/commits/36a0c13cf3bf405533a41c0fe10964e63b1be6e3
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This was previously removed in 74c4e30842657d09ec1cf000af89f95df27c6632.

This will allow hydra to build iso and sd images for aarch64-linux, and
share a common channel with the x86-based platforms.
---
 nixos/release-combined.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/release-combined.nix b/nixos/release-combined.nix
index 66b253c230f1..73f785173c28 100644
--- a/nixos/release-combined.nix
+++ b/nixos/release-combined.nix
@@ -4,7 +4,7 @@
 
 { nixpkgs ? { outPath = (import ../lib).cleanSource ./..; revCount = 56789; shortRev = "gfedcba"; }
 , stableBranch ? false
-, supportedSystems ? [ "x86_64-linux" ]
+, supportedSystems ? [ "x86_64-linux" "aarch64-linux" ]
 , limitedSupportedSystems ? [ "i686-linux" ]
 }:
 
