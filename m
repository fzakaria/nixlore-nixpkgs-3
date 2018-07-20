From: "Bas van Dijk" <v.dijk.bas@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] haskellPackages.multi-ghc-travis: removed in favour of haskell-ci
Date: Fri, 20 Jul 2018 22:24:08 +0000
Message-ID: <43865.patch.b64193f69bb1@nixpkgs.nixlore.dev>
In-Reply-To: <43865@nixpkgs.nixlore.dev>
References: <43865@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43865/commits/b64193f69bb1dbadb9ff44cefb990d48d2a5d198
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

multi-ghc-travis has been renamed to haskell-ci which is now also on Hackage.
---
 pkgs/development/haskell-modules/non-hackage-packages.nix | 4 +++-
 pkgs/top-level/all-packages.nix                           | 2 +-
 2 files changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/haskell-modules/non-hackage-packages.nix b/pkgs/development/haskell-modules/non-hackage-packages.nix
index 642c6bff6b53..6b8477b524bf 100644
--- a/pkgs/development/haskell-modules/non-hackage-packages.nix
+++ b/pkgs/development/haskell-modules/non-hackage-packages.nix
@@ -6,7 +6,9 @@
 # configuration-common.nix or to one of the compiler specific configuration
 # files.
 self: super: {
-  multi-ghc-travis = self.callPackage ../tools/haskell/multi-ghc-travis { };
+
+  multi-ghc-travis = throw ("haskellPackages.multi-ghc-travis has been renamed"
+    + "to haskell-ci, which is now on hackage");
 
   vaultenv = self.callPackage ../tools/haskell/vaultenv { };
 
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index eb6e1505db9c..88fe95c4196e 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -8602,7 +8602,7 @@ with pkgs;
 
   msitools = callPackage ../development/tools/misc/msitools { };
 
-  multi-ghc-travis = haskell.lib.justStaticExecutables haskellPackages.multi-ghc-travis;
+  haskell-ci = haskell.lib.justStaticExecutables haskellPackages.haskell-ci;
 
   neoload = callPackage ../development/tools/neoload {
     licenseAccepted = (config.neoload.accept_license or false);
