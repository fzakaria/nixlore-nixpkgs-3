From: "sifmelcara" <sifmelcara@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] crystal: 0.23.0 -> 0.23.1
Date: Tue, 03 Oct 2017 18:57:57 +0000
Message-ID: <29966.rc142491597@nixpkgs.nixlore.dev>
In-Reply-To: <29966.patch.766ede06da2c@nixpkgs.nixlore.dev>
References: <29966@nixpkgs.nixlore.dev> <29966.patch.766ede06da2c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29966#discussion_r142491597
X-GitHub-Login: sifmelcara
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

Add "CRYSTAL_CONFIG_VERSION=${version}" to makeFlags seems to fix the issue.
