From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dynomite: init at 0.6.15
Date: Fri, 20 Sep 2019 20:52:53 +0000
Message-ID: <67243.rc326799030@nixpkgs.nixlore.dev>
In-Reply-To: <67243.rc322955983@nixpkgs.nixlore.dev>
References: <67243@nixpkgs.nixlore.dev> <67243.rc322955983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67243#discussion_r326799030
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/cluster/dynomite.nix b/nixos/modules/services/cluster/dynomite.nix
> @@ -0,0 +1,82 @@
> [...]
> +    #services.redis.enable = any (value: value == "127.0.0.1:${toString config.services.redis.port}:1") cfg.settings.dyn_o_mite.servers;
> +
> +
> +    systemd.services.dynomite = {
> +      description = "Dynomite";
> +      wantedBy = [ "multi-user.target" ];
> +      after = ["network.target" "redis.service" ];
> +      requires = [ "redis.service" ];

@Scriptkiddi This doesn't look resolved? Why did you mark it as such?
