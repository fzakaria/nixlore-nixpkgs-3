From: "baroncharlus" <baroncharlus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Add `stubby` DNS-over-TLS service module
Date: Sun, 08 Apr 2018 18:38:53 +0000
Message-ID: <38586.rc179956971@nixpkgs.nixlore.dev>
In-Reply-To: <38586.rc179947983@nixpkgs.nixlore.dev>
References: <38586@nixpkgs.nixlore.dev> <38586.rc179947983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38586#discussion_r179956971
X-GitHub-Login: baroncharlus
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

Hmm, I seem to be having some trouble using `toYAML` for this. Right now, `toYAML` just calls `builtin.toJSON`, which produces a JSON configuration file. The trouble is, `stubby` has an altogether different (and more complex) JSON format that it also accepts, and so they don't line up quite right. It also seems to expect a complete configuration file in the JSON case, rather than merging explicitly set values with the defaults the way it does with YAML.

I will keep experimenting. It's possible I'm still doing something wrong. Are there plans to produce proper YAML with `toYAML` in the future?
