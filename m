From: =?utf-8?q?Domen_Ko=C5=BEar?= <domen@dev.si>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/20] elm: fix with separate bin output
Date: Wed, 13 Dec 2017 10:19:45 +0000
Message-ID: <32629.patch.2b62c51da0b7@nixpkgs.nixlore.dev>
In-Reply-To: <32629@nixpkgs.nixlore.dev>
References: <32629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32629/commits/2b62c51da0b751c96052431937848442e2093da8
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/elm/default.nix             | 2 +-
 pkgs/development/compilers/elm/packages/elm-format.nix | 2 +-
 2 files changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/compilers/elm/default.nix b/pkgs/development/compilers/elm/default.nix
index 8ed34cf9d1e0..c7228740ab82 100644
--- a/pkgs/development/compilers/elm/default.nix
+++ b/pkgs/development/compilers/elm/default.nix
@@ -58,7 +58,7 @@ let
               postInstall =
                 let bins = lib.makeBinPath [ nodejs self.elm-make ];
                 in ''
-                  wrapProgram $out/bin/elm-repl \
+                  wrapProgram $bin/bin/elm-repl \
                     --prefix PATH ':' ${bins}
                 '';
             });
diff --git a/pkgs/development/compilers/elm/packages/elm-format.nix b/pkgs/development/compilers/elm/packages/elm-format.nix
index 56db835ac10a..c6722e788948 100644
--- a/pkgs/development/compilers/elm/packages/elm-format.nix
+++ b/pkgs/development/compilers/elm/packages/elm-format.nix
@@ -29,7 +29,7 @@ mkDerivation {
   ];
   jailbreak = true;
   postInstall = ''
-    ln -s $out/bin/elm-format-0.18 $out/bin/elm-format
+    ln -s $bin/bin/elm-format-0.18 $bin/bin/elm-format
   '';
   postPatch = ''
     sed -i "s|desc <-.*||" ./Setup.hs
