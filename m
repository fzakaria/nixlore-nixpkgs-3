From: "jfrankenau" <jfrankenau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mpd service: Start when needed and harden
Date: Tue, 04 Jul 2017 07:58:45 +0000
Message-ID: <27055.rc125410541@nixpkgs.nixlore.dev>
In-Reply-To: <27055.rc125232999@nixpkgs.nixlore.dev>
References: <27055@nixpkgs.nixlore.dev> <27055.rc125232999@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27055#discussion_r125410541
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

You are right. I have removed the IPC socket for now. I couldn't find a client where the default is set to a local socket anyway. In the future we could add an option which allows to specify a path for it but I guess most people never even thought about using one.
