From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dynomite: init at 0.6.15
Date: Sat, 12 Oct 2019 21:51:33 +0000
Message-ID: <67243.rc334254575@nixpkgs.nixlore.dev>
In-Reply-To: <67243.patch.3ae55a270016@nixpkgs.nixlore.dev>
References: <67243@nixpkgs.nixlore.dev> <67243.patch.3ae55a270016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67243#discussion_r334254575
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/cluster/dynomite.nix b/nixos/modules/services/cluster/dynomite.nix
> @@ -0,0 +1,62 @@
> [...]
> +
> +    services.redis.enable = local_redis;
> +
> +    systemd.services.dynomite = {
> +      description = "Dynomite";
> +      wantedBy = [ "multi-user.target" ];
> +      after = [ "network.target" (optionalString local_redis "redis.service") ];
> +      requires = [ (optionalString local_redis "redis.service") ];

`requires = lib.optional local_redis "redis.service";`
