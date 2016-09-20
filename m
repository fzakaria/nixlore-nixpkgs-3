From: "oida" <oida@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Prometheus alertmanager module
Date: Tue, 20 Sep 2016 17:20:48 +0000
Message-ID: <18770.rc79665058@nixpkgs.nixlore.dev>
In-Reply-To: <18770.rc79503720@nixpkgs.nixlore.dev>
References: <18770@nixpkgs.nixlore.dev> <18770.rc79503720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18770#discussion_r79665058
X-GitHub-Login: oida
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

Thanks for reviewing, I opted for str type as it's possible to configure even more than "syslog" or "json" by adding additional parameters which are somewhat dependent on each other. From alertmanager help:

> -log.format value
>         If set use a syslog logger or JSON logging. Example: logger:syslog?appname=bob&local=7 or logger:stdout?json=true. Defaults to stderr.
