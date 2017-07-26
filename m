From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ld-wrapper: Optimize expanding rpath
Date: Wed, 26 Jul 2017 19:10:44 +0000
Message-ID: <27657.rc129669105@nixpkgs.nixlore.dev>
In-Reply-To: <27657.rc129661038@nixpkgs.nixlore.dev>
References: <27657@nixpkgs.nixlore.dev> <27657.rc129661038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27657#discussion_r129669105
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/cc-wrapper/ld-wrapper.sh b/pkgs/build-support/cc-wrapper/ld-wrapper.sh
> @@ -135,10 +141,10 @@ if [ "$NIX_DONT_SET_RPATH" != 1 ]; then
> [...]
>      # the link time chosen objects will be those of runtime linking.
> -    for i in ${libDirs[@]}; do
> -        for j in ${libs[@]}; do
> -            if [ -f "$i/lib$j.so" ]; then
> -                addToRPath $i
> +    for dir in "${libDirs[@]}"; do
> +        for file in "$dir"/lib*.so; do
> +            if [ "${libs[${file##*/}]}" ]; then

`file` must end with `.so` so it can not end with `/`, even if `lib*.so` is a directory, which is not necessary to support, and testing if an entry is a file or a directory is slow.

`${file##*/}` is needed to take the basename of the file because `libs` contains only file names and `dir/lib*.so` returns `dir/liba.so`, `dir/libb.so`, etc.; calling `basename $file` here is too slow since `basename` is not a bash builtin.
