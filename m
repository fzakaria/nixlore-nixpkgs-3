From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] haskell.compiler.ghc948: bootstrap from ghc902Bootstrap where available
Date: Mon, 21 Dec 2026 10:59:58 +0000
Message-ID: <605438.patch.c5f35b364bb6@nixpkgs.nixlore.dev>
In-Reply-To: <605438@nixpkgs.nixlore.dev>
References: <605438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605438/commits/c5f35b364bb6fcd14333d4a5e523bcaff0d590f4
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: T3 Code (Claude Opus 5.5)
---
 pkgs/top-level/haskell-packages.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/top-level/haskell-packages.nix b/pkgs/top-level/haskell-packages.nix
index 4350fb8d3598..1d36e474cc13 100644
--- a/pkgs/top-level/haskell-packages.nix
+++ b/pkgs/top-level/haskell-packages.nix
@@ -117,7 +117,11 @@ in
         bootPkgs =
           # Building with 9.2 is broken due to
           # https://gitlab.haskell.org/ghc/ghc/-/issues/21914 krank:ignore-line
-          bb.packages.ghc902Binary;
+          if pkgs.lib.meta.availableOn stdenv.buildPlatform bb.compiler.ghc902Bootstrap then
+            # Built from source, without a binary GHC
+            bb.packages.ghc902Bootstrap
+          else
+            bb.packages.ghc902Binary;
         inherit (buildPackages.python3Packages) sphinx;
         inherit (buildPackages.darwin) xattr autoSignDarwinBinariesHook;
         inherit buildTargetLlvmPackages llvmPackages;
