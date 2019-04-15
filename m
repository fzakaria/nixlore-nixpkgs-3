From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libgcrypt: fix 1.5 build on macOS
Date: Mon, 15 Apr 2019 21:19:00 +0000
Message-ID: <59507.rc275548724@nixpkgs.nixlore.dev>
In-Reply-To: <59507.patch.f7f2c5388364@nixpkgs.nixlore.dev>
References: <59507@nixpkgs.nixlore.dev> <59507.patch.f7f2c5388364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59507#discussion_r275548724
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libgcrypt/1.5.nix b/pkgs/development/libraries/libgcrypt/1.5.nix
> @@ -10,6 +10,14 @@ stdenv.mkDerivation rec {
>      sha256 = "0ydy7bgra5jbq9mxl5x031nif3m6y3balc6ndw2ngj11wnsjc61h";
>    };
>  
> +  patches = stdenv.lib.optionals stdenv.isDarwin [

Not everybody agrees on this, but I personally prefer to avoid conditional patches if they are generic. Making it much more noticeable for everybody if a patch does not apply anymore.
