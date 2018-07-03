From: "Gabriel Gonzalez" <gabriel@awakenetworks.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] Change `readDirectory` to accept an attribute set
Date: Tue, 03 Jul 2018 16:35:39 +0000
Message-ID: <42923.patch.8dae83157b42@nixpkgs.nixlore.dev>
In-Reply-To: <42923@nixpkgs.nixlore.dev>
References: <42923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42923/commits/8dae83157b42e79aac8f45cfbf0c27c4f67b5ec9
X-GitHub-Login: Gabriella439
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

... as suggested by @roberth
---
 pkgs/development/haskell-modules/lib.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/haskell-modules/lib.nix b/pkgs/development/haskell-modules/lib.nix
index 8a5ed7d4e948..f5713b6cd202 100644
--- a/pkgs/development/haskell-modules/lib.nix
+++ b/pkgs/development/haskell-modules/lib.nix
@@ -387,7 +387,7 @@ rec {
   #
   # readDirectory : Directory -> HaskellPackageOverrideSet
   readDirectory =
-    directory:
+    { directory }:
 
     self: super:
       let
