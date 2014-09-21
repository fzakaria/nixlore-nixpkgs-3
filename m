From: "Vincent Bernardoff" <vb@luminar.eu.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Replace if-then-else by assert as suggested.
Date: Sun, 21 Sep 2014 19:38:16 +0000
Message-ID: <4197.patch.f770f1a0c82f@nixpkgs.nixlore.dev>
In-Reply-To: <4197@nixpkgs.nixlore.dev>
References: <4197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4197/commits/f770f1a0c82fb9f232d9c888ec16cac99a68e96c
X-GitHub-Login: vbmithr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/ocaml/4.02.0.nix | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/pkgs/development/compilers/ocaml/4.02.0.nix b/pkgs/development/compilers/ocaml/4.02.0.nix
index 79fff01f7522..b6753cc6297c 100644
--- a/pkgs/development/compilers/ocaml/4.02.0.nix
+++ b/pkgs/development/compilers/ocaml/4.02.0.nix
@@ -4,9 +4,7 @@ in
 
 { stdenv, fetchurl, ncurses, buildEnv, libX11, xproto, useX11 ? safeX11 stdenv }:
 
-if useX11 && !(safeX11 stdenv)
-  then throw "x11 not available in ocaml with arm or mips arch"
-  else # let the indentation flow
+assert useX11 -> !stdenv.isArm && !stdenv.isMips;
 
 let
    useNativeCompilers = !stdenv.isMips;
