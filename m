From: "0xABAB" <0xABAB@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mpd service: Create playlist directory
Date: Fri, 30 Jun 2017 23:22:06 +0000
Message-ID: <26990.rc125145894@nixpkgs.nixlore.dev>
In-Reply-To: <26990.patch.0dd204ebfe55@nixpkgs.nixlore.dev>
References: <26990@nixpkgs.nixlore.dev> <26990.patch.0dd204ebfe55@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26990#discussion_r125145894
X-GitHub-Login: 0xABAB
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/audio/mpd.nix b/nixos/modules/services/audio/mpd.nix
> @@ -126,7 +128,10 @@ in {
>        description = "Music Player Daemon";
>        wantedBy = [ "multi-user.target" ];
>  
> -      preStart = "mkdir -p ${cfg.dataDir} && chown -R ${cfg.user}:${cfg.group} ${cfg.dataDir}";
> +      preStart = ''
> +        mkdir -p ${cfg.dataDir} && chown -R ${cfg.user}:${cfg.group} ${cfg.dataDir}

Add ""s on multiple lines.
