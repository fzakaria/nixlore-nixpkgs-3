From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] ntopng: 2.0 -> 3.8
Date: Wed, 06 Nov 2019 09:34:02 +0000
Message-ID: <72862.rc342994411@nixpkgs.nixlore.dev>
In-Reply-To: <72862.patch.99b8cc475952@nixpkgs.nixlore.dev>
References: <72862@nixpkgs.nixlore.dev> <72862.patch.99b8cc475952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72862#discussion_r342994411
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/ntopng/default.nix b/pkgs/tools/networking/ntopng/default.nix
> @@ -1,41 +1,44 @@
> [...]
> -    ./0002-Remove-requirement-to-have-writeable-callback-dir.patch
> -    ./0003-New-libpcap-defines-SOCKET.patch
>    ];
>  
> -  buildInputs = [ libpcap/* gnutls libgcrypt*/ libxml2 glib geoip geolite-legacy
> -    sqlite which autoreconfHook git pkgconfig groff curl json_c luajit zeromq
> +  buildInputs = [ libpcap/* gnutls libgcrypt*/ libxml2 libmaxminddb glib geoip geolite-legacy
> +    sqlite which autoreconfHook git pkgconfig groff curl json_c luajit zeromq mariadb readline80

`autoreconfHook` and `pkgconfig` belong in `nativeBuildInputs`. Maybe `which` and `groff` too?
\+ is `git` still necessary now that you fetch nDPI with nix fetchers?
