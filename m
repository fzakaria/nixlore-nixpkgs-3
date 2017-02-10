From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tsearch-extras: init at 0.2
Date: Fri, 10 Feb 2017 06:16:36 +0000
Message-ID: <22166.rc100476727@nixpkgs.nixlore.dev>
In-Reply-To: <22166.patch.8616c0d39194@nixpkgs.nixlore.dev>
References: <22166@nixpkgs.nixlore.dev> <22166.patch.8616c0d39194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22166#discussion_r100476727
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/sql/postgresql/tsearch_extras/default.nix b/pkgs/servers/sql/postgresql/tsearch_extras/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +    install -D ./{tsearch_extras--1.0.sql,tsearch_extras.control} -t $out/share/extension
> +  '';
> +
> +  meta = with stdenv.lib; {
> +    description = "The package provides a few PostgreSQL functions that allow you to get at lower-level data about full text search";
> +    homepage = https://github.com/zulip/tsearch_extras/;
> +    license = licenses.postgresql;
> +    maintainers = [ ];

Please specify yourself as maintainer or leave this out; the empty list is the default.
