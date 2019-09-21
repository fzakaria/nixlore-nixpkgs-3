From: "JohnAZoidberg" <JohnAZoidberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/networkmanager: tiny cleanups
Date: Sat, 21 Sep 2019 22:44:43 +0000
Message-ID: <15560.rc326876747@nixpkgs.nixlore.dev>
In-Reply-To: <15560.patch.1c7aaf227ce8@nixpkgs.nixlore.dev>
References: <15560@nixpkgs.nixlore.dev> <15560.patch.1c7aaf227ce8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15560#discussion_r326876747
X-GitHub-Login: JohnAZoidberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/networkmanager.nix b/nixos/modules/services/networking/networkmanager.nix
> @@ -12,15 +12,16 @@ let
> [...]
> -      ''hostname=${config.networking.hostName}''}
>      ${optionalString (cfg.unmanaged != [])
>        ''unmanaged-devices=${lib.concatStringsSep ";" cfg.unmanaged}''}
>  
>      [logging]
> -    level=WARN
> +    level=${cfg.logLevel}
> +    audit=${if config.security.audit.enable then "true" else "false"}

Looks like this patch has already been integrated into master. Except for this line.
