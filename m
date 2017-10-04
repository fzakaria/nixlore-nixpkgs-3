From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] crystal: 0.23.0 -> 0.23.1
Date: Wed, 04 Oct 2017 07:39:25 +0000
Message-ID: <29966.rc142599319@nixpkgs.nixlore.dev>
In-Reply-To: <29966.rc142491597@nixpkgs.nixlore.dev>
References: <29966@nixpkgs.nixlore.dev> <29966.rc142491597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29966#discussion_r142599319
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/crystal/default.nix b/pkgs/development/compilers/crystal/default.nix
> @@ -38,44 +39,33 @@ stdenv.mkDerivation rec {
> [...]
> -
> -    cd crystal-${version}
> -    make release=1 PATH="../crystal-${version}-1/bin:$PATH"
> -    make doc
> +    export PATH="$(pwd)/../${prebuiltName}/bin:$PATH"
>    '';
>  
> +  makeFlags = [ "release=1" "all" "doc" ];

Thank you for the investigation!
