From: "laMudri" <lamudri@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] Agda: prebuild all of the new builtin modules
Date: Sat, 21 May 2016 16:42:11 +0000
Message-ID: <15595.patch.68e1419cb8ec@nixpkgs.nixlore.dev>
In-Reply-To: <15595@nixpkgs.nixlore.dev>
References: <15595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15595/commits/68e1419cb8eca6e306ec0a75f37621ae7aefabed
X-GitHub-Login: laMudri
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../haskell-modules/hackage-packages.nix            | 13 +++++++++++--
 1 file changed, 11 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/haskell-modules/hackage-packages.nix b/pkgs/development/haskell-modules/hackage-packages.nix
index 2fb8e65450f9..91649b562479 100644
--- a/pkgs/development/haskell-modules/hackage-packages.nix
+++ b/pkgs/development/haskell-modules/hackage-packages.nix
@@ -847,13 +847,22 @@ self: {
        ];
        executableToolDepends = [ emacs ];
        postInstall = ''
-         $out/bin/agda -c --no-main $(find $out/share -name Primitive.agda)
+         # Separate loops to avoid internal error
+         files=($out/share/*-ghc-*/Agda-*/lib/prim/Agda/{Primitive.agda,Builtin/*.agda})
+         for f in "''${files[@]}"
+         do
+           $out/bin/agda $f
+         done
+         for f in "''${files[@]}"
+         do
+           $out/bin/agda -c --no-main $f
+         done
          $out/bin/agda-mode compile
        '';
        homepage = "http://wiki.portal.chalmers.se/agda/";
        description = "A dependently typed functional programming language and proof assistant";
        license = "unknown";
-       maintainers = with stdenv.lib.maintainers; [ abbradar ];
+       maintainers = with stdenv.lib.maintainers; [ abbradar mudri ];
      }) {inherit (pkgs) emacs;};
 
   "Agda-executable" = callPackage
