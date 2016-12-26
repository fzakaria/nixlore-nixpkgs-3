From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Prometheus exporters
Date: Mon, 26 Dec 2016 08:32:56 +0000
Message-ID: <21422.rc93851356@nixpkgs.nixlore.dev>
In-Reply-To: <21422.patch.9c45e0a86a56@nixpkgs.nixlore.dev>
References: <21422@nixpkgs.nixlore.dev> <21422.patch.9c45e0a86a56@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21422#discussion_r93851356
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/prometheus/varnish-exporter.nix b/nixos/modules/services/monitoring/prometheus/varnish-exporter.nix
> @@ -0,0 +1,51 @@
> [...]
> +      description = "Prometheus exporter for Varnish metrics";
> +      unitConfig.Documentation = "https://github.com/jonnenauha/prometheus_varnish_exporter";
> +      wantedBy = [ "multi-user.target" ];
> +      script = ''
> +        export PATH=${pkgs.varnish}/bin
> +        exec ${pkgs.prometheus-varnish-exporter}/bin/prometheus_varnish_exporter \
> +          -web.listen-address :${toString cfg.port} \
> +          ${concatStringsSep " \\\n  " cfg.extraFlags}

Same here. The `PATH` can be extended using the `path` property.
