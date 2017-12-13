From: =?utf-8?q?Domen_Ko=C5=BEar?= <domen@dev.si>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/20] Agda: fix with separate data output
Date: Wed, 13 Dec 2017 10:19:47 +0000
Message-ID: <32629.patch.75018d5913e0@nixpkgs.nixlore.dev>
In-Reply-To: <32629@nixpkgs.nixlore.dev>
References: <32629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32629/commits/75018d5913e08b966143ee74363a7c2cb9630468
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/haskell-modules/configuration-nix.nix | 2 +-
 pkgs/development/haskell-modules/hackage-packages.nix  | 7 ++++---
 2 files changed, 5 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/haskell-modules/configuration-nix.nix b/pkgs/development/haskell-modules/configuration-nix.nix
index 70a06612f1a0..5c62612dff05 100644
--- a/pkgs/development/haskell-modules/configuration-nix.nix
+++ b/pkgs/development/haskell-modules/configuration-nix.nix
@@ -549,7 +549,7 @@ self: super: builtins.intersectAttrs super {
   });
   Agda = overrideCabal super.Agda (drv: {
     postInstall = ''
-      files=("$out/share/"*"-ghc-"*"/Agda-"*"/lib/prim/Agda/"{Primitive.agda,Builtin"/"*.agda})
+      files=("$data/share/ghc-"*"/"*"-ghc-"*"/Agda-"*"/lib/prim/Agda/"{Primitive.agda,Builtin"/"*.agda})
       for f in "''${files[@]}" ; do
         $bin/bin/agda $f
       done
diff --git a/pkgs/development/haskell-modules/hackage-packages.nix b/pkgs/development/haskell-modules/hackage-packages.nix
index ed76024770cf..875e92fada06 100644
--- a/pkgs/development/haskell-modules/hackage-packages.nix
+++ b/pkgs/development/haskell-modules/hackage-packages.nix
@@ -747,12 +747,13 @@ self: {
        postInstall = ''
          files=("$data/share/ghc-"*"/"*"-ghc-"*"/Agda-"*"/lib/prim/Agda/"{Primitive.agda,Builtin"/"*.agda})
          for f in "''${files[@]}" ; do
-           $out/bin/agda $f
+           $bin/bin/agda $f
          done
          for f in "''${files[@]}" ; do
-           $out/bin/agda -c --no-main $f
+           $bin/bin/agda -c --no-main $f
          done
-         $out/bin/agda-mode compile
+
+         $bin/bin/agda-mode compile
        '';
        description = "A dependently typed functional programming language and proof assistant";
        license = "unknown";
