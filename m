From: "tazjin" <tazjin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] DataDog Agent v6
Date: Sat, 23 Jun 2018 17:17:31 +0000
Message-ID: <40399.rc197617847@nixpkgs.nixlore.dev>
In-Reply-To: <40399.rc195014303@nixpkgs.nixlore.dev>
References: <40399@nixpkgs.nixlore.dev> <40399.rc195014303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40399#discussion_r197617847
X-GitHub-Login: tazjin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/datadog-agent.nix b/nixos/modules/services/monitoring/datadog-agent.nix
> @@ -0,0 +1,205 @@
> [...]
> +  // cfg.extraConfig;
> +
> +  makeConfigDir = entries: mapAttrsToList (name: conf: {
> +    source = pkgs.writeText (baseNameOf name) (builtins.toJSON conf);
> +    target = "datadog-agent/" + name;
> +  }) (filterAttrs (name: conf: conf != null) entries);
> +
> +  etcfiles = makeConfigDir

> is that required?

The answer is no. Datadog say that they prefer the `.d`-folder approach, but both work - so it's just a matter of choosing one.
