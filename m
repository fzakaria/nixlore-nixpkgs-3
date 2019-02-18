From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Dlang update
Date: Mon, 18 Feb 2019 23:53:10 +0000
Message-ID: <55998.rc257853516@nixpkgs.nixlore.dev>
In-Reply-To: <55998.rc257850501@nixpkgs.nixlore.dev>
References: <55998@nixpkgs.nixlore.dev> <55998.rc257850501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55998#discussion_r257853516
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

Okay.
