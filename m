From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dynomite: init at 0.6.15
Date: Sat, 24 Aug 2019 11:24:07 +0000
Message-ID: <67243.rc317354553@nixpkgs.nixlore.dev>
In-Reply-To: <67243.patch.3ae55a270016@nixpkgs.nixlore.dev>
References: <67243@nixpkgs.nixlore.dev> <67243.patch.3ae55a270016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67243#discussion_r317354553
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/cluster/dynomite.nix b/nixos/modules/services/cluster/dynomite.nix
> @@ -0,0 +1,60 @@
> [...]
> +
> +  config = mkIf cfg.enable {
> +    assertions = [{
> +      assertion = cfg.config != "";
> +      message = "You must provide dynomite.config.";
> +    }];
> +
> +    services.redis.enable = true;

Since `config` is of type `lines` we can't actually determine if the user wants a local `redis` server running or not.
