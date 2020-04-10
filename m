From: "junjihashimoto" <junjihashimoto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/22] Ignore error of symlink
Date: Fri, 10 Apr 2020 09:50:28 +0000
Message-ID: <83605.rc406688747@nixpkgs.nixlore.dev>
In-Reply-To: <83605.rc403163540@nixpkgs.nixlore.dev>
References: <83605@nixpkgs.nixlore.dev> <83605.rc403163540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83605#discussion_r406688747
X-GitHub-Login: junjihashimoto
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

Thank you for your reviewing.
I will update it and check the test.
