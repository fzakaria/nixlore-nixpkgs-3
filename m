From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Grafana configuration
Date: Tue, 05 Feb 2019 18:53:29 +0000
Message-ID: <53874.rc253998893@nixpkgs.nixlore.dev>
In-Reply-To: <53874.patch.092eab722857@nixpkgs.nixlore.dev>
References: <53874@nixpkgs.nixlore.dev> <53874.patch.092eab722857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53874#discussion_r253998893
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/grafana.nix b/nixos/modules/services/monitoring/grafana.nix
> @@ -50,6 +50,166 @@ let
> [...]
> +      url = mkOption {
> +        type = types.nullOr types.str;
> +        default = null;
> +        description = "Url";
> +      };
> +      password = mkOption {
> +        type = types.nullOr types.str;
> +        default = null;

please add a warning during the evaluation if this is set. The Nix store is world readable, so every user can see this.

Warnings can be added likes this:

``` nix
{
  /* your-module.nix */

  config = mkIf cfg.enable {
    warnings = optional (password != null) [ ''
       This is a warning.
    '' ];
  };
}
```
