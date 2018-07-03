From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] pkgs.haskell.lib.packagesFromDirectory: forward compatibility
Date: Tue, 03 Jul 2018 16:35:41 +0000
Message-ID: <42923.patch.637fcd4c5b28@nixpkgs.nixlore.dev>
In-Reply-To: <42923@nixpkgs.nixlore.dev>
References: <42923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42923/commits/637fcd4c5b28e2c3459e20398ed9310c9ff3fbc0
X-GitHub-Login: Gabriella439
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add `...` for less painful downgrades in the future
---
 pkgs/development/haskell-modules/lib.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/haskell-modules/lib.nix b/pkgs/development/haskell-modules/lib.nix
index 289fa4b77363..b730ef9b2ed7 100644
--- a/pkgs/development/haskell-modules/lib.nix
+++ b/pkgs/development/haskell-modules/lib.nix
@@ -387,7 +387,7 @@ rec {
   #
   # packagesFromDirectory : Directory -> HaskellPackageOverrideSet
   packagesFromDirectory =
-    { directory }:
+    { directory, ... }:
 
     self: super:
       let
