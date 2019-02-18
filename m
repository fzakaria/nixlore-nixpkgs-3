From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Dlang update
Date: Mon, 18 Feb 2019 23:28:17 +0000
Message-ID: <55998.rc257850501@nixpkgs.nixlore.dev>
In-Reply-To: <55998.patch.98c6d9d799bb@nixpkgs.nixlore.dev>
References: <55998@nixpkgs.nixlore.dev> <55998.patch.98c6d9d799bb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55998#discussion_r257850501
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/ldc/default.nix b/pkgs/development/compilers/ldc/default.nix
> @@ -18,208 +18,163 @@ let
> [...]
> -          echo -n $inputString > $out
> -      '';
> +      for fn in "$@"; do
> +        if [ -L "$fn" ]; then continue; fi
> +        echo "$fn: fixing dylib"
> +        install_name_tool -id "$fn" "''${flags[@]}" "$fn"
> +      done
>      }

I see this is a direct copypasta form `pkgs/build-support/setup-hooks/fix-darwin-dylib-names.sh`.

I think what you want can be achieved by moving your test to `installCheckPhase`. If you look at the default order phases are executed
https://github.com/NixOS/nixpkgs/blob/358efb66947504d2195a4f1e25e72265cc7348e3/pkgs/stdenv/generic/setup.sh#L1264-L1267
`installCheckPhase` goes after `fixupPhase`. You can let `fixupPhase` do the `install_name_tool` for you before your test is run in `installCheckPhase`.
