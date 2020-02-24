From: "cw789" <cw789@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] beamPackages.hex: 0.20.1 -> 0.20.5
Date: Mon, 24 Feb 2020 12:08:28 +0000
Message-ID: <79203.rc383228944@nixpkgs.nixlore.dev>
In-Reply-To: <79203.rc383225618@nixpkgs.nixlore.dev>
References: <79203@nixpkgs.nixlore.dev> <79203.rc383225618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79203#discussion_r383228944
X-GitHub-Login: cw789
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/beam-modules/hex/default.nix b/pkgs/development/beam-modules/hex/default.nix
> @@ -8,13 +8,15 @@ let
>  
>    pkg = self: stdenv.mkDerivation rec {
>      pname = "hex";
> -    version = "0.20.1";
> +    version = "0.20.5";
>  
> +    # How to obtain `sha256`:
> +    # nix-prefetch-url --unpack https://github.com/hexpm/hex/archive/v${version}.tar.gz

I wasn't aware of `nix-prefetch-github`.
But I prefer to communicate the universal usable method of `nix-prefetch-url`.

I've started to add this comment on nixpkgs, as I still find it not easy for new peoples to find out the easy way of updating a pkg with getting the `sha256`....
