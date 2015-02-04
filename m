From: "Shea Levy" <shea@shealevy.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] Switch default llvm to 3.5
Date: Wed, 04 Feb 2015 01:02:07 +0000
Message-ID: <6133.patch.a1f1d0d44210@nixpkgs.nixlore.dev>
In-Reply-To: <6133@nixpkgs.nixlore.dev>
References: <6133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6133/commits/a1f1d0d442100c2f9199f9a9427fbc34e978cd17
X-GitHub-Login: shlevy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index c6ae8dcb0bb1..e355c21596d3 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -3638,7 +3638,7 @@ let
 
   llvm_v = path: callPackage path { };
 
-  llvmPackages = if stdenv.isDarwin then llvmPackages_35 else llvmPackages_34;
+  llvmPackages = llvmPackages_35;
 
   llvmPackages_34 = recurseIntoAttrs (import ../development/compilers/llvm/3.4 {
     inherit stdenv newScope fetchurl;
