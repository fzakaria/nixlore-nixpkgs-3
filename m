From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] php: fix darwin build
Date: Tue, 18 Oct 2016 19:34:20 +0000
Message-ID: <19655.rc83933006@nixpkgs.nixlore.dev>
In-Reply-To: <19655.rc83895646@nixpkgs.nixlore.dev>
References: <19655@nixpkgs.nixlore.dev> <19655.rc83895646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19655#discussion_r83933006
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/php/default.nix b/pkgs/development/interpreters/php/default.nix
> @@ -19,7 +19,8 @@ let
>  
>        enableParallelBuilding = true;
>  
> -      buildInputs = [ flex bison pkgconfig systemd ];
> +      buildInputs = [ flex bison pkgconfig ]
> +      ++ lib.optional stdenv.isLinux [systemd ];

`--with-fpm-systemd` apparently, which tells it to manage its fastcgi processes via systemd
