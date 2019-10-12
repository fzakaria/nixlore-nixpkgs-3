From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] swipl: include GUI tools
Date: Sat, 12 Oct 2019 20:23:02 +0000
Message-ID: <70724.c541358592@nixpkgs.nixlore.dev>
In-Reply-To: <70724@nixpkgs.nixlore.dev>
References: <70724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70724#issuecomment-541358592
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is also an interesting alternative @jonringer:
```diff
diff --git a/pkgs/development/compilers/swi-prolog/default.nix b/pkgs/development/compilers/swi-prolog/default.nix
index 8c79deb9832..ea91ca9b458 100644
--- a/pkgs/development/compilers/swi-prolog/default.nix
+++ b/pkgs/development/compilers/swi-prolog/default.nix
@@ -5,9 +5,11 @@
 , libjpeg, libX11, libXext, libXft, libXinerama
 , extraLibraries ? [ jdk unixODBC libXpm libSM libXt freetype fontconfig ]
 , extraPacks     ? []
-, withGui ? false
+, withGui ? false && (!stdenv.isDarwin)
 }:
 
+assert stdenv.lib.assertMsg (withGui -> !stdenv.isDarwin) "swi-prolog cannot be built with gui's on Darwin.";
+
 let
   version = "8.1.4";
   packInstall = swiplPath: pack:
@@ -27,7 +29,7 @@ stdenv.mkDerivation {
   buildInputs = [ cacert git cmake gmp readline openssl
     libarchive libyaml db pcre libedit libossp_uuid
     zlib pkgconfig ]
-  ++ stdenv.lib.optionals (withGui && !stdenv.isDarwin) [ libXpm libX11 libXext libXft libXinerama libjpeg ]
+  ++ stdenv.lib.optionals withGui [ libXpm libX11 libXext libXft libXinerama libjpeg ]
   ++ extraLibraries
   ++ stdenv.lib.optional stdenv.isDarwin makeWrapper;
 
@@ -71,7 +73,7 @@ stdenv.mkDerivation {
     description = "A Prolog compiler and interpreter";
     license = "LGPL";
 
-    platforms = stdenv.lib.platforms.linux ++ stdenv.lib.optionals (!withGui) stdenv.lib.platforms.darwin;
+    platforms = stdenv.lib.platforms.unix;
     maintainers = [ stdenv.lib.maintainers.meditans ];
   };
 }
```

I think either is fine. Though here we get across what's not supported.
