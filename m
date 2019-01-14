From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mesa: 18.1.7 -> 18.3.1 [backport]
Date: Mon, 14 Jan 2019 11:40:05 +0000
Message-ID: <53218.rc247461289@nixpkgs.nixlore.dev>
In-Reply-To: <53218.rc247361170@nixpkgs.nixlore.dev>
References: <53218@nixpkgs.nixlore.dev> <53218.rc247361170@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53218#discussion_r247461289
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/mesa/default.nix b/pkgs/development/libraries/mesa/default.nix
> @@ -89,29 +93,22 @@ let self = stdenv.mkDerivation {
>      ./symlink-drivers.patch
>      ./missing-includes.patch # dev_t needs sys/stat.h, time_t needs time.h, etc.-- fixes build w/musl
>      ./disk_cache-include-dri-driver-path-in-cache-key.patch
> -  ];
> +  ] ++ lib.optional stdenv.isDarwin ./darwin-clock-gettime.patch;

Ops, sorry.
