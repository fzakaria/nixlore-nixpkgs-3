From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] prometheus-collectd-exporter service: init module
Date: Mon, 11 Sep 2017 13:37:41 +0000
Message-ID: <29212.rc138071306@nixpkgs.nixlore.dev>
In-Reply-To: <29212.patch.c0a474d9b832@nixpkgs.nixlore.dev>
References: <29212@nixpkgs.nixlore.dev> <29212.patch.c0a474d9b832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29212#discussion_r138071306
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

Throws an error if `openFirewall` is false (default):

```
error: The option value `networking.firewall.allowedTCPPorts.[definition 1-entry 1]' in `/home/joerg/git/nixpkgs/nixos/modules/services/monitoring/prometheus/collectd-exporter.nix' is not a integer
```
