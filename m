From: "lukeadams" <lukeadams@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/24] Gnuradio: Enable Darwin Support
Date: Wed, 22 Nov 2017 22:54:43 +0000
Message-ID: <27344.rc152696299@nixpkgs.nixlore.dev>
In-Reply-To: <27344.rc152690849@nixpkgs.nixlore.dev>
References: <27344@nixpkgs.nixlore.dev> <27344.rc152690849@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27344#discussion_r152696299
X-GitHub-Login: lukeadams
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/qwt/6_qt4.nix b/pkgs/development/libraries/qwt/6_qt4.nix
> @@ -18,6 +18,13 @@ stdenv.mkDerivation rec {
>      sed -e "s|QWT_INSTALL_PREFIX.*=.*|QWT_INSTALL_PREFIX = $out|g" -i qwtconfig.pri
>    '';
>  
> +  # qwt.framework output includes a relative reference to itself, which breaks dependents
> +  fixupPhase =

👍
