From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Disable nscd caching
Date: Wed, 14 Nov 2018 17:22:54 +0000
Message-ID: <50316.rc233543009@nixpkgs.nixlore.dev>
In-Reply-To: <50316.patch.1d5f4cbb7849@nixpkgs.nixlore.dev>
References: <50316@nixpkgs.nixlore.dev> <50316.patch.1d5f4cbb7849@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50316#discussion_r233543009
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/system/nscd.conf b/nixos/modules/services/system/nscd.conf
> @@ -4,24 +4,24 @@ paranoia                no
> [...]
>  check-files             group           yes
>  persistent              group           no
>  shared                  group           yes
>  
>  enable-cache            hosts           yes
>  positive-time-to-live   hosts           600
> -negative-time-to-live   hosts           5
> +negative-time-to-live   hosts           0

I wonder if we at least should backport this one, since it can be quiet annoying if websites do not load correctly after connecting to a hotspot.
