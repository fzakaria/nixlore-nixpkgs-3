From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] particl-core: 0.16.2.0 -> 0.17.0.2
Date: Tue, 23 Oct 2018 12:54:35 +0000
Message-ID: <48836.rc227375496@nixpkgs.nixlore.dev>
In-Reply-To: <48836.patch.233dad81ebc1@nixpkgs.nixlore.dev>
References: <48836@nixpkgs.nixlore.dev> <48836.patch.233dad81ebc1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48836#discussion_r227375496
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/altcoins/particl/particl-core.nix b/pkgs/applications/altcoins/particl/particl-core.nix
> @@ -29,12 +29,17 @@ stdenv.mkDerivation rec {
>      unixtools.hexdump
>    ];
>  
> -  configureFlags = [ "--with-boost-libdir=${boost.out}/lib" ];
> +  configureFlags = [
> +    "--disable-bench"
> +    "--enable-tests=no"

Did we run the tests before?
