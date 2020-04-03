From: "gnprice" <gnprice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/22] Ignore error of symlink
Date: Fri, 03 Apr 2020 17:17:56 +0000
Message-ID: <83605.rc403163540@nixpkgs.nixlore.dev>
In-Reply-To: <83605.patch.e3fb3b0f6379@nixpkgs.nixlore.dev>
References: <83605@nixpkgs.nixlore.dev> <83605.patch.e3fb3b0f6379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83605#discussion_r403163540
X-GitHub-Login: gnprice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/generic-builder.nix b/pkgs/development/haskell-modules/generic-builder.nix
> @@ -383,11 +383,20 @@ stdenv.mkDerivation ({
> [...]
> +          fi
> +        done
>        done
> +    }
> +
> +    for lib in $(listDynamicLinks | sort | uniq) ; do
> +      ln -s "$lib" "$dynamicLinksDir"
>      done

Style nit: I think the `ln -s` step can best be pushed inside the function. Then this is just a call, like:
```shell
    makeDynamicLinks
```
That just keeps the `ln -s` a little closer to the logic that drives it.

(Also, as is I think the `sort | uniq` shouldn't be needed, because of the `sort -u` that's inside the function.)
