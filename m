From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lynx: Fix SSL, widec support
Date: Sat, 27 May 2017 19:12:52 +0000
Message-ID: <26134.rc118827203@nixpkgs.nixlore.dev>
In-Reply-To: <26134.rc118812277@nixpkgs.nixlore.dev>
References: <26134@nixpkgs.nixlore.dev> <26134.rc118812277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26134#discussion_r118827203
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/lynx/default.nix b/pkgs/applications/networking/browsers/lynx/default.nix
> @@ -13,10 +13,9 @@ stdenv.mkDerivation rec {
> [...]
>    };
>  
> -  configureFlags = []
> -    ++ stdenv.lib.optionals sslSupport [ "--with-ssl=${openssl.dev}" ];
> +  configureFlags = stdenv.lib.optionals sslSupport [ "--with-ssl" ];
>  
> -  buildInputs = [ ncurses gzip ];
> +  buildInputs = [ ncurses gzip ] ++ stdenv.lib.optionals sslSupport [ openssl.dev pkgconfig ];

Eep, of course. Will fix thanks!
