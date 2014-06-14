From: "Aristid Breitkreuz" <aristidb@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] fix idris build
Date: Sat, 14 Jun 2014 23:25:28 +0000
Message-ID: <2941.patch.7db405404720@nixpkgs.nixlore.dev>
In-Reply-To: <2941@nixpkgs.nixlore.dev>
References: <2941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2941/commits/7db4054047209c4380ef1666ab141ea8bc9b08ff
X-GitHub-Login: aristidb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/haskell-packages.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/top-level/haskell-packages.nix b/pkgs/top-level/haskell-packages.nix
index 803dc897eb7f..53b9e50f66f7 100644
--- a/pkgs/top-level/haskell-packages.nix
+++ b/pkgs/top-level/haskell-packages.nix
@@ -2689,6 +2689,8 @@ self : let callPackage = x : y : modifyPrio (newScope self x y); in
   idris_plain = callPackage ../development/compilers/idris {
     llvmGeneral = self.llvmGeneral_3_3_8_2;
     llvmGeneralPure = self.llvmGeneralPure_3_3_8_2;
+    parsers = self.parsers_0_10_3;
+    trifecta = self.trifecta.override { parsers = self.parsers_0_10_3; };
   };
 
   idris = callPackage ../development/compilers/idris/wrapper.nix {};
