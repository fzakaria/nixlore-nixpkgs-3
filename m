From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add mpdscribble service
Date: Thu, 09 Mar 2017 13:45:51 +0000
Message-ID: <23660.rc105165522@nixpkgs.nixlore.dev>
In-Reply-To: <23660.patch.bcb04625a0e8@nixpkgs.nixlore.dev>
References: <23660@nixpkgs.nixlore.dev> <23660.patch.bcb04625a0e8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23660#discussion_r105165522
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/mpdscribble.nix b/nixos/modules/services/misc/mpdscribble.nix
> @@ -0,0 +1,292 @@
> [...]
> +  config = mkIf cfg.enable {
> +      systemd.services.mpdscribble = {
> +        after                   = [ "network.target" ];
> +        description             = "mpdscribble mpd scrobble client";
> +        wantedBy                = "multi-user.target";
> +        path                    = [ pkgs.mpdscribble ];
> +        User                    = "mpdscribble";
> +        Type                    = "oneshot";

This is a daemon, right? If yes, I would remove `Type` here (`simple` is the default value).
