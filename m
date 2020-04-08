From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] deluge 2.0.3 and libtorrentRasterbar 1.2.5
Date: Wed, 08 Apr 2020 17:37:17 +0000
Message-ID: <77762.rc405697867@nixpkgs.nixlore.dev>
In-Reply-To: <77762.rc369997121@nixpkgs.nixlore.dev>
References: <77762@nixpkgs.nixlore.dev> <77762.rc369997121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77762#discussion_r405697867
X-GitHub-Login: ghost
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

ncurses is required for the configure checks to succeed when building with python3. I have removed geoip from both versions and confirmed in the output binaries that nothing changed.
