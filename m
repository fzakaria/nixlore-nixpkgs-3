From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mpd service: Start when needed and harden
Date: Mon, 03 Jul 2017 08:25:19 +0000
Message-ID: <27055.rc125232999@nixpkgs.nixlore.dev>
In-Reply-To: <27055.patch.c4528eb4cce4@nixpkgs.nixlore.dev>
References: <27055@nixpkgs.nixlore.dev> <27055.patch.c4528eb4cce4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27055#discussion_r125232999
X-GitHub-Login: Mic92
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

Just to be sure: Did you test that mpd pick up multiple sockets, when passed via socket activation?
