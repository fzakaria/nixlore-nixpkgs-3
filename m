From: "Aristid Breitkreuz" <aristidb@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] haskell: export callPackage to be able to create packages outside haskell-packages.nix
Date: Fri, 30 Aug 2013 19:47:02 +0000
Message-ID: <888.patch.0c4185d37a62@nixpkgs.nixlore.dev>
In-Reply-To: <888@nixpkgs.nixlore.dev>
References: <888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/888/commits/0c4185d37a6209acfe93b43bb669de1e76e93c34
X-GitHub-Login: aristidb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/haskell-packages.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/top-level/haskell-packages.nix b/pkgs/top-level/haskell-packages.nix
index f9bf4f5b3012..f4f5e1810ca2 100644
--- a/pkgs/top-level/haskell-packages.nix
+++ b/pkgs/top-level/haskell-packages.nix
@@ -74,6 +74,8 @@ let result = let callPackage = x : y : modifyPrio (newScope result.final x y);
 
   final = self;
 
+  callPackage = callPackage;
+
   # GHC and its wrapper
   #
   # We use a wrapped version of GHC for nearly everything. The wrapped version
