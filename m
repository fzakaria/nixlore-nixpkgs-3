From: "lilyball" <lilyball@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Update noweb (and icon-lang)
Date: Wed, 07 Aug 2019 20:47:28 +0000
Message-ID: <53734.rc311756111@nixpkgs.nixlore.dev>
In-Reply-To: <53734.rc311746377@nixpkgs.nixlore.dev>
References: <53734@nixpkgs.nixlore.dev> <53734.rc311746377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53734#discussion_r311756111
X-GitHub-Login: lilyball
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/literate-programming/noweb/default.nix b/pkgs/development/tools/literate-programming/noweb/default.nix
> @@ -1,29 +1,74 @@
> [...]
> +    description = "A simple, extensible literate-programming tool";
> +    homepage = https://www.cs.tufts.edu/~nr/noweb;
> +    license = licenses.bsd2;
> +    maintainers = with maintainers; [ yurrriq ];
> +    platforms = with platforms; linux ++ darwin;
>    };
> -}
> +}; in noweb // { passthru.pkgs = [ noweb.tex ]; }

`let` bindings are visible inside their own definitions, so you can write

```nix
let noweb = stdenv.mkDerivation rec {
  # …
  passthru.pkgs = [ noweb.tex ];
  # …
}; in noweb
```
