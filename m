From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Prometheus exporters
Date: Mon, 26 Dec 2016 08:30:25 +0000
Message-ID: <21422.rc93851217@nixpkgs.nixlore.dev>
In-Reply-To: <21422.patch.4b948adf7f66@nixpkgs.nixlore.dev>
References: <21422@nixpkgs.nixlore.dev> <21422.patch.4b948adf7f66@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21422#discussion_r93851217
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/prometheus/nginx-exporter.nix b/nixos/modules/services/monitoring/prometheus/nginx-exporter.nix
> @@ -0,0 +1,59 @@
> [...]
> +      description = "Prometheus exporter for nginx metrics";
> +      unitConfig.Documentation = "https://github.com/discordianfish/nginx_exporter";
> +      wantedBy = [ "multi-user.target" ];
> +      script = ''
> +        exec ${pkgs.prometheus-nginx-exporter}/bin/nginx_exporter \
> +          -nginx.scrape_uri '${cfg.scrapeURI}' \
> +          -telemetry.address :${toString cfg.port} \
> +          ${concatStringsSep " \\\n  " cfg.extraFlags}

script is unnecessary here. Please use `ExecStart` directly.
