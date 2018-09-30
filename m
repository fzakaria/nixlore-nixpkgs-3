From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gcc-arm-embedded: 6-2017-q2-update -> 7-2018-q2-update
Date: Sun, 30 Sep 2018 22:09:08 +0000
Message-ID: <47542.rc221475368@nixpkgs.nixlore.dev>
In-Reply-To: <47542.rc221474875@nixpkgs.nixlore.dev>
References: <47542@nixpkgs.nixlore.dev> <47542.rc221474875@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47542#discussion_r221475368
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/gcc-arm-embedded/7/default.nix b/pkgs/development/compilers/gcc-arm-embedded/7/default.nix
> @@ -0,0 +1,45 @@
> [...]
> +  dontPatchELF = true;
> +  dontStrip = true;
> +
> +  preFixup = ''
> +    find $out -type f | while read f; do
> +      patchelf $f > /dev/null 2>&1 || continue
> +      patchelf --set-interpreter $(cat ${stdenv.cc}/nix-support/dynamic-linker) "$f" || true
> +      patchelf --set-rpath ${stdenv.lib.makeLibraryPath [ "$out" stdenv.cc.cc ncurses5 python27 ]} "$f" || true

From your comments, I figured out I should do the following, but should I also modify the `find` in `preFixup` or remove the `preFixup` completely (+ removing `fixupPhase` from `phases`)? Sorry, I'm quite new to this :-)

``` patch
--- a/pkgs/development/compilers/gcc-arm-embedded/7/default.nix
+++ b/pkgs/development/compilers/gcc-arm-embedded/7/default.nix
@@ -1,4 +1,4 @@
-{ stdenv, fetchurl, ncurses5, python27 }:
+{ stdenv, fetchurl, ncurses5, python27, autoPatchelfHook }:
 
 stdenv.mkDerivation rec {
   name = "gcc-arm-embedded-${version}";
@@ -24,6 +24,10 @@ stdenv.mkDerivation rec {
     cp -r * $out
   '';
 
+  nativeBuildInputs = [ autoPatchelfHook ];
+
+  buildInputs = [ stdenv.cc.cc ncurses5 python27 ];
+
   dontPatchELF = true;
   dontStrip = true;
```
