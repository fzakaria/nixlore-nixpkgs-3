From: "Dmitry Bushev" <bushevdv@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] Make haskell-modules backward compatible
Date: Sat, 03 Feb 2018 13:55:32 +0000
Message-ID: <34557.patch.bbeec79c3c05@nixpkgs.nixlore.dev>
In-Reply-To: <34557@nixpkgs.nixlore.dev>
References: <34557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34557/commits/bbeec79c3c056f20a64b7745cb53c535de6a152d
X-GitHub-Login: 4e6
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/haskell-modules/default.nix          | 1 +
 pkgs/development/haskell-modules/make-package-set.nix | 2 ++
 2 files changed, 3 insertions(+)

diff --git a/pkgs/development/haskell-modules/default.nix b/pkgs/development/haskell-modules/default.nix
index 1658ce793936..c224e3cb8e0c 100644
--- a/pkgs/development/haskell-modules/default.nix
+++ b/pkgs/development/haskell-modules/default.nix
@@ -5,6 +5,7 @@
 , initialPackages ? import ./hackage-packages.nix
 , configurationCommon ? import ./configuration-common.nix
 , configurationNix ? import ./configuration-nix.nix
+, ...
 }:
 
 let
diff --git a/pkgs/development/haskell-modules/make-package-set.nix b/pkgs/development/haskell-modules/make-package-set.nix
index a2814bd34f09..3f7fd535ed0d 100644
--- a/pkgs/development/haskell-modules/make-package-set.nix
+++ b/pkgs/development/haskell-modules/make-package-set.nix
@@ -22,6 +22,8 @@
 , # The final, fully overriden package set usable with the nixpkgs fixpoint
   # overriding functionality
   extensible-self
+
+, ...
 }:
 
 # return value: a function from self to the package set
