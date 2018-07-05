From: "Kirill Elagin" <kirelagin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] fixup! haskell: Split boot libraries into individual outputs
Date: Thu, 05 Jul 2018 13:41:24 +0000
Message-ID: <43070.patch.531f4182edfb@nixpkgs.nixlore.dev>
In-Reply-To: <43070@nixpkgs.nixlore.dev>
References: <43070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43070/commits/531f4182edfb5f93b668ed897b4297ecb9b27f4b
X-GitHub-Login: kirelagin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/ghc/8.6.1.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/compilers/ghc/8.6.1.nix b/pkgs/development/compilers/ghc/8.6.1.nix
index 4e8fbe3a6e6d..07b28cb1c8a4 100644
--- a/pkgs/development/compilers/ghc/8.6.1.nix
+++ b/pkgs/development/compilers/ghc/8.6.1.nix
@@ -45,9 +45,9 @@ let
     "Cabal" "array" "base" "binary" "bytestring" "containers"
     "deepseq" "directory" "filepath" /*"ghc"*/ "ghc-boot" "ghc-boot-th"
     "ghc-compact" "ghc-heap" "ghc-prim" "ghci" "haskeline" "hpc"
-    "integer-gmp" "mtl" "parsec" "pretty" "process" "rts"
-    "stm" "template-haskell" "terminfo" "text" "time" "transformers"
-    "unix" "xhtml"
+    "integer-gmp" "libiserv" "mtl" "parsec" "pretty" "process"
+    "rts" "stm" "template-haskell" "terminfo" "text" "time"
+    "transformers" "unix" "xhtml"
   ];
 
   inherit (haskellLib) toOutputName;
