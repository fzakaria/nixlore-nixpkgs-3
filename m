From: "Arian van Putten" <aeroboy94@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] texFunctions: Fix lhs2tex helper derivation
Date: Tue, 11 Sep 2018 09:31:52 +0000
Message-ID: <46513.patch.f92d0f2b98ea@nixpkgs.nixlore.dev>
In-Reply-To: <46513@nixpkgs.nixlore.dev>
References: <46513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46513/commits/f92d0f2b98ea5c7c5d555a93e1fa2545681d91ae
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The package lhs2tex function was moved to haskellPackages.lhs2tex
quite some time ago, and  stdenv.bash does not exist anymore either.
This simply seems to have been a case of code rot of code that
wasn't used in quite a long time.
---
 pkgs/tools/typesetting/tex/nix/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/typesetting/tex/nix/default.nix b/pkgs/tools/typesetting/tex/nix/default.nix
index 4ee45bf4bc8f..b73141343557 100644
--- a/pkgs/tools/typesetting/tex/nix/default.nix
+++ b/pkgs/tools/typesetting/tex/nix/default.nix
@@ -95,7 +95,7 @@ rec {
 
           deps = import (pkgs.runCommand "lhs2tex-includes"
             { src = key; }
-            "${pkgs.stdenv.bash}/bin/bash ${./find-lhs2tex-includes.sh}");
+            "${pkgs.bash}/bin/bash ${./find-lhs2tex-includes.sh}");
 
         in pkgs.lib.concatMap (x: if builtins.pathExists x then [{key = x;}] else [])
                               (map (x: dirOf key + ("/" + x)) deps);
@@ -134,7 +134,7 @@ rec {
       name = "tex";
       builder = ./lhs2tex.sh;
       inherit source flags;
-      buildInputs = [ pkgs.lhs2tex pkgs.perl ];
+      buildInputs = [ pkgs.haskellPackages.lhs2tex pkgs.perl ];
       copyIncludes = ./copy-includes.pl;
       includes = map (x: [x.key (baseNameOf (toString x.key))])
         (findLhs2TeXIncludes {rootFile = source;});
