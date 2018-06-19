From: "Philip Potter" <philip.g.potter@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dhall-json_1_2_0: fix dependencies
Date: Tue, 19 Jun 2018 19:13:59 +0000
Message-ID: <42265.patch.120e1b7607bd@nixpkgs.nixlore.dev>
In-Reply-To: <42265@nixpkgs.nixlore.dev>
References: <42265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42265/commits/120e1b7607bd3d8a48b33a14ad2f9cc267ac34c3
X-GitHub-Login: philandstuff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

dhall-json 1.2.0 requires dhall's version to be at least 1.14.0 and less
than 1.15.0.  The package wasn't building for me because `dhall` is at
version 1.11.1; pinning to `dhall_1_14_0` fixed it.
---
 pkgs/development/haskell-modules/hackage-packages.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/haskell-modules/hackage-packages.nix b/pkgs/development/haskell-modules/hackage-packages.nix
index 6042f24771f7..f3c8cd665590 100644
--- a/pkgs/development/haskell-modules/hackage-packages.nix
+++ b/pkgs/development/haskell-modules/hackage-packages.nix
@@ -60917,7 +60917,7 @@ self: {
      }) {};
 
   "dhall-json_1_2_0" = callPackage
-    ({ mkDerivation, aeson, aeson-pretty, base, bytestring, dhall
+    ({ mkDerivation, aeson, aeson-pretty, base, bytestring, dhall_1_14_0
      , insert-ordered-containers, optparse-applicative, text
      , unordered-containers, yaml
      }:
@@ -60928,11 +60928,11 @@ self: {
        isLibrary = true;
        isExecutable = true;
        libraryHaskellDepends = [
-         aeson base dhall insert-ordered-containers optparse-applicative
+         aeson base dhall_1_14_0 insert-ordered-containers optparse-applicative
          text unordered-containers
        ];
        executableHaskellDepends = [
-         aeson aeson-pretty base bytestring dhall optparse-applicative text
+         aeson aeson-pretty base bytestring dhall_1_14_0 optparse-applicative text
          yaml
        ];
        description = "Compile Dhall to JSON or YAML";
