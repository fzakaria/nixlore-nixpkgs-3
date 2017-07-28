From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] exhibitor: Fix bug with automatic instance management
Date: Fri, 28 Jul 2017 17:35:47 +0000
Message-ID: <27700.rc130144453@nixpkgs.nixlore.dev>
In-Reply-To: <27700.patch.168fbde17a2f@nixpkgs.nixlore.dev>
References: <27700@nixpkgs.nixlore.dev> <27700.patch.168fbde17a2f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27700#discussion_r130144453
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/exhibitor.nix b/nixos/modules/services/misc/exhibitor.nix
> @@ -15,9 +15,11 @@ let
> [...]
>      cleanup-period-ms=${toString cfg.zkCleanupPeriod}
>      servers-spec=${concatStringsSep "," cfg.zkServersSpec}
> -    auto-manage-instances=${lib.boolToString cfg.autoManageInstances}
> +    auto-manage-instances=${toString cfg.autoManageInstances}
>      ${cfg.extraConf}
>    '';
> +  # NB: toString rather than lib.boolToString on cfg.autoManageInstances is intended.
> +  # Exhibitor expects it to be a 0/1 integer rather than a truthy/falsey string

Given that `toString` returns `"1"` or `""`, this might strike folks as weird. I think the actual Exhibitor logic checks against `"1"` so `toString` is fine, but it might be clearer if the comment said it's okay because of that. Or just be explicit with `if foo then "1" else "0"` 😄
