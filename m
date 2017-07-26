From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ld-wrapper: Optimize expanding rpath
Date: Wed, 26 Jul 2017 18:44:36 +0000
Message-ID: <27657.rc129662258@nixpkgs.nixlore.dev>
In-Reply-To: <27657.rc129661038@nixpkgs.nixlore.dev>
References: <27657@nixpkgs.nixlore.dev> <27657.rc129661038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27657#discussion_r129662258
X-GitHub-Login: Ericson2314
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

Above you mention `"$dir"/*`, but then you changed `*` to `lib*.so`, so I think it's not needed anymore.
