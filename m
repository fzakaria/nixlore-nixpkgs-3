From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] sile: v0.9.5.1 -> v0.10.3; adjust build process
Date: Wed, 15 Jan 2020 14:14:32 +0000
Message-ID: <77738.rc366896718@nixpkgs.nixlore.dev>
In-Reply-To: <77738.patch.984256e05c9c@nixpkgs.nixlore.dev>
References: <77738@nixpkgs.nixlore.dev> <77738.patch.984256e05c9c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77738#discussion_r366896718
X-GitHub-Login: teto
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

shouldn't upstream install the doc ? or provide a target `install-doc` ?
