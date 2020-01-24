From: "alerque" <alerque@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] sile: v0.9.5.1 -> v0.10.3; adjust build process
Date: Fri, 24 Jan 2020 21:07:09 +0000
Message-ID: <77738.rc370842269@nixpkgs.nixlore.dev>
In-Reply-To: <77738.rc366896987@nixpkgs.nixlore.dev>
References: <77738@nixpkgs.nixlore.dev> <77738.rc366896987@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77738#discussion_r370842269
X-GitHub-Login: alerque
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

Documentation can be dropped from here, `make examples` is actually not a bad way to do a simple check that everything is working. The downside is going to be that it downloads a bunch of fonts to do that. `make busted` would be a better check, but requires extra dependencies. Just checking `./sile --version` might be an acceptable check phase.
