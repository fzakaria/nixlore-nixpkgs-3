From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] bitcoin: don't build things not used, enable parallel building
Date: Mon, 24 Sep 2018 04:07:51 +0000
Message-ID: <47258.rc219726931@nixpkgs.nixlore.dev>
In-Reply-To: <47258.patch.8d83441a4c37@nixpkgs.nixlore.dev>
References: <47258@nixpkgs.nixlore.dev> <47258.patch.8d83441a4c37@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47258#discussion_r219726931
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/altcoins/bitcoin.nix b/pkgs/applications/altcoins/bitcoin.nix
> @@ -20,7 +20,11 @@ stdenv.mkDerivation rec{
>                    ++ optionals stdenv.isLinux [ utillinux ]
>                    ++ optionals withGui [ qtbase qttools qrencode ];
>  
> -  configureFlags = [ "--with-boost-libdir=${boost.out}/lib" ]
> +  configureFlags = [ "--with-boost-libdir=${boost.out}/lib"
> +                     "--disable-bench"
> +                     "--disable-tests"

Maybe make this conditional on doCheck
