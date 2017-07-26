From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ld-wrapper: Optimize expanding rpath
Date: Wed, 26 Jul 2017 19:19:51 +0000
Message-ID: <27657.rc129671215@nixpkgs.nixlore.dev>
In-Reply-To: <27657.rc129661038@nixpkgs.nixlore.dev>
References: <27657@nixpkgs.nixlore.dev> <27657.rc129661038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27657#discussion_r129671215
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

If you meant that the whole conditional `if [ "${libs[${file##*/}]}" ]` should be removed, it is not the case because the main purpose of this loop is to filter out directories with libraries none of which are needed.
