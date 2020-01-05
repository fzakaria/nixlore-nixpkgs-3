From: "Ryan Orendorff" <12442942+ryanorendorff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/14] cubical agda: set locale to UTF-8
Date: Sun, 05 Jan 2020 19:13:41 +0000
Message-ID: <76994.patch.dbab07e72c96@nixpkgs.nixlore.dev>
In-Reply-To: <76994@nixpkgs.nixlore.dev>
References: <76994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76994/commits/dbab07e72c967bb4a7e21a89ee86fc8f4a7999b1
X-GitHub-Login: ryanorendorff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes the following build error.

```
building
runhaskell ./Everythings.hs gen-except Core Foundations Codata Experiments
Everythings.hs: ./Cubical/Data/DescendingList/Strict.agda: hGetContents: invalid argument (invalid byte sequence)
make: *** [GNUmakefile:30: gen-everythings] Error 1
```
---
 pkgs/development/libraries/agda/cubical/default.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/agda/cubical/default.nix b/pkgs/development/libraries/agda/cubical/default.nix
index 2185e483ed24..241caf16d679 100644
--- a/pkgs/development/libraries/agda/cubical/default.nix
+++ b/pkgs/development/libraries/agda/cubical/default.nix
@@ -1,4 +1,4 @@
-{ lib, mkDerivation, fetchFromGitHub, ghc }:
+{ lib, mkDerivation, fetchFromGitHub, ghc, glibcLocales }:
 
 mkDerivation rec {
 
@@ -13,9 +13,11 @@ mkDerivation rec {
     sha256 = "07qlp2f189jvzbn3aqvpqk2zxpkmkxhhkjsn62iq436kxqj3z6c2";
   };
 
+  LC_ALL = "en_US.UTF-8";
+
   # The cubical library has several `Everything.agda` files, which are
   # compiled through the make file they provide.
-  nativeBuildInputs = [ ghc ];
+  nativeBuildInputs = [ ghc glibcLocales ];
   buildPhase = ''
     make
   '';
