From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dynomite: init at 0.6.15
Date: Sun, 25 Aug 2019 11:42:06 +0000
Message-ID: <67243.rc317394239@nixpkgs.nixlore.dev>
In-Reply-To: <67243.patch.3ae55a270016@nixpkgs.nixlore.dev>
References: <67243@nixpkgs.nixlore.dev> <67243.patch.3ae55a270016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67243#discussion_r317394239
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/cluster/dynomite.nix b/nixos/modules/services/cluster/dynomite.nix
> @@ -0,0 +1,59 @@
> +{ config, pkgs, lib, ... }:
> +
> +with lib;
> +let

Maybe you could add something like this to your `let`:
```
redisLocal = any (value: value == "localhost:${config.services.redis.port}") cfg.settings.servers;
```

And then you could conditionally enable `redis` as well as conditionally add it as a dependency to your systemd unit.

On a side note I might personally be inclined to add `servers` as a separate nixos option because it is so central to what this service does... but you certainly don't need to do that, and that option could be added at a later time if found to be valuable.
