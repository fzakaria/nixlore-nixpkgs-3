From: "Profpatsch" <mail@profpatsch.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Revert "dhall: add a static top-level executable for dhall"
Date: Tue, 05 Sep 2017 00:18:58 +0000
Message-ID: <29004.patch.c78cfb07881a@nixpkgs.nixlore.dev>
In-Reply-To: <29004@nixpkgs.nixlore.dev>
References: <29004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29004/commits/c78cfb07881a2ca66ea616f088ee789558b056dc
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit 11cd027b306057f75806b4f9a108fcf8a856601f.

There is a more extensive PR.
---
 pkgs/top-level/all-packages.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 9a05d224a811..75554d82d95b 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -93,8 +93,6 @@ with pkgs;
 
   cmark = callPackage ../development/libraries/cmark { };
 
-  dhall = haskell.lib.justStaticExecutables haskellPackages.dhall;
-
   dhallToNix = callPackage ../build-support/dhall-to-nix.nix {
     inherit (haskellPackages) dhall-nix;
   };
