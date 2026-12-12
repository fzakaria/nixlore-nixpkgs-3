From: "Weijia Wang" <9713184+wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 031/100] haskell.compiler.ghc966DebianBinary: pin llvm
Date: Sat, 12 Dec 2026 15:19:43 +0000
Message-ID: <601400.patch.9b03bde074e2@nixpkgs.nixlore.dev>
In-Reply-To: <601400@nixpkgs.nixlore.dev>
References: <601400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601400/commits/9b03bde074e2def4ffaf32115f9e209d26ee5702
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261212151943._kmBwnijzKNTRIsNLhHjfSbeMJVhoA51MvsVSHXcHtQ@z>

---
 pkgs/top-level/haskell-packages.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/top-level/haskell-packages.nix b/pkgs/top-level/haskell-packages.nix
index 984f88c5df2e..3cb08c8a69b7 100644
--- a/pkgs/top-level/haskell-packages.nix
+++ b/pkgs/top-level/haskell-packages.nix
@@ -99,7 +99,9 @@ in
         inherit llvmPackages;
       };
 
-      ghc966DebianBinary = callPackage ../development/compilers/ghc/9.6.6-debian-binary.nix { };
+      ghc966DebianBinary = callPackage ../development/compilers/ghc/9.6.6-debian-binary.nix {
+        inherit llvmPackages;
+      };
 
       ghc984Binary = callPackage ../development/compilers/ghc/9.8.4-binary.nix { };
 
