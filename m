From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] mariadb: 10.3.15 -> 10.3.17
Date: Fri, 21 Jun 2019 17:38:00 +0000
Message-ID: <63355.rc296329993@nixpkgs.nixlore.dev>
In-Reply-To: <63355.rc296328531@nixpkgs.nixlore.dev>
References: <63355@nixpkgs.nixlore.dev> <63355.rc296328531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63355#discussion_r296329993
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/sql/mariadb/cmake-libmariadb-includedir.patch b/pkgs/servers/sql/mariadb/cmake-libmariadb-includedir.patch
> @@ -0,0 +1,34 @@
> [...]
> +@@ -6,7 +6,7 @@
> + #  Dan Nicholson’s Guide to pkg-config (http://www.freedesktop.org/wiki/Software/pkg-config/)
> + #
> + 
> +-prefix=@CMAKE_INSTALL_PREFIX@
> ++prefix=@CMAKE_INSTALL_PREFIX_DEV@
> + includedir=${prefix}/@INSTALL_INCLUDEDIR@/@SUFFIX_INSTALL_DIR@
> + libdir=${prefix}/@INSTALL_LIBDIR@/@SUFFIX_INSTALL_DIR@

These files are used to build other packages. Checked by file structure in mariad connector-c.
Packages mariadb-server-dev = mariadb-client-dev = mariadb-connector-c
