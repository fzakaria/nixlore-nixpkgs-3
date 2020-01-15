From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] sile: v0.9.5.1 -> v0.10.3; adjust build process
Date: Wed, 15 Jan 2020 14:15:02 +0000
Message-ID: <77738.rc366896987@nixpkgs.nixlore.dev>
In-Reply-To: <77738.patch.984256e05c9c@nixpkgs.nixlore.dev>
References: <77738@nixpkgs.nixlore.dev> <77738.patch.984256e05c9c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77738#discussion_r366896987
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/typesetting/sile/default.nix b/pkgs/tools/typesetting/sile/default.nix
> @@ -46,11 +44,12 @@ stdenv.mkDerivation rec {
>    enableParallelBuilding = true;
>  
>    checkPhase = ''
> -    make documentation/developers.pdf documentation/sile.pdf
> +    make documentation examples

weird to build documentation in a checkPhase. Eventually documentation generation could be toggled via a withDoc flag.
