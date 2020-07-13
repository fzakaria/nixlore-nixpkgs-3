From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gcstar: init at 1.7.2 + perl package dependencies
Date: Mon, 13 Jul 2020 14:25:40 +0000
Message-ID: <83021.rc453688592@nixpkgs.nixlore.dev>
In-Reply-To: <83021.patch.e672a6511276@nixpkgs.nixlore.dev>
References: <83021@nixpkgs.nixlore.dev> <83021.patch.e672a6511276@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83021#discussion_r453688592
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
> @@ -13446,6 +13460,43 @@ let
> [...]
> +    propagatedBuildInputs = [ CompressZlib ExtUtilsMakeMaker ];
> +    unpackPhase= ''
> +      unzip $src
> +      cd MP3-Tag-1.15
> +      substituteInPlace Makefile.PL --replace "'PL_FILES'" "#'PL_FILES'"
> +    '';
> +    fixupPhase = ''
> +      perl data_pod.PL PERL5LIB:$PERL5LIB

Maybe also move to `postFixup` so that this does not silently break them (see https://github.com/NixOS/nixpkgs/issues/56785#issuecomment-469034978)?
