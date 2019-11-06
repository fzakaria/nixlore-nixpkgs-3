From: "avdv" <avdv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] ntopng: 2.0 -> 3.8
Date: Wed, 06 Nov 2019 14:15:35 +0000
Message-ID: <72862.rc343116830@nixpkgs.nixlore.dev>
In-Reply-To: <72862.rc342994411@nixpkgs.nixlore.dev>
References: <72862@nixpkgs.nixlore.dev> <72862.rc342994411@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72862#discussion_r343116830
X-GitHub-Login: avdv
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

> `autoreconfHook` and `pkgconfig` belong in `nativeBuildInputs`. Maybe `which` and `groff` too?

Changed.

> is git still necessary now that you fetch nDPI with nix fetchers?

The configure script calls git in order to determine the commit hash, but this fails anyway, expectedly:
```
fatal: not a git repository (or any parent up to mount point /)
```
I removed it, so now the error / warning is different:
```
./configure: line 3845: git: command not found
```
