From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libgnurl: 7.54.1 -> 7.61.1.
Date: Mon, 22 Oct 2018 15:04:25 +0000
Message-ID: <48792.rc227015562@nixpkgs.nixlore.dev>
In-Reply-To: <48792.patch.bf9412fe9700@nixpkgs.nixlore.dev>
References: <48792@nixpkgs.nixlore.dev> <48792.patch.bf9412fe9700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48792#discussion_r227015562
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libgnurl/default.nix b/pkgs/development/libraries/libgnurl/default.nix
> @@ -1,38 +1,30 @@
> [...]
> -  buildInputs = [ perl gnutls gss openssl zlib libidn ];
> -
> -  preConfigure = ''
> -    sed -e 's|/usr/bin|/no-such-path|g' -i.bak configure
> -  '';
> +  nativeBuildInputs = [ libtool groff perl pkgconfig python2 ];
> +    
> +  buildInputs = [ gnutls zlib libidn ];

Looks like IDN support doesn't work with `libidn` anymore, see the configure log. You need `libidn2` instead (and this requires `libunistring` as well).

Also I suggest to add  `nghttp2` here to enable HTTP2 support.
