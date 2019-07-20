From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add spotifyd package and service
Date: Sat, 20 Jul 2019 11:42:58 +0000
Message-ID: <65092.rc305577189@nixpkgs.nixlore.dev>
In-Reply-To: <65092.patch.53841fcea9cb@nixpkgs.nixlore.dev>
References: <65092@nixpkgs.nixlore.dev> <65092.patch.53841fcea9cb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65092#discussion_r305577189
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/audio/spotifyd.nix b/nixos/modules/services/audio/spotifyd.nix
> @@ -0,0 +1,47 @@
> [...]
> +      description = "spotifyd, a Spotify playing daemon";
> +      serviceConfig = {
> +        ExecStart = "${pkgs.spotifyd}/bin/spotifyd --no-daemon --cache_path /var/lib/spotifyd --config ${spotifydConf}";
> +        Restart = "always";
> +        RestartSec = 12;
> +        DynamicUser = true;
> +        StateDirectory = "spotifyd";
> +        User = "spotifyd";

Not required. See comment below about `SupplementaryGroups`.
