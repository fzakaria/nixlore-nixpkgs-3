From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] exult: 1.4.9rc1 -> 1.5.0git
Date: Wed, 04 Mar 2020 08:12:33 +0000
Message-ID: <74962.rc387504675@nixpkgs.nixlore.dev>
In-Reply-To: <74962.patch.e3d7877cec4b@nixpkgs.nixlore.dev>
References: <74962@nixpkgs.nixlore.dev> <74962.patch.e3d7877cec4b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74962#discussion_r387504675
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/exult/default.nix b/pkgs/games/exult/default.nix
> @@ -12,35 +12,30 @@ let
> [...]
> -  configureFlags = [ "--disable-tools" ];
> +  preConfigure = "./autogen.sh";
>  
> -  patches =
> -    [ # Arch Linux patch set.
> -      ./arch.patch
> -    ];
> +  configureFlags = [ "--disable-tools" ];

This seems like an interesting feature. Could you perhaps add a `enableTools` to the derivation's arguments and use `lib.optionals` here?
