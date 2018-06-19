From: "gebner" <gebner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mpd: add NixOS tests
Date: Tue, 19 Jun 2018 19:16:30 +0000
Message-ID: <42118.rc196546518@nixpkgs.nixlore.dev>
In-Reply-To: <42118.rc196498054@nixpkgs.nixlore.dev>
References: <42118@nixpkgs.nixlore.dev> <42118.rc196498054@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42118#discussion_r196546518
X-GitHub-Login: gebner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/audio/mpd.nix b/nixos/modules/services/audio/mpd.nix
> @@ -166,6 +166,7 @@ in {
>        preStart = ''
>          mkdir -p "${cfg.dataDir}" && chown -R ${cfg.user}:${cfg.group} "${cfg.dataDir}"
>          mkdir -p "${cfg.playlistDirectory}" && chown -R ${cfg.user}:${cfg.group} "${cfg.playlistDirectory}"
> +        mkdir -p "${cfg.musicDirectory}" && chown -R ${cfg.user}:${cfg.group} "${cfg.musicDirectory}"

This would also break my configuration.  I have the music directory on a samba share and I don't want the owner to be changed to mpd (besides, chown would just fail with permission denied).
