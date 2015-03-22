From: "William Roe" <git@wjlr.org.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Haskell llvm-general 3.4.4.0 requires LLVM==3.4.*
Date: Sun, 22 Mar 2015 01:19:23 +0000
Message-ID: <6926.patch.f0a6d09bf069@nixpkgs.nixlore.dev>
In-Reply-To: <6926@nixpkgs.nixlore.dev>
References: <6926@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6926/commits/f0a6d09bf06948a5dc703584e4591a339c1eaada
X-GitHub-Login: wjlroe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/haskell-packages.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/top-level/haskell-packages.nix b/pkgs/top-level/haskell-packages.nix
index cc936d77608b..e6c49c1aad87 100644
--- a/pkgs/top-level/haskell-packages.nix
+++ b/pkgs/top-level/haskell-packages.nix
@@ -1638,7 +1638,7 @@ self : let callPackage = x : y : modifyPrio (newScope self x y); in
 
   ListZipper = callPackage ../development/libraries/haskell/ListZipper {};
 
-  llvmGeneral = callPackage ../development/libraries/haskell/llvm-general { llvmConfig = pkgs.llvm; };
+  llvmGeneral = callPackage ../development/libraries/haskell/llvm-general { llvmConfig = pkgs.llvmPackages_34.llvm; };
 
   llvmGeneralPure = callPackage ../development/libraries/haskell/llvm-general-pure {};
 
