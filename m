From: "baroncharlus" <baroncharlus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Add `stubby` DNS-over-TLS service module
Date: Mon, 09 Apr 2018 00:04:14 +0000
Message-ID: <38586.rc179967025@nixpkgs.nixlore.dev>
In-Reply-To: <38586.rc179947983@nixpkgs.nixlore.dev>
References: <38586@nixpkgs.nixlore.dev> <38586.rc179947983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38586#discussion_r179967025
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

totally agree regarding the functionality of `toYAML` vs them rolling their own parser. I will open that issue. In the meantime, I add in your suggestions to the previous way.

In any case, thank you for making me aware of  `toYAML` , as it's bound to come in handy sooner than later.
