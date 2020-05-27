From: "langston-barrett" <langston-barrett@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gcc9: don't run patchELF on statically linked binaries
Date: Wed, 27 May 2020 17:07:55 +0000
Message-ID: <89030.rc431305235@nixpkgs.nixlore.dev>
In-Reply-To: <89030.rc431279406@nixpkgs.nixlore.dev>
References: <89030@nixpkgs.nixlore.dev> <89030.rc431279406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89030#discussion_r431305235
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

Good point... that probably means that this isn't being set properly on the static builds! I'll look into it.
