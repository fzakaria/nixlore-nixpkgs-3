From: "John Wiegley" <johnw@newartisans.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Create the haskellPackages_782 namespace
Date: Tue, 22 Apr 2014 19:04:55 +0000
Message-ID: <2352.patch.2bf5e97e4a74@nixpkgs.nixlore.dev>
In-Reply-To: <2352@nixpkgs.nixlore.dev>
References: <2352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2352/commits/2bf5e97e4a74ffb83021e2df4ebd1fadd56b55f3
X-GitHub-Login: jwiegley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 2 ++
 pkgs/top-level/release.nix      | 4 ++++
 2 files changed, 6 insertions(+)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 579e8d741d9f..120edf68d9c6 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2819,6 +2819,8 @@ let
   haskellPackages_ghc763              = recurseIntoAttrs (haskell.packages_ghc763.highPrio);
   # Reasonably current HEAD snapshot.
   haskellPackages_ghc782 = haskell.packages_ghc782;
+  haskellPackages_ghc782_no_profiling = recurseIntoAttrs (haskell.packages_ghc782.noProfiling);
+  haskellPackages_ghc782_profiling    = recurseIntoAttrs (haskell.packages_ghc782.profiling);
   haskellPackages_ghcHEAD = haskell.packages_ghcHEAD;
 
   haxe = callPackage ../development/compilers/haxe { };
diff --git a/pkgs/top-level/release.nix b/pkgs/top-level/release.nix
index cb22983e6c37..02e61fefd351 100644
--- a/pkgs/top-level/release.nix
+++ b/pkgs/top-level/release.nix
@@ -386,6 +386,10 @@ let
         ghc = ghcSupported;
       };
 
+      haskellPackages_ghc782 = {
+        ghc = ghcSupported;
+      };
+
       strategoPackages = {
         sdf = linux;
         strategoxt = linux;
