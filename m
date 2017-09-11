From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] prometheus-collectd-exporter service: init module
Date: Mon, 11 Sep 2017 15:10:36 +0000
Message-ID: <29212.rc138100633@nixpkgs.nixlore.dev>
In-Reply-To: <29212.rc138071306@nixpkgs.nixlore.dev>
References: <29212@nixpkgs.nixlore.dev> <29212.rc138071306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29212#discussion_r138100633
X-GitHub-Login: Mic92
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

untested:

```nix
networking.firewall.allowedTCPPorts = (optional cfg.openFirewall cfg.port)  ++ 
  (optional (cfg.openFirewall && cfg.collectdBinary.enable) cfg.collectdBinary.port);
```
