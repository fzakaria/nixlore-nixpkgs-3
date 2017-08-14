From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] services.mpd: allow configuring playlist directory
Date: Mon, 14 Aug 2017 12:58:52 +0000
Message-ID: <28252.rc132943724@nixpkgs.nixlore.dev>
In-Reply-To: <28252.patch.6ef2385deffb@nixpkgs.nixlore.dev>
References: <28252@nixpkgs.nixlore.dev> <28252.patch.6ef2385deffb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28252#discussion_r132943724
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/audio/mpd.nix b/nixos/modules/services/audio/mpd.nix
> @@ -153,7 +159,6 @@ in {
>  
>        preStart = ''
>          mkdir -p "${cfg.dataDir}" && chown -R ${cfg.user}:${cfg.group} "${cfg.dataDir}"
> -        mkdir -p "${playlistDir}" && chown -R ${cfg.user}:${cfg.group} "${playlistDir}"

Do you know if mpd creates the playlist directory if it doesn't exist yet?
