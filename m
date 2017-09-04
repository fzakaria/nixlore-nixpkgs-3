From: "Profpatsch" <mail@profpatsch.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dhall: add a static top-level executable for dhall
Date: Mon, 04 Sep 2017 19:59:54 +0000
Message-ID: <28994.patch.4df9f6de9719@nixpkgs.nixlore.dev>
In-Reply-To: <28994@nixpkgs.nixlore.dev>
References: <28994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28994/commits/4df9f6de9719591c5c7fac1e990050a72265c7d3
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

cc @Gabriel439
---
 pkgs/top-level/all-packages.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 75554d82d95b..9a05d224a811 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -93,6 +93,8 @@ with pkgs;
 
   cmark = callPackage ../development/libraries/cmark { };
 
+  dhall = haskell.lib.justStaticExecutables haskellPackages.dhall;
+
   dhallToNix = callPackage ../build-support/dhall-to-nix.nix {
     inherit (haskellPackages) dhall-nix;
   };
