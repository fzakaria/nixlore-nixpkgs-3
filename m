From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Gnome 3.32
Date: Sun, 17 Mar 2019 02:15:53 +0000
Message-ID: <57027.rc266221503@nixpkgs.nixlore.dev>
In-Reply-To: <57027.patch.c53f331a78cf@nixpkgs.nixlore.dev>
References: <57027@nixpkgs.nixlore.dev> <57027.patch.c53f331a78cf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57027#discussion_r266221503
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/gnome-3/apps/gnome-weather/default.nix b/pkgs/desktops/gnome-3/apps/gnome-weather/default.nix
> @@ -1,29 +1,24 @@
> [...]
>    ];
>  
> -  # The .service file isn't wrapped with the correct environment
> -  # so misses GIR files when started. By re-pointing from the gjs
> -  # entry point to the wrapped binary we get back to a wrapped
> -  # binary.
> -  preConfigure = ''
> -    substituteInPlace "data/org.gnome.Weather.Application.service.in" \

This service was just renamed to `org.gnome.Weather`. Do we really not need it any more? I do not see any related changes.
