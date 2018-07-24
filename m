From: "carlosdagos" <carlosdagos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cntlm: add support for darwin
Date: Tue, 24 Jul 2018 04:33:13 +0000
Message-ID: <43993.rc204621224@nixpkgs.nixlore.dev>
In-Reply-To: <43993.rc204391732@nixpkgs.nixlore.dev>
References: <43993@nixpkgs.nixlore.dev> <43993.rc204391732@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43993#discussion_r204621224
X-GitHub-Login: carlosdagos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/cntlm/default.nix b/pkgs/tools/networking/cntlm/default.nix
> @@ -11,6 +11,11 @@ stdenv.mkDerivation rec {
>  
>    buildInputs = [ which ];
>  
> +  preConfigure = stdenv.lib.optionalString stdenv.isDarwin ''
> +    sed -e 's/gcc/clang/' Makefile > Makefile.clang

Will look into the `configure` script @Mic92, thanks for pointing it out :)

I tried `makeFlags=["CC=cc"];` but that didn't work. I think it's because the `configure` script is somehow unsetting the `CC` env var.
