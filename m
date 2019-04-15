From: "strager" <strager@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gettext: fix stdenv-darwin; remove Bison dependency
Date: Mon, 15 Apr 2019 02:54:25 +0000
Message-ID: <59553.rc275194349@nixpkgs.nixlore.dev>
In-Reply-To: <59553.rc275192624@nixpkgs.nixlore.dev>
References: <59553@nixpkgs.nixlore.dev> <59553.rc275192624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59553#discussion_r275194349
X-GitHub-Login: strager
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/gettext/default.nix b/pkgs/development/libraries/gettext/default.nix
> @@ -47,7 +48,7 @@ stdenv.mkDerivation rec {
>      sed -i -e "s/\(libgettextsrc_la_LDFLAGS = \)/\\1..\/gnulib-lib\/libxml_rpl.la /" gettext-tools/src/Makefile.in
>    '';
>  
> -  nativeBuildInputs = [ xz xz.bin bison automake115x autoconf];
> +  nativeBuildInputs = [ xz xz.bin automake115x autoconf];

Done in 9bc0d0efb7c11027139de24c1c415e694757bc8b..
