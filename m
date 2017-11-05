From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add mpdscribble service
Date: Sun, 05 Nov 2017 11:03:40 +0000
Message-ID: <23660.rc148954301@nixpkgs.nixlore.dev>
In-Reply-To: <23660.rc148940766@nixpkgs.nixlore.dev>
References: <23660@nixpkgs.nixlore.dev> <23660.rc148940766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23660#discussion_r148954301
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

I mean, you configure a proxy, but there is a system-wide proxy configuration variable.

I am not using `mpd` at all, I just hoped to merge a random sample of long-standing PRs.
