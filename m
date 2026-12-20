From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] top-level/release-haskell: add maintained-next jobset
Date: Sun, 20 Dec 2026 13:05:37 +0000
Message-ID: <605061.patch.f34a624cfd09@nixpkgs.nixlore.dev>
In-Reply-To: <605061@nixpkgs.nixlore.dev>
References: <605061@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605061/commits/f34a624cfd09b2473753a78b4ab9d246df9c3fd8
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Similar to mergeable-next, just to get a preview of issues with the next
GHC version.
---
 pkgs/top-level/release-haskell.nix | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/pkgs/top-level/release-haskell.nix b/pkgs/top-level/release-haskell.nix
index 029f44bea1b5..e083e0fd6eb8 100644
--- a/pkgs/top-level/release-haskell.nix
+++ b/pkgs/top-level/release-haskell.nix
@@ -724,6 +724,17 @@ let
         );
       };
 
+      maintained-next = pkgs.releaseTools.aggregate {
+        name = "maintained-haskell-packages-next";
+        meta = {
+          description = "Aggregate jobset of all haskell packages with a maintainer for the next GHC version";
+          teams = [ lib.teams.haskell ];
+        };
+        constituents = accumulateDerivations (
+          map (name: jobs.haskellPackages."${name}") (maintainedPkgNames pkgs.haskell.packages.ghc914)
+        );
+      };
+
       muslGHCs = pkgs.releaseTools.aggregate {
         name = "haskell-pkgsMusl-ghcs";
         meta = {
