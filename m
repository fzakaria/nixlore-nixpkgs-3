From: "gnprice" <gnprice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/22] Ignore error of symlink
Date: Fri, 03 Apr 2020 17:15:47 +0000
Message-ID: <83605.rc403161600@nixpkgs.nixlore.dev>
In-Reply-To: <83605.patch.e3fb3b0f6379@nixpkgs.nixlore.dev>
References: <83605@nixpkgs.nixlore.dev> <83605.patch.e3fb3b0f6379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83605#discussion_r403161600
X-GitHub-Login: gnprice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/generic-builder.nix b/pkgs/development/haskell-modules/generic-builder.nix
> @@ -383,11 +383,20 @@ stdenv.mkDerivation ({
> [...]
> -        ln -s "$lib" "$dynamicLinksDir"
> +    listDynamicLinks () {
> +      for d in $(grep '^dynamic-library-dirs:' "$packageConfDir"/* | cut -d' ' -f2- | tr ' ' '\n' | sort -u); do
> +        for lib in "$d/"*.{dylib,so} ; do
> +          if [ -f "$lib" ] ; then
> +            echo "$lib"
> +          fi
> +        done

I was thinking of something like:
```shell
  for lib in "$d/"*.{dylib,so} ; do
    local linkPath="$dynamicLinksDir/$(basename "$lib")"
    if [ -e "$linkPath" ]; then
      # link already exists! but maybe that's OK
      if [ ! -l "$linkPath" ] || [ "$(readlink "$linkPath")" != "$lib" ]; then
        echo >&2 "error: failed to create symbolic link $linkPath: file exists"
        exit 1
      fi
    else
      ln -s "$lib" "$linkPath"
    fi
  done
```

I.e., if the place where we want to create the link already exists, then check that it is already a link and already points exactly where we'd like to point it.
