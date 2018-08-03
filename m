From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tldr: add support for darwin
Date: Fri, 03 Aug 2018 01:01:55 +0000
Message-ID: <44384.rc207416678@nixpkgs.nixlore.dev>
In-Reply-To: <44384.patch.ed5531383e66@nixpkgs.nixlore.dev>
References: <44384@nixpkgs.nixlore.dev> <44384.patch.ed5531383e66@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44384#discussion_r207416678
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/tldr/default.nix b/pkgs/tools/misc/tldr/default.nix
> @@ -11,9 +11,14 @@ stdenv.mkDerivation rec {
> [...]
>    };
>  
> -  buildInputs = [ curl clang libzip ];
> +  buildInputs = [ git curl clang libzip ];
>    nativeBuildInputs = [ pkgconfig ];
>  
> +  preConfigure = stdenv.lib.optionalString stdenv.isDarwin ''
> +    substituteInPlace Makefile --replace "gcc" "$CC"

I think you can also do ```makeFlags = [ "CC=$CC" ];```
