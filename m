From: "casey" <casey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] services.mpd: allow configuring playlist directory
Date: Tue, 15 Aug 2017 05:41:00 +0000
Message-ID: <28252.rc133119975@nixpkgs.nixlore.dev>
In-Reply-To: <28252.rc132943724@nixpkgs.nixlore.dev>
References: <28252@nixpkgs.nixlore.dev> <28252.rc132943724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28252#discussion_r133119975
X-GitHub-Login: casey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/audio/mpd.nix b/nixos/modules/services/audio/mpd.nix
> @@ -153,7 +159,6 @@ in {
>  
>        preStart = ''
>          mkdir -p "${cfg.dataDir}" && chown -R ${cfg.user}:${cfg.group} "${cfg.dataDir}"
> -        mkdir -p "${playlistDir}" && chown -R ${cfg.user}:${cfg.group} "${playlistDir}"

Looks like it doesn't, I'll re-add that line.
