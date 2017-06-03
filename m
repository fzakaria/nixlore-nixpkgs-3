From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Fixup calibre RPATH stuff
Date: Sat, 03 Jun 2017 09:36:12 +0000
Message-ID: <26209.c305964052@nixpkgs.nixlore.dev>
In-Reply-To: <26209@nixpkgs.nixlore.dev>
References: <26209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26209#issuecomment-305964052
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It would seem a bit nicer to have something like this (it builds):
```diff
--- a/pkgs/applications/misc/calibre/default.nix
+++ b/pkgs/applications/misc/calibre/default.nix
@@ -61,7 +61,8 @@ stdenv.mkDerivation rec {
     chardet cherrypy html5lib_0_9999999 odfpy routes
   ]);
 
-  installPhase = ''
+  dontInstall = true;
+  postInstall = ''
     export HOME=$TMPDIR/fakehome
     export POPPLER_INC_DIR=${poppler_utils.dev}/include/poppler
     export POPPLER_LIB_DIR=${poppler_utils.out}/lib
```
