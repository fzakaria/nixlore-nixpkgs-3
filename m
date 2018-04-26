From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] stdenv: implement most of #33599
Date: Thu, 26 Apr 2018 18:09:22 +0000
Message-ID: <39464.rc184482951@nixpkgs.nixlore.dev>
In-Reply-To: <39464.rc184432309@nixpkgs.nixlore.dev>
References: <39464@nixpkgs.nixlore.dev> <39464.rc184432309@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39464#discussion_r184482951
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/make-derivation.nix b/pkgs/stdenv/generic/make-derivation.nix
> @@ -186,6 +206,13 @@ rec {
>  
>          } // lib.optionalAttrs (hardeningDisable != [] || hardeningEnable != []) {
>            NIX_HARDENING_ENABLE = enabledHardeningOptions;
> +        } // lib.optionalAttrs (outputs' != [ "out" ]) {
> +          outputs = outputs';
> +        } // lib.optionalAttrs doCheck' {
> +          doCheck = true;

> `foo = false` -> in drv, `# nothing`

I assumed
`foo = false` -> in drv, `export foo=0`

can we postpone that change for a later PR? It will rebuild everything again I don't want to restart all the builds, I want to finish building and test booting.
