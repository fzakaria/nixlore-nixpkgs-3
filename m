From: "anderslundstedt" <anderslundstedt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add spotifyd package and service
Date: Sat, 20 Jul 2019 08:38:25 +0000
Message-ID: <65092.rc305573091@nixpkgs.nixlore.dev>
In-Reply-To: <65092.rc305571536@nixpkgs.nixlore.dev>
References: <65092@nixpkgs.nixlore.dev> <65092.rc305571536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65092#discussion_r305573091
X-GitHub-Login: anderslundstedt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/audio/spotifyd.nix b/nixos/modules/services/audio/spotifyd.nix
> @@ -0,0 +1,47 @@
> [...]
> +      };
> +    };
> +  };
> +
> +  config = mkIf cfg.enable {
> +    systemd.services.spotifyd = {
> +      wantedBy = [ "multi-user.target" ];
> +      after = [ "network.target" "sound.target" ];

Is there any particular reason we would want `network-online.target` instead of `network.target`?

As I did not know the difference between `network.target` and `network-online.target`, I did a quick search and found https://www.freedesktop.org/wiki/Software/systemd/NetworkTarget/ where they say this:


> It is strongly recommended not to pull in this target [network-online.target] too liberally: for example network server software should generally not pull this in (since server software generally is happy to accept local connections even before any routable network interface is up), its primary purpose is network client software that cannot operate without network.
