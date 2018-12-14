From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fltrator : init at 2.3
Date: Fri, 14 Dec 2018 11:17:56 +0000
Message-ID: <52021.rc241722081@nixpkgs.nixlore.dev>
In-Reply-To: <52021.patch.5eb428e355b9@nixpkgs.nixlore.dev>
References: <52021@nixpkgs.nixlore.dev> <52021.patch.5eb428e355b9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52021#discussion_r241722081
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/fltrator/default.nix b/pkgs/games/fltrator/default.nix
> @@ -0,0 +1,45 @@
> +{ stdenv, fetchurl, unzip, fltk, which, libjpeg }:
> +
> +stdenv.mkDerivation rec {
> +  name = "fltrator-${version}";
> +  version = "2.3";
> +  src = fetchurl {
> +    url = "https://sourceforge.net/projects/fltrator/files/v${version}/fltrator-${version}-code.zip/download";

Try `mirror://sourceforge/fltrator/fltrator-${version}-code.zip`
