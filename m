From: "benley" <benley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Prometheus alertmanager module
Date: Mon, 19 Sep 2016 22:30:51 +0000
Message-ID: <18770.rc79503720@nixpkgs.nixlore.dev>
In-Reply-To: <18770.patch.fdded2c55463@nixpkgs.nixlore.dev>
References: <18770@nixpkgs.nixlore.dev> <18770.patch.fdded2c55463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18770#discussion_r79503720
X-GitHub-Login: benley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/prometheus/alertmanager.nix b/nixos/modules/services/monitoring/prometheus/alertmanager.nix
> @@ -0,0 +1,115 @@
> [...]
> +        '';
> +      };
> +
> +      logFormat = mkOption {
> +        type = types.nullOr types.str;
> +        default = null;
> +        description = ''
> +          If set use a syslog logger or JSON logging.

should this be a `types.nullOr types.enum` like logLevel?
