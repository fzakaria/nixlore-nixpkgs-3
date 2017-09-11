From: "bachp" <bachp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] prometheus-collectd-exporter service: init module
Date: Mon, 11 Sep 2017 16:30:14 +0000
Message-ID: <29212.rc138122334@nixpkgs.nixlore.dev>
In-Reply-To: <29212.rc138071306@nixpkgs.nixlore.dev>
References: <29212@nixpkgs.nixlore.dev> <29212.rc138071306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29212#discussion_r138122334
X-GitHub-Login: bachp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/prometheus/collectd-exporter.nix b/nixos/modules/services/monitoring/prometheus/collectd-exporter.nix
> @@ -0,0 +1,134 @@
> [...]
> +          Open port in firewall for incoming connections.
> +        '';
> +      };
> +    };
> +  };
> +
> +  config = mkIf cfg.enable {
> +    networking.firewall.allowedTCPPorts = [ (optional cfg.openFirewall cfg.port) (optional (cfg.openFirewall && cfg.collectdBinary.enable) cfg.collectdBinary.port) ];

@Mic92 Your suggestions works. But I was wondering if it would make more sense to have two firewall open rules one for the binary and one for the scrape/json. Maybe people only want to open one.
