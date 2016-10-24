From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openldap: enable module support
Date: Mon, 24 Oct 2016 08:43:43 +0000
Message-ID: <19288.rc84642561@nixpkgs.nixlore.dev>
In-Reply-To: <19288.rc84573334@nixpkgs.nixlore.dev>
References: <19288@nixpkgs.nixlore.dev> <19288.rc84573334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19288#discussion_r84642561
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/openldap/default.nix b/pkgs/development/libraries/openldap/default.nix
> @@ -13,12 +15,17 @@ stdenv.mkDerivation rec {
> [...]
> +    ;
>  
>    configureFlags =
>      [ "--enable-overlays"
>        "--disable-dependency-tracking"   # speeds up one-time build
> -    ] ++ stdenv.lib.optional (openssl == null) "--without-tls"
> +    ]
> +      ++ stdenv.lib.optional enableModules [ "--enable-modules" "LDFLAGS=-L$out/lib" ]

Yes, but I don't think it will be used, if you put it here.
I think it was not necessary for me.
