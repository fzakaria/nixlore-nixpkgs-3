From: "globin" <globin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [throttled] Enable custom config
Date: Sat, 03 Aug 2019 23:18:08 +0000
Message-ID: <65861.rc310365336@nixpkgs.nixlore.dev>
In-Reply-To: <65861.patch.74efc8a22e0c@nixpkgs.nixlore.dev>
References: <65861@nixpkgs.nixlore.dev> <65861.patch.74efc8a22e0c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65861#discussion_r310365336
X-GitHub-Login: globin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/hardware/throttled.nix b/nixos/modules/services/hardware/throttled.nix
> @@ -4,10 +4,21 @@ with lib;
>  
>  let
>    cfg = config.services.throttled;
> +
> +  customConfigFile =
> +    if cfg.customConfig != null
> +    then pkgs.writeText "lenovo_fix.con" cfg.customConfig

```suggestion
    then pkgs.writeText "lenovo_fix.conf" cfg.customConfig
```
