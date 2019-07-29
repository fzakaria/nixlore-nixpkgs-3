From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] mpd: nixos module support for standard users
Date: Mon, 29 Jul 2019 10:34:52 +0000
Message-ID: <62771.rc308162432@nixpkgs.nixlore.dev>
In-Reply-To: <62771.patch.ec0d7628d01e@nixpkgs.nixlore.dev>
References: <62771@nixpkgs.nixlore.dev> <62771.patch.ec0d7628d01e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62771#discussion_r308162432
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/audio/mpd.nix b/nixos/modules/services/audio/mpd.nix
> @@ -136,67 +144,73 @@ in {
> [...]
> +
> +    systemd.packages = with pkgs; [ mpd ];
> +
> +    systemd.sockets.mpd = mkIf cfg.startSystemWide {
> +      inherit description listenStreams wantedBy;
> +    };
> +
> +    systemd.user.sockets.mpd = mkIf (!cfg.startSystemWide) {

It might help to comment on what's going on with these sockets as it isn't immediately obvious how this works in conjunction with your addition to `systemd.packages`.
