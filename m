From: "Ryan Trinkle" <ryan.trinkle@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 19/68] Ensure regex-posix is available to build ghcjs even if tests are disabled.
Date: Thu, 25 Dec 2014 03:05:47 +0000
Message-ID: <5463.patch.81a5395c230d@nixpkgs.nixlore.dev>
In-Reply-To: <5463@nixpkgs.nixlore.dev>
References: <5463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5463/commits/81a5395c230d95f6ad07a6a100fffbb9d5b4e4d5
X-GitHub-Login: cstrahan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/haskell/ghcjs/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/tools/haskell/ghcjs/default.nix b/pkgs/development/tools/haskell/ghcjs/default.nix
index 4feffcd7f4c4..e3f5f29f6f94 100644
--- a/pkgs/development/tools/haskell/ghcjs/default.nix
+++ b/pkgs/development/tools/haskell/ghcjs/default.nix
@@ -64,11 +64,11 @@ cabal.mkDerivation (self: rec {
     alex happy git gnumake gcc autoconf automake libtool patch gmp
     base16Bytestring cryptohash executablePath haddockInternal
     transformersCompat QuickCheck haddock hspec xhtml
-    ghcjsPrim
+    ghcjsPrim regexPosix
   ];
   buildTools = [ nodejs git ];
   testDepends = [
-    HUnit regexPosix testFramework testFrameworkHunit
+    HUnit testFramework testFrameworkHunit
   ];
   postConfigure = ''
     echo Patching ghcjs with absolute paths to the Nix store
