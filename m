From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mpd: add NixOS tests
Date: Tue, 19 Jun 2018 16:40:35 +0000
Message-ID: <42118.rc196498054@nixpkgs.nixlore.dev>
In-Reply-To: <42118@nixpkgs.nixlore.dev>
References: <42118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42118#discussion_r196498054
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/audio/mpd.nix b/nixos/modules/services/audio/mpd.nix
> @@ -166,6 +166,7 @@ in {
>        preStart = ''
>          mkdir -p "${cfg.dataDir}" && chown -R ${cfg.user}:${cfg.group} "${cfg.dataDir}"
>          mkdir -p "${cfg.playlistDirectory}" && chown -R ${cfg.user}:${cfg.group} "${cfg.playlistDirectory}"
> +        mkdir -p "${cfg.musicDirectory}" && chown -R ${cfg.user}:${cfg.group} "${cfg.musicDirectory}"

Not sure if this is really what we want because mpd doesn't touch files in the music directory in contrast to the data and playlist directories. For instance, in my case, the music directory is managed by other services which need to drop music in there.
