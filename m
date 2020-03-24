From: "ggreif" <ggreif@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ghc-8.10.1: rc1 -> final
Date: Tue, 24 Mar 2020 21:37:59 +0000
Message-ID: <83316.c603518333@nixpkgs.nixlore.dev>
In-Reply-To: <83316@nixpkgs.nixlore.dev>
References: <83316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83316#issuecomment-603518333
X-GitHub-Login: ggreif
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Reformatted. Now diff is
``` diff
$ diff -u pkgs/development/compilers/ghc/8.8.3.nix pkgs/development/compilers/ghc/8.10.1.nix 
--- pkgs/development/compilers/ghc/8.8.3.nix	2020-03-02 15:30:57.684259857 +0100
+++ pkgs/development/compilers/ghc/8.10.1.nix	2020-03-24 22:50:46.645252287 +0100
@@ -88,12 +88,12 @@
 
 in
 stdenv.mkDerivation (rec {
-  version = "8.8.3";
+  version = "8.10.1";
   name = "${targetPrefix}ghc-${version}";
 
   src = fetchurl {
-    url = "https://downloads.haskell.org/ghc/${version}/ghc-${version}-src.tar.xz";
-    sha256 = "128g932i3wix6ic03v04nh5755vyjiidzri9iybwad72yfmc1p70";
+    url = "https://downloads.haskell.org/ghc/8.10.1/ghc-${version}-src.tar.xz";
+    sha256 = "1xgdl6ig5jzli3bg054vfryfkg0y6wggf68g66c32sr67bw0ffsf";
   };
 
   enableParallelBuilding = true;

```
