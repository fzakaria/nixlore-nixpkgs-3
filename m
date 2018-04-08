From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Add `stubby` DNS-over-TLS service module
Date: Sun, 08 Apr 2018 13:35:40 +0000
Message-ID: <38586.rc179947983@nixpkgs.nixlore.dev>
In-Reply-To: <38586.r110286890@nixpkgs.nixlore.dev>
References: <38586@nixpkgs.nixlore.dev> <38586.r110286890@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38586#discussion_r179947983
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/stubby.nix b/nixos/modules/services/networking/stubby.nix
> @@ -0,0 +1,195 @@
> [...]
> +    idle_timeout: ${cfg.idleTimeout}
> +    listen_addresses:
> +      ${listeners}
> +    round_robin_upstreams: ${cfg.roundRobinUpstreams}
> +    ${cfg.extraConfig}
> +    upstream_recursive_servers:
> +    ${cfg.upstreamServers}
> +  '';

This might be a good case to use the [toYAML](https://github.com/NixOS/nixpkgs/blob/master/lib/generators.nix#L129-L134) function in lib. You could have a single option `services.stubby.config` of type `attrsOf unspecified`, set a default value of `{ resolution_type = "GETDNS_RESOLUTION_STUB"; ... }` and then users can override this config with their own values without removing all others (not 100% sure about that though). Then you can use `toYAML` to generate the config. This has the benefit of not messing up string formatting in any, being easier to enter in Nix, and also being able to override all default settings (the `edns_client_subnet_private: 1` can't be overridden here, and every overridable option would need its own option). `extraConfig` also becomes irrelevant.
