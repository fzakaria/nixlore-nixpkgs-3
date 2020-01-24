From: "alerque" <alerque@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] sile: v0.9.5.1 -> v0.10.3; adjust build process
Date: Fri, 24 Jan 2020 21:05:22 +0000
Message-ID: <77738.rc370841627@nixpkgs.nixlore.dev>
In-Reply-To: <77738.rc366896718@nixpkgs.nixlore.dev>
References: <77738@nixpkgs.nixlore.dev> <77738.rc366896718@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77738#discussion_r370841627
X-GitHub-Login: alerque
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/typesetting/sile/default.nix b/pkgs/tools/typesetting/sile/default.nix
> @@ -46,11 +44,12 @@ stdenv.mkDerivation rec {
> [...]
>    checkPhase = ''
> -    make documentation/developers.pdf documentation/sile.pdf
> +    make documentation examples
>    '';
>  
>    postInstall = ''
> -    install -D -t $out/share/doc/sile documentation/*.pdf
> +    install -D -t $out/share/doc/sile documentation/sile.pdf

The manual (documentation/sile.pdf) actually comes precompiled in the source tarballs now so you can skip the `make documentation` unless you are building from git HEAD. Note this is also why Gentium-Book and DeJavu fonts are not requirements. If building the manual you'd need those back.
