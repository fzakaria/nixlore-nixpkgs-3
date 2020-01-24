From: "alerque" <alerque@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] sile: v0.9.5.1 -> v0.10.3; adjust build process
Date: Fri, 24 Jan 2020 14:49:05 +0000
Message-ID: <77738.rc370671675@nixpkgs.nixlore.dev>
In-Reply-To: <77738.rc366896718@nixpkgs.nixlore.dev>
References: <77738@nixpkgs.nixlore.dev> <77738.rc366896718@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77738#discussion_r370671675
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

Can you point me do documentation or a good case study for how `make install-doc` should work? I'd be happy to get it setup properly upstream but I'm unsure what the outcome should look like.
