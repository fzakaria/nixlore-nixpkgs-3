From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tsearch-extras: init at 0.2
Date: Sat, 11 Feb 2017 19:40:06 +0000
Message-ID: <22166.rc100675086@nixpkgs.nixlore.dev>
In-Reply-To: <22166.patch.8616c0d39194@nixpkgs.nixlore.dev>
References: <22166@nixpkgs.nixlore.dev> <22166.patch.8616c0d39194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22166#discussion_r100675086
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/sql/postgresql/tsearch_extras/default.nix b/pkgs/servers/sql/postgresql/tsearch_extras/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +    install -D ./{tsearch_extras--1.0.sql,tsearch_extras.control} -t $out/share/extension
> +  '';
> +
> +  meta = with stdenv.lib; {
> +    description = "Provides a few PostgreSQL functions for a lower-level data full text search.";
> +    homepage = https://github.com/zulip/tsearch_extras/;
> +    license = licenses.postgresql;
> +    maintainers = [ DerTim1 ];

I suspect this'll fail to evaluate, probably needs either `with maintainers` or `[ maintainers.DerTim1 ]`.
