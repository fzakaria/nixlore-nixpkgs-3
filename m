From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mbedtls: cmake&ninja, threading, clean-up; hiawatha: options, Nix mbedtls
Date: Tue, 19 Jun 2018 18:37:21 +0000
Message-ID: <41722.rc196535278@nixpkgs.nixlore.dev>
In-Reply-To: <41722.patch.ea083f26f2fd@nixpkgs.nixlore.dev>
References: <41722@nixpkgs.nixlore.dev> <41722.patch.ea083f26f2fd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41722#discussion_r196535278
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/http/hiawatha/default.nix b/pkgs/servers/http/hiawatha/default.nix
> @@ -27,28 +29,30 @@ stdenv.mkDerivation rec {
> [...]
> -    ( if enableRproxy then "-DENABLE_RPROXY=on" else "-DENABLE_RPROXY=off" )
> -    ( if enableTomahawk then "-DENABLE_TOMAHAWK=on" else "-DENABLE_TOMAHAWK=off" )
> -    ( if enableXSLT then "-DENABLE_XSLT=on" else "-DENABLE_XSLT=off" )
> -    ( if enableToolkit then "-DENABLE_TOOLKIT=on" else "-DENABLE_TOOLKIT=off" )
> +    ( if enableCache     then "-DENABLE_CACHE=on"       else "-DENABLE_CACHE=off"       )
> +    ( if enableIpV6      then "-DENABLE_IPV6=on"        else "-DENABLE_IPV6=off"        )
> +    ( if enableTls       then "-DENABLE_TLS=on"         else "-DENABLE_TLS=off"         )
> +    ( if enableSystemTls then "-DUSE_SYSTEM_MBEDTLS=on" else "-DUSE_SYSTEM_MBEDTLS=off" )

Adding it again because it was [collapsed](https://github.com/NixOS/nixpkgs/pull/41722#discussion_r194234357) by GitHub, we should always build with system libraries.
