From: "0xABAB" <0xABAB@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mpd service: Start when needed and harden
Date: Tue, 04 Jul 2017 05:56:19 +0000
Message-ID: <27055.rc125393947@nixpkgs.nixlore.dev>
In-Reply-To: <27055.rc125232999@nixpkgs.nixlore.dev>
References: <27055@nixpkgs.nixlore.dev> <27055.rc125232999@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27055#discussion_r125393947
X-GitHub-Login: 0xABAB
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

This is more of a general problem, but hardcoding "/run/mpd/socket" here and in other places is a not a modular solution. 

It means that if I later want to add another service which is also called `mpd`, but does something completely different that I need to care about the existence of this particular service; something a well designed system would not require.
