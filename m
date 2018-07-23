From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cntlm: add support for darwin
Date: Mon, 23 Jul 2018 13:02:30 +0000
Message-ID: <43993.rc204391732@nixpkgs.nixlore.dev>
In-Reply-To: <43993.patch.8b306bab12b1@nixpkgs.nixlore.dev>
References: <43993@nixpkgs.nixlore.dev> <43993.patch.8b306bab12b1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43993#discussion_r204391732
X-GitHub-Login: Mic92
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

Note that `makeFlags=["CC=cc"];` also should override the compiler. I am not sure if this applies here.
