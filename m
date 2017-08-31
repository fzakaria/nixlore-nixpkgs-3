From: "Unai Zalakain" <unai@gisa-elkartea.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] agda: fix primitive precompilation path
Date: Thu, 31 Aug 2017 19:24:21 +0000
Message-ID: <28803.patch.d8b7a023d258@nixpkgs.nixlore.dev>
In-Reply-To: <28803@nixpkgs.nixlore.dev>
References: <28803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28803/commits/d8b7a023d2583a4b9405c6eba9f07efed6d0aefa
X-GitHub-Login: umazalakain
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/haskell-modules/hackage-packages.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/haskell-modules/hackage-packages.nix b/pkgs/development/haskell-modules/hackage-packages.nix
index 6e4f936245a3..6344220af52d 100644
--- a/pkgs/development/haskell-modules/hackage-packages.nix
+++ b/pkgs/development/haskell-modules/hackage-packages.nix
@@ -742,7 +742,7 @@ self: {
        executableHaskellDepends = [ base directory filepath process ];
        executableToolDepends = [ emacs ];
        postInstall = ''
-         files=("$out/share/"*"-ghc-"*"/Agda-"*"/lib/prim/Agda/"{Primitive.agda,Builtin"/"*.agda})
+         files=("$data/share/ghc-"*"/"*"-ghc-"*"/Agda-"*"/lib/prim/Agda/"{Primitive.agda,Builtin"/"*.agda})
          for f in "''${files[@]}" ; do
            $out/bin/agda $f
          done
@@ -754,7 +754,7 @@ self: {
        homepage = "http://wiki.portal.chalmers.se/agda/";
        description = "A dependently typed functional programming language and proof assistant";
        license = "unknown";
-       maintainers = with stdenv.lib.maintainers; [ abbradar ];
+       maintainers = with stdenv.lib.maintainers; [ abbradar zalakain ];
      }) {inherit (pkgs) emacs;};
 
   "Agda-executable" = callPackage
