From: "ryantm" <ryantm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/logrotate: Add options for basic paths
Date: Wed, 13 May 2020 21:15:19 +0000
Message-ID: <87702.rc424735426@nixpkgs.nixlore.dev>
In-Reply-To: <87702.patch.fe07adef7f4a@nixpkgs.nixlore.dev>
References: <87702@nixpkgs.nixlore.dev> <87702.patch.fe07adef7f4a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87702#discussion_r424735426
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/logging/logrotate.nix b/nixos/modules/services/logging/logrotate.nix
> @@ -5,26 +5,86 @@ with lib;
> [...]
> +      rotate ${toString options.keep}
> +      ${options.extraConfig}
> +    }
> +  '';
> +
> +  configFile = pkgs.writeText "logrotate.conf" (
> +    (concatStringsSep "\n" (map pathConfig cfg.paths)) +
> +    cfg.extraConfig

```suggestion
    (concatStringsSep "\n" ((map pathConfig cfg.paths) ++ [cfg.extraConfig]))
```
Since we need a newline between the path configs and the extraConfig.
