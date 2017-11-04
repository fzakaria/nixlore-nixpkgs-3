From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add mpdscribble service
Date: Sat, 04 Nov 2017 20:40:00 +0000
Message-ID: <23660.rc148940766@nixpkgs.nixlore.dev>
In-Reply-To: <23660.patch.bcb04625a0e8@nixpkgs.nixlore.dev>
References: <23660@nixpkgs.nixlore.dev> <23660.patch.bcb04625a0e8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23660#discussion_r148940766
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/mpdscribble.nix b/nixos/modules/services/misc/mpdscribble.nix
> @@ -0,0 +1,288 @@
> [...]
> +      '' else "";
> +
> +  cfgFile = pkgs.writeText "mpdscribble.conf" ''
> +## mpdscribble - an audioscrobbler for the Music Player Daemon.
> +## http://mpd.wikia.com/wiki/Client:mpdscribble
> +
> +# HTTP proxy URL.
> +${if isNull cfg.proxy then "" else "proxy = ${cfg.proxy}"}

Is it deliberate that you do not use `networking.proxy`?
