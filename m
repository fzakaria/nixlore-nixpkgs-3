From: "tredontho" <tredontho@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Add JSON Support to universal-ctags
Date: Tue, 01 Oct 2019 16:32:19 +0000
Message-ID: <70191.c537118650@nixpkgs.nixlore.dev>
In-Reply-To: <70191@nixpkgs.nixlore.dev>
References: <70191@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/70191#issuecomment-537118650
X-GitHub-Login: tredontho
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

cc @mimame

I took a whack at fixing this locally.  If this looks good to you, let me know and I can create a PR.  I'm really new to Nix so it's likely I did something wrong.
```patch
From f2eabd49fc9bbad520eae5b83f5acf7e103e3014 Mon Sep 17 00:00:00 2001
From: Trevor Thompson <tredontho@gmail.com>
Date: Tue, 1 Oct 2019 11:27:59 -0500
Subject: [PATCH] universal-ctags: Add jansson dependency

Add jansson dependency to enable JSON support
---
 pkgs/development/tools/misc/universal-ctags/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/tools/misc/universal-ctags/default.nix b/pkgs/development/tools/misc/universal-ctags/default.nix
index 47aa4917814..90605771958 100644
--- a/pkgs/development/tools/misc/universal-ctags/default.nix
+++ b/pkgs/development/tools/misc/universal-ctags/default.nix
@@ -1,4 +1,4 @@
-{ stdenv, fetchFromGitHub, autoreconfHook, pkgconfig, perl, pythonPackages, libiconv }:
+{ stdenv, fetchFromGitHub, autoreconfHook, pkgconfig, perl, pythonPackages, libiconv, jansson }:
 
 stdenv.mkDerivation {
   pname = "universal-ctags";
@@ -12,7 +12,7 @@ stdenv.mkDerivation {
   };
 
   nativeBuildInputs = [ autoreconfHook pkgconfig pythonPackages.docutils ];
-  buildInputs = stdenv.lib.optional stdenv.isDarwin libiconv;
+  buildInputs = [ jansson ] ++ stdenv.lib.optional stdenv.isDarwin libiconv;
 
   # to generate makefile.in
   autoreconfPhase = ''
-- 
2.14.1
```
