From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add support for libgda on darwin
Date: Wed, 16 Oct 2019 10:13:32 +0000
Message-ID: <71200.rc335390602@nixpkgs.nixlore.dev>
In-Reply-To: <71200.patch.adc635f74e2d@nixpkgs.nixlore.dev>
References: <71200@nixpkgs.nixlore.dev> <71200.patch.adc635f74e2d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71200#discussion_r335390602
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libgda/default.nix b/pkgs/development/libraries/libgda/default.nix
> @@ -15,9 +15,17 @@ assert postgresSupport -> postgresql != null;
> [...]
> +  configureFlags = with stdenv.lib; [
> +    "--enable-gi-system-install=no"
> +    "--with-mysql=${if mysqlSupport then "yes" else "no"}"
> +    "--with-postgres=${if postgresSupport then "yes" else "no"}"
> +
> +    # macOS builds use the sqlite source code that comes with libgda,
> +    # as opposed to using the system or brewed sqlite3, which is not supported on macOS,
> +    # as mentioned in https://github.com/GNOME/libgda/blob/95eeca4b0470f347c645a27f714c62aa6e59f820/libgda/sqlite/README#L31

Here is a backup of the linked paper: https://web.archive.org/web/20100610151539/http://lattice.umiacs.umd.edu/files/functions_tr.pdf
