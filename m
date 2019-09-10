From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dynomite: init at 0.6.15
Date: Tue, 10 Sep 2019 20:51:16 +0000
Message-ID: <67243.rc322955983@nixpkgs.nixlore.dev>
In-Reply-To: <67243.patch.3ae55a270016@nixpkgs.nixlore.dev>
References: <67243@nixpkgs.nixlore.dev> <67243.patch.3ae55a270016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67243#discussion_r322955983
X-GitHub-Login: aanderse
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

Given that `redis` isn't enabled does this make sense? If you unconditionally enable this now it would break compatibility to conditionally enable it later.

Might it be worthwhile to consider a NixOS option for `servers` to make this more intelligent from the start? Never having used `dynomite` I'm not sure what the standard workflow is and how NixOS might provide value to users, but after a quick read of the site I thought a `servers` option seemed reasonable as the application can't function without that value.
