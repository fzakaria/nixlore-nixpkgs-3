From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dbeaver: inits at 4.3.2
Date: Tue, 09 Jan 2018 07:03:26 +0000
Message-ID: <33633.rc160330602@nixpkgs.nixlore.dev>
In-Reply-To: <33633.patch.a4d529d36f43@nixpkgs.nixlore.dev>
References: <33633@nixpkgs.nixlore.dev> <33633.patch.a4d529d36f43@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33633#discussion_r160330602
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/dbeaver/default.nix b/pkgs/applications/misc/dbeaver/default.nix
> @@ -0,0 +1,64 @@
> [...]
> +    ln -s $out/dbeaver/icon.xpm $out/share/pixmaps/dbeaver.xpm
> +  '';
> +
> +  meta = with stdenv.lib; {
> +    homepage = https://dbeaver.jkiss.org;
> +    description = "Universal SQL Client for developers, SQL programmers, database administrators and analysts. Supports all popular databases: MySQL, PostgreSQL, MariaDB, SQLite, etc";
> +    license = licenses.asl20;
> +    platforms = platforms.linux;

This is probably too permissive right now since you stated earlier that it only works on `x86_64-linux`.
