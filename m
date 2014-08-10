From: "Mateusz Kowalczyk" <fuuzetsu@fuuzetsu.co.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 28/51] haskell-cabal-bounds: update to 0.8
Date: Sun, 10 Aug 2014 01:43:43 +0000
Message-ID: <3511.patch.e7832f4b80a8@nixpkgs.nixlore.dev>
In-Reply-To: <3511@nixpkgs.nixlore.dev>
References: <3511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3511/commits/e7832f4b80a8ab6603993023348f18a44d7ad13c
X-GitHub-Login: meisternu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

doCheck = false; remains due to
https://github.com/dan-t/cabal-bounds/issues/3
---
 pkgs/development/tools/haskell/cabal-bounds/default.nix | 5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/tools/haskell/cabal-bounds/default.nix b/pkgs/development/tools/haskell/cabal-bounds/default.nix
index 44d4bcd8340a..c8dc299e7d90 100644
--- a/pkgs/development/tools/haskell/cabal-bounds/default.nix
+++ b/pkgs/development/tools/haskell/cabal-bounds/default.nix
@@ -6,8 +6,8 @@
 
 cabal.mkDerivation (self: {
   pname = "cabal-bounds";
-  version = "0.7";
-  sha256 = "1dz3bi33s2s0glsw248dxh76yj6qqlq2v2z7rys5js1mi6dicwa3";
+  version = "0.8";
+  sha256 = "0db5vy4qfjc2d27d4vk37gz9sdjgjlargndligmljf52s2g568r0";
   isLibrary = true;
   isExecutable = true;
   buildDepends = [
@@ -15,7 +15,6 @@ cabal.mkDerivation (self: {
     unorderedContainers
   ];
   testDepends = [ filepath tasty tastyGolden ];
-  jailbreak = true;
   doCheck = false;
   meta = {
     description = "A command line program for managing the bounds/versions of the dependencies in a cabal file";
