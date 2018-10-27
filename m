From: "demyanrogozhin" <demyanrogozhin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] particl-core: 0.16.2.0 -> 0.17.0.2
Date: Sat, 27 Oct 2018 22:35:27 +0000
Message-ID: <48836.rc228728570@nixpkgs.nixlore.dev>
In-Reply-To: <48836.rc227375496@nixpkgs.nixlore.dev>
References: <48836@nixpkgs.nixlore.dev> <48836.rc227375496@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48836#discussion_r228728570
X-GitHub-Login: demyanrogozhin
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

I added `doCheck` that run tests, also running tests required python3 which was added: 233dad81ebc164520fb763cbb47a16c88655888d
