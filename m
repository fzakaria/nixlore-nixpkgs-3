From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dynomite: init at 0.6.15
Date: Sat, 24 Aug 2019 11:26:46 +0000
Message-ID: <67243.rc317354607@nixpkgs.nixlore.dev>
In-Reply-To: <67243.patch.3ae55a270016@nixpkgs.nixlore.dev>
References: <67243@nixpkgs.nixlore.dev> <67243.patch.3ae55a270016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67243#discussion_r317354607
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/cluster/dynomite.nix b/nixos/modules/services/cluster/dynomite.nix
> @@ -0,0 +1,60 @@
> [...]
> +    services.redis.enable = true;
> +    systemd.services.dynomite = {
> +      description = "Dynomite";
> +      wantedBy = [ "multi-user.target" ];
> +      after = ["network.target" "redis.service" ];
> +      requires = [ "redis.service" ];
> +
> +      serviceConfig = {

Without the use of `DynamicUser` or `User` and `Group` defined this will run as `root`.
