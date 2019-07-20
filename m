From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add spotifyd package and service
Date: Sat, 20 Jul 2019 08:44:43 +0000
Message-ID: <65092.rc305573231@nixpkgs.nixlore.dev>
In-Reply-To: <65092.rc305571536@nixpkgs.nixlore.dev>
References: <65092@nixpkgs.nixlore.dev> <65092.rc305571536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65092#discussion_r305573231
X-GitHub-Login: FRidh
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

I was not aware of the actual difference either, and just wanted you to consider it as I've seen we've been adding `network-online.target` in various places lately.
