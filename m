From: "midchildan" <midchildan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mirakurun: init at 3.3.0
Date: Tue, 11 Aug 2020 04:55:47 +0000
Message-ID: <48740.rc468326071@nixpkgs.nixlore.dev>
In-Reply-To: <48740.rc468302047@nixpkgs.nixlore.dev>
References: <48740@nixpkgs.nixlore.dev> <48740.rc468302047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48740#discussion_r468326071
X-GitHub-Login: midchildan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/video/mirakurun.nix b/nixos/modules/services/video/mirakurun.nix
> @@ -0,0 +1,153 @@
> [...]
> +        };
> +
> +        restartTriggers = let
> +          getconf = target: config.environment.etc."mirakurun/${target}.yml".source;
> +          targets = [
> +            "server"
> +          ] ++ optionals (cfg.tunerSettings != null) [ "tuners" ]
> +            ++ optionals (cfg.channelSettings != null) [ "channels" ];

Thanks, I've fixed it to use `optional` instead.
