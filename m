From: "matthiasbeyer" <matthiasbeyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add mpdscribble service
Date: Sun, 05 Nov 2017 10:51:28 +0000
Message-ID: <23660.rc148954085@nixpkgs.nixlore.dev>
In-Reply-To: <23660.rc148940766@nixpkgs.nixlore.dev>
References: <23660@nixpkgs.nixlore.dev> <23660.rc148940766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23660#discussion_r148954085
X-GitHub-Login: matthiasbeyer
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

What do you mean?

Also: This PR is stalled too long, but I can't get it finished... am starting `mpdscribble` after each boot by hand (which is ugly and sometimes I forget it)... so if someone wants to take this and finish it: feel free!
