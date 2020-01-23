From: "bricewge" <bricewge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] deluge 2.0.3 and libtorrentRasterbar 1.2.5
Date: Thu, 23 Jan 2020 09:02:27 +0000
Message-ID: <77762.rc369997121@nixpkgs.nixlore.dev>
In-Reply-To: <77762.patch.777840d502b0@nixpkgs.nixlore.dev>
References: <77762@nixpkgs.nixlore.dev> <77762.patch.777840d502b0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77762#discussion_r369997121
X-GitHub-Login: bricewge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libtorrent-rasterbar/1.2/default.nix b/pkgs/development/libraries/libtorrent-rasterbar/1.2/default.nix
> @@ -0,0 +1,52 @@
> [...]
> +    repo = "libtorrent";
> +    rev = "libtorrent-${formattedVersion}";
> +    sha256 = "0m1cvng7ihxy8p0d563kv4s4bqqzx1066zl4124zfnznsnxww0bf";
> +  };
> +
> +  enableParallelBuilding = true;
> +  nativeBuildInputs = [ automake autoconf libtool pkgconfig ];
> +  buildInputs = [ boostPython openssl zlib python libiconv geoip ncurses ];

`geoip` has been removed from libtorrent-rasterbar since 1.1: https://github.com/arvidn/libtorrent/blob/55460a60bc722f27d1300bddd9743d4d59492da7/include/libtorrent/session_handle.hpp#L550

Why the uses of `ncurses`? I can't find any reference to it in their repo?
