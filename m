From: =?utf-8?q?Vladim=C3=ADr_=C4=8Cun=C3=A1t?= <vcunat@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] haskellPackages: use static-enabled gmp by default
Date: Sun, 06 Jul 2014 11:53:12 +0000
Message-ID: <3194.patch.ea54d063ac86@nixpkgs.nixlore.dev>
In-Reply-To: <3194@nixpkgs.nixlore.dev>
References: <3194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3194/commits/ea54d063ac86527c5f38738ec8c3a3eb58e632b4
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix     | 8 +++++++-
 pkgs/top-level/haskell-packages.nix | 6 ------
 2 files changed, 7 insertions(+), 7 deletions(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index fbbfa940abb2..e588898a53c1 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2918,7 +2918,13 @@ let
 
   # Import Haskell infrastructure.
 
-  haskell = callPackage ./haskell-defaults.nix { inherit pkgs; };
+  haskell = callPackage ./haskell-defaults.nix {
+    pkgs = pkgs // {
+      # allow creating static executables by adding -optl-static -optl-pthread
+      # see thread http://permalink.gmane.org/gmane.linux.distributions.nixos/13526
+      gmp = gmp.override { withStatic = true; };
+    };
+  };
 
   # Available GHC versions.
 
diff --git a/pkgs/top-level/haskell-packages.nix b/pkgs/top-level/haskell-packages.nix
index f2d6ed14f116..166e81c46dd9 100644
--- a/pkgs/top-level/haskell-packages.nix
+++ b/pkgs/top-level/haskell-packages.nix
@@ -78,12 +78,6 @@ self : let callPackage = x : y : modifyPrio (newScope self x y); in
     ghc = ghc; # refers to ghcPlain
   };
 
-  # capable of creating static executables by adding -optl-static -optl-pthread
-  # see thread http://permalink.gmane.org/gmane.linux.distributions.nixos/13526
-  ghcForStatic = self.ghc.override {
-    ghc = ghc.override { gmp = pkgs.gmp.override { withStatic = true; }; };
-  };
-
   # An experimental wrapper around ghcPlain that does not automatically
   # pick up packages from the profile, but instead has a fixed set of packages
   # in its global database. The set of packages can be specified as an
