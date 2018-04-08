From: "baroncharlus" <baroncharlus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Add `stubby` DNS-over-TLS service module
Date: Sun, 08 Apr 2018 23:35:17 +0000
Message-ID: <38586.rc179966024@nixpkgs.nixlore.dev>
In-Reply-To: <38586.rc179947983@nixpkgs.nixlore.dev>
References: <38586@nixpkgs.nixlore.dev> <38586.rc179947983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38586#discussion_r179966024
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

Hmmm, so it still seems something about their parser isn't happy with JSON. I took a confirmed-valid YAML configuration (the default), `yaml.load`ed and `json.dump`ed to JSON, and started the daemon by pointing it at that config file, and I still got the following:

` Apr 08 18:30:28 nixos stubby[14459]: Error parsing config file "/var/lib/stubby/.stubby.yml": Did not update the context`

To be fair, their parser also occasionally has [trouble](https://github.com/getdnsapi/stubby/issues/18) with even valid YAML (IPv6 addresses with leading and trailing colons).
