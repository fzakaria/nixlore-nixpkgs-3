From: "langston-barrett" <langston-barrett@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gcc9: don't run patchELF on statically linked binaries
Date: Wed, 27 May 2020 20:27:55 +0000
Message-ID: <89030.rc431422062@nixpkgs.nixlore.dev>
In-Reply-To: <89030.rc431279406@nixpkgs.nixlore.dev>
References: <89030@nixpkgs.nixlore.dev> <89030.rc431279406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89030#discussion_r431422062
X-GitHub-Login: langston-barrett
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/gcc/builder.sh b/pkgs/development/compilers/gcc/builder.sh
> @@ -241,7 +241,7 @@ postInstall() {
>      # More dependencies with the previous gcc or some libs (gccbug stores the build command line)
>      rm -rf $out/bin/gccbug
>  
> -    if type "patchelf"; then
> +    if [ -n "${dontPatchELF}" ] && type "patchelf"; then

Yeah, so adding `assert staticCompiler;` to this expression fails, I guess that isn't acutally set in `static.nix`. I could add an override for GCC, but there's the added complication of it being used in the stdenv, and being wrapped by `wrapCC`. @matthewbauer do you have any advice on how I could cause this variable to be set when building `pkgsStatic.gcc`?
