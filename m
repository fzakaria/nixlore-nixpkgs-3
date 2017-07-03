From: "jfrankenau" <jfrankenau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mpd service: Start when needed and harden
Date: Mon, 03 Jul 2017 10:15:13 +0000
Message-ID: <27055.rc125256369@nixpkgs.nixlore.dev>
In-Reply-To: <27055.rc125232999@nixpkgs.nixlore.dev>
References: <27055@nixpkgs.nixlore.dev> <27055.rc125232999@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27055#discussion_r125256369
X-GitHub-Login: jfrankenau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/audio/mpd.nix b/nixos/modules/services/audio/mpd.nix
> @@ -123,10 +133,24 @@ in {
> [...]
>  
> +    systemd.sockets.mpd = mkIf cfg.startWhenNeeded {
> +      description = "Music Player Daemon Socket";
> +      wantedBy = [ "sockets.target" ];
> +      listenStreams = [
> +        "/run/mpd/socket"
> +        "${cfg.network.listenAddress}:${toString cfg.network.port}"
> +      ];

I have now and the upstream MPD socket file does the same. I decided to use `/var/run/mpd/socket` to use the same location MPD uses.

While testing I noticed that `any` for `listenAddress` needed to be handled with care in the systemd socket file which is fixed now.
