From: "bachp" <bachp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] prometheus-collectd-exporter service: init module
Date: Mon, 11 Sep 2017 16:51:34 +0000
Message-ID: <29212.rc138127882@nixpkgs.nixlore.dev>
In-Reply-To: <29212.rc138126526@nixpkgs.nixlore.dev>
References: <29212@nixpkgs.nixlore.dev> <29212.rc138126526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29212#discussion_r138127882
X-GitHub-Login: bachp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/prometheus/collectd-exporter.nix b/nixos/modules/services/monitoring/prometheus/collectd-exporter.nix
> @@ -0,0 +1,134 @@
> [...]
> +    networking.firewall.allowedTCPPorts = (optional cfg.openFirewall cfg.port) ++ (optional (cfg.openFirewall && cfg.collectdBinary.enable) cfg.collectdBinary.port);
> +
> +    systemd.services.prometheus-collectd-exporter = {
> +      description = "Prometheus exporter for Collectd metrics";
> +      unitConfig.Documentation = "https://github.com/prometheus/collectd_exporter";
> +      wantedBy = [ "multi-user.target" ];
> +      serviceConfig = {
> +        User = "nobody";

I didn't know about that. I just copied it from the other collectors. A quick tests shows it seems to work. I updated the PR accordingly.
