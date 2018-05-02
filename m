From: "bachp" <bachp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] prometheus-nginx-exporter: 20161107 -> 0.1.0, update module
Date: Wed, 02 May 2018 13:25:57 +0000
Message-ID: <39805.rc185494261@nixpkgs.nixlore.dev>
In-Reply-To: <39805.patch.5d0915f69743@nixpkgs.nixlore.dev>
References: <39805@nixpkgs.nixlore.dev> <39805.patch.5d0915f69743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39805#discussion_r185494261
X-GitHub-Login: bachp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/prometheus/exporters/nginx.nix b/nixos/modules/services/monitoring/prometheus/exporters/nginx.nix
> @@ -9,21 +9,37 @@ in
> [...]
>        ExecStart = ''
>          ${pkgs.prometheus-nginx-exporter}/bin/nginx_exporter \
> -          -nginx.scrape_uri '${cfg.scrapeUri}' \
> -          -telemetry.address ${cfg.listenAddress}:${toString cfg.port} \
> +          --nginx.scrape_uri '${cfg.scrapeUri}' \
> +          --telemetry.address ${cfg.listenAddress}:${toString cfg.port} \
> +          --telemetry.endpoint ${cfg.telemetryEndpoint} \
> +          --insecure ${cfg.insecure} \

I think this will throw an error like:  `cannot coerce a boolean to a string`
