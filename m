From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/redis: add requirePassFile option
Date: Mon, 17 Feb 2020 10:57:17 +0000
Message-ID: <80032.rc380114489@nixpkgs.nixlore.dev>
In-Reply-To: <80032.rc379883743@nixpkgs.nixlore.dev>
References: <80032@nixpkgs.nixlore.dev> <80032.rc379883743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80032#discussion_r380114489
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/databases/redis.nix b/nixos/modules/services/databases/redis.nix
> @@ -208,21 +222,26 @@ in
> [...]
> -          Type = "notify";
> -          User = "redis";
> -        };
> -      };
> +      preStart = ''
> +        install -m 600 ${redisConfig} /run/redis/redis.conf
> +      '' + optionalString (cfg.requirePassFile != null) ''
> +        password=$(cat ${escapeShellArg cfg.requirePassFile})

Yes. `$(cat "${cfg.requirePassFile}")` could in theory be a problem if requirePassFile contains a `"`. Should ignore this case?
