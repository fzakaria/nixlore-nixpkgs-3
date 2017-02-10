From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tsearch-extras: init at 0.2
Date: Fri, 10 Feb 2017 06:17:28 +0000
Message-ID: <22166.rc100476781@nixpkgs.nixlore.dev>
In-Reply-To: <22166.rc100476695@nixpkgs.nixlore.dev>
References: <22166@nixpkgs.nixlore.dev> <22166.rc100476695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22166#discussion_r100476781
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/sql/postgresql/tsearch_extras/default.nix b/pkgs/servers/sql/postgresql/tsearch_extras/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +  installPhase = ''
> +    mkdir -p $out/bin
> +    install -D tsearch_extras.so -t $out/lib/
> +    install -D ./{tsearch_extras--1.0.sql,tsearch_extras.control} -t $out/share/extension
> +  '';
> +
> +  meta = with stdenv.lib; {
> +    description = "The package provides a few PostgreSQL functions that allow you to get at lower-level data about full text search";

Also consider that the description must be short and to the point so that they render nicely in console output and the like; details go in `longDescription`.
