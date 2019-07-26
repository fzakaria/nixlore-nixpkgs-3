From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mariadb: fix mytop script
Date: Fri, 26 Jul 2019 21:57:27 +0000
Message-ID: <64646.rc307922455@nixpkgs.nixlore.dev>
In-Reply-To: <64646.rc307183743@nixpkgs.nixlore.dev>
References: <64646@nixpkgs.nixlore.dev> <64646.rc307183743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64646#discussion_r307922455
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/sql/mariadb/default.nix b/pkgs/servers/sql/mariadb/default.nix
> @@ -181,6 +182,17 @@ everything = stdenv.mkDerivation (common // {
> [...]
>  
> +  postFixup =
> +    let
> +      mytopEnv = perl.withPackages (p: with p; [ DataDumper DBDmysql DBI TermReadKey ]);
> +    in
> +      # perlPackages.DBDmysql is broken on darwin
> +      optionalString (!stdenv.isDarwin) ''
> +        sed -i 's|/usr/bin/perl|${mytopEnv.interpreter}|' $out/bin/mytop

Thank you very much @Mic92! How does this newest revision look?
