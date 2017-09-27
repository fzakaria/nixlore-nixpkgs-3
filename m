From: "lassulus" <lassulus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bitcoin-abc: init at 0.15.0
Date: Wed, 27 Sep 2017 19:07:00 +0000
Message-ID: <29858.rc141439140@nixpkgs.nixlore.dev>
In-Reply-To: <29858.rc141383044@nixpkgs.nixlore.dev>
References: <29858@nixpkgs.nixlore.dev> <29858.rc141383044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29858#discussion_r141439140
X-GitHub-Login: lassulus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/altcoins/bitcoin-abc.nix b/pkgs/applications/altcoins/bitcoin-abc.nix
> @@ -0,0 +1,41 @@
> [...]
> +
> +  nativeBuildInputs = [ pkgconfig autoreconfHook ];
> +  buildInputs = [ openssl db48 boost zlib
> +                  miniupnpc utillinux protobuf libevent ]
> +                  ++ optionals withGui [ qt4 qrencode ];
> +
> +  configureFlags = [ "--with-boost-libdir=${boost.out}/lib" ]
> +                     ++ optionals withGui [ "--with-gui=qt4" ];

can't get it to work
```
configure: error: LRELEASE not found
```
