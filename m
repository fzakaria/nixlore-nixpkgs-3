From: "bricewge" <bricewge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] deluge 2.0.3 and libtorrentRasterbar 1.2.5
Date: Thu, 23 Jan 2020 11:53:37 +0000
Message-ID: <77762.rc370075115@nixpkgs.nixlore.dev>
In-Reply-To: <77762.patch.777840d502b0@nixpkgs.nixlore.dev>
References: <77762@nixpkgs.nixlore.dev> <77762.patch.777840d502b0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77762#discussion_r370075115
X-GitHub-Login: bricewge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libtorrent-rasterbar/1.2/default.nix b/pkgs/development/libraries/libtorrent-rasterbar/1.2/default.nix
> @@ -0,0 +1,52 @@
> [...]
> +
> +  configureFlags = [
> +    "--enable-python-binding"
> +    "--with-libgeoip=system"
> +    "--with-libiconv=yes"
> +    "--with-boost=${boostPython.dev}"
> +    "--with-boost-libdir=${boostPython.out}/lib"
> +    "--with-libiconv=yes"

`"--with-libiconv=yes"` duplicated, libtorrent-rasterbar-1.1 has the same typo.
