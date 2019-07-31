From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-generate-config: add `system.copySystemConfiguration = true;`
Date: Wed, 31 Jul 2019 22:39:38 +0000
Message-ID: <24707.rc309461046@nixpkgs.nixlore.dev>
In-Reply-To: <24707.patch.c4526f08811a@nixpkgs.nixlore.dev>
References: <24707@nixpkgs.nixlore.dev> <24707.patch.c4526f08811a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24707#discussion_r309461046
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/installer/tools/nixos-generate-config.pl b/nixos/modules/installer/tools/nixos-generate-config.pl
> @@ -615,6 +615,13 @@ sub multiLineList {
>    #   uid = 1000;
>    # };
>  
> +  # Copies this file into the resulting profile.
> +  # It can be found in every profile in /nix/var/nix/profiles/ ,
> +  # and the currently used one at /run/current-system/ .
> +  # Note that this only copies configuration.nix,
> +  # and not any included files like hardware-configuration.nix.

I suggest a message like this instead:
```nix
# Guard against accidental deletion of configuration.nix,
# allowing recovery from /run/current-system/configuration.nix
```
