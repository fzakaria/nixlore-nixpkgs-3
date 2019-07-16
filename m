From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] chronograf: init at 1.7.11
Date: Tue, 16 Jul 2019 12:46:32 +0000
Message-ID: <64703.rc303886965@nixpkgs.nixlore.dev>
In-Reply-To: <64703.patch.2500a2b1f42e@nixpkgs.nixlore.dev>
References: <64703@nixpkgs.nixlore.dev> <64703.patch.2500a2b1f42e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64703#discussion_r303886965
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/chronograf.nix b/nixos/modules/services/monitoring/chronograf.nix
> @@ -0,0 +1,97 @@
> [...]
> +      after = [ "network-online.target" ];
> +      wantedBy = [ "multi-user.target" ];
> +      script = ''
> +        ${if cfg.extraConfig != {} then "${toString (mapAttrsToList (name: value: "${name}=\"${value}\"") cfg.extraConfig)}" else ""} ${pkgs.chronograf}/bin/chronograf \
> +          --port=${toString cfg.port} \
> +          --bolt-path=${cfg.dataDir}/chronograf-v1.db ${if cfg.influxdbURL != "" then ''\
> +          --influxdb-url=${cfg.influxdbURL}'' else ""} ${if cfg.kapacitorURL != "" then ''\
> +          --kapacitor-url=${cfg.kapacitorURL}'' else ""} ${if !cfg.reporting then ''\

You can use in all three cases `lib.optionalString` in case the variables are empty.
