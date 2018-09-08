From: "Jan Malakhovski" <oxij@oxij.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] nixos/release.nix: import lib once
Date: Sat, 08 Sep 2018 21:53:01 +0000
Message-ID: <46400.patch.c3593f359950@nixpkgs.nixlore.dev>
In-Reply-To: <46400@nixpkgs.nixlore.dev>
References: <46400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46400/commits/c3593f359950f7013b163ed9d41e75fc79d39c3a
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/release.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/nixos/release.nix b/nixos/release.nix
index 167f2bca6b5a..890ef73bb2c4 100644
--- a/nixos/release.nix
+++ b/nixos/release.nix
@@ -1,10 +1,11 @@
-{ nixpkgs ? { outPath = (import ../lib).cleanSource ./..; revCount = 130979; shortRev = "gfedcba"; }
+with import ../lib;
+
+{ nixpkgs ? { outPath = cleanSource ./..; revCount = 130979; shortRev = "gfedcba"; }
 , stableBranch ? false
 , supportedSystems ? [ "x86_64-linux" "aarch64-linux" ]
 }:
 
 with import ../pkgs/top-level/release-lib.nix { inherit supportedSystems; };
-with import ../lib;
 
 let
 
