From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mariadb: fix mytop script
Date: Thu, 25 Jul 2019 08:53:49 +0000
Message-ID: <64646.rc307184825@nixpkgs.nixlore.dev>
In-Reply-To: <64646.rc307183743@nixpkgs.nixlore.dev>
References: <64646@nixpkgs.nixlore.dev> <64646.rc307183743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64646#discussion_r307184825
X-GitHub-Login: Mic92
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

Also using `wrapProgramInPlace` from `makeWrapper` to extend `PATH` is the better option to add `less` and `more` over sed. Looking at the code only either less or more is required. I would go for less.
