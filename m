From: "John Wiegley" <johnw@newartisans.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] shake: fix binary dependency at binary_0_7_2_1
Date: Wed, 04 Jun 2014 19:55:34 +0000
Message-ID: <2828.patch.7db9166f20a6@nixpkgs.nixlore.dev>
In-Reply-To: <2828@nixpkgs.nixlore.dev>
References: <2828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2828/commits/7db9166f20a63e705a590fe40d7557032f7191b4
X-GitHub-Login: jwiegley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/haskell-packages.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/top-level/haskell-packages.nix b/pkgs/top-level/haskell-packages.nix
index be1571bc9023..f1dccb7929d2 100644
--- a/pkgs/top-level/haskell-packages.nix
+++ b/pkgs/top-level/haskell-packages.nix
@@ -2037,7 +2037,9 @@ self : let callPackage = x : y : modifyPrio (newScope self x y); in
 
   SHA = callPackage ../development/libraries/haskell/SHA {};
 
-  shake = callPackage ../development/libraries/haskell/shake {};
+  shake = callPackage ../development/libraries/haskell/shake {
+    binary = self.binary_0_7_2_1;
+  };
 
   shakespeare = callPackage ../development/libraries/haskell/shakespeare {};
 
