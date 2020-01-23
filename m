From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] VictoriaMetrics: init at v1.32.5, add module, tests
Date: Thu, 23 Jan 2020 21:53:43 +0000
Message-ID: <78038.rc370375008@nixpkgs.nixlore.dev>
In-Reply-To: <78038.patch.4b7d28b0f993@nixpkgs.nixlore.dev>
References: <78038@nixpkgs.nixlore.dev> <78038.patch.4b7d28b0f993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78038#discussion_r370375008
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/databases/victoriametrics.nix b/nixos/modules/services/databases/victoriametrics.nix
> @@ -0,0 +1,70 @@
> [...]
> +      type = types.package;
> +      default = pkgs.victoriametrics;
> +      defaultText = "pkgs.victoriametrics";
> +      description = ''
> +        The VictoriaMetrics distribution to use.
> +      '';
> +    };
> +    http = mkOption {

`listenAddress` is probably a better name
