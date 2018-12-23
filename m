From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/prometheus-bind-exporter: add module
Date: Sun, 23 Dec 2018 23:46:13 +0000
Message-ID: <52726.rc243779055@nixpkgs.nixlore.dev>
In-Reply-To: <52726.patch.48e0390e268a@nixpkgs.nixlore.dev>
References: <52726@nixpkgs.nixlore.dev> <52726.patch.48e0390e268a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52726#discussion_r243779055
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/prometheus/exporters/bind.nix b/nixos/modules/services/monitoring/prometheus/exporters/bind.nix
> @@ -0,0 +1,62 @@
> [...]
> +        BIND statistics version. Can be detected automatically.
> +      '';
> +    };
> +    bindGroups = mkOption {
> +      type = types.listOf types.str;
> +      default = [ "server" "view" ];
> +      description = ''
> +        List of statistics to collect. Available: [server, view, tasks]

Why not `types.enum [ "server" "view" "tasks" ]`?
