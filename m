From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] chronograf: init at 1.7.11
Date: Sat, 13 Jul 2019 13:04:48 +0000
Message-ID: <64703.rc303204759@nixpkgs.nixlore.dev>
In-Reply-To: <64703.patch.2500a2b1f42e@nixpkgs.nixlore.dev>
References: <64703@nixpkgs.nixlore.dev> <64703.patch.2500a2b1f42e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64703#discussion_r303204759
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/chronograf.nix b/nixos/modules/services/monitoring/chronograf.nix
> @@ -0,0 +1,88 @@
> [...]
> +    ];
> +
> +    systemd.services.chronograf = {
> +      description = "Chronograf server";
> +      after = [ "network-online.target" ];
> +      wantedBy = [ "multi-user.target" ];
> +      serviceConfig = {
> +        ExecStart = ''${pkgs.chronograf}/bin/chronograf --port=${toString cfg.port} --bolt-path=${cfg.dataDir}/chronograf-v1.db ${if cfg.influxdb != "" then "--influxdb-url=${cfg.influxdb}" else ""} ${if cfg.kapacitor != "" then "--kapacitor-url=${cfg.kapacitor}" else ""} ${if !cfg.reporting then "--reporting-disabled" else ""}'';

It appears that you have a reasonable set of defaults :+1: I would consider documenting how users can customize the install by taking advantage of [environment variables](https://docs.influxdata.com/chronograf/v1.7/administration/config-options). You might even consider making a `config` option which takes an attribute set and generates environment variables for the user, though if you go this route you would need special handling for sensitive options, such as passwords and whatnot.

Please let me know if you need any help on this.
