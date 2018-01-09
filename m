From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dbeaver: inits at 4.3.2
Date: Tue, 09 Jan 2018 08:31:30 +0000
Message-ID: <33633.rc160342895@nixpkgs.nixlore.dev>
In-Reply-To: <33633.rc160331709@nixpkgs.nixlore.dev>
References: <33633@nixpkgs.nixlore.dev> <33633.rc160331709@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33633#discussion_r160342895
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/dbeaver/default.nix b/pkgs/applications/misc/dbeaver/default.nix
> @@ -0,0 +1,64 @@
> [...]
> +
> +    mkdir -p $out/share/pixmaps
> +    ln -s $out/dbeaver/icon.xpm $out/share/pixmaps/dbeaver.xpm
> +  '';
> +
> +  meta = with stdenv.lib; {
> +    homepage = https://dbeaver.jkiss.org;
> +    description = "Universal SQL Client for developers, SQL programmers, database administrators and analysts. Supports all popular databases: MySQL, PostgreSQL, MariaDB, SQLite, etc";

That's right for `longDescription`, but `description` must be short and fit on one line.
