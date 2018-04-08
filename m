From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Add `stubby` DNS-over-TLS service module
Date: Sun, 08 Apr 2018 18:51:32 +0000
Message-ID: <38586.rc179957317@nixpkgs.nixlore.dev>
In-Reply-To: <38586.rc179947983@nixpkgs.nixlore.dev>
References: <38586@nixpkgs.nixlore.dev> <38586.rc179947983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38586#discussion_r179957317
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

Well that's not good what they're doing.. Because YAML is a superset of JSON, every JSON is also a valid YAML.

From their source I found that they use the YAML processing when the file ends with `.yml` or `.yaml` though (see https://github.com/getdnsapi/stubby/blob/4b9b0362f97d8db61cd0294c57f583437a5f47b4/src/stubby.c#L280-L281), so I think it should work if you do that.
