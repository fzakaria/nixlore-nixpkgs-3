From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add dunst service
Date: Fri, 09 Aug 2019 14:10:07 +0000
Message-ID: <58209.rc312496625@nixpkgs.nixlore.dev>
In-Reply-To: <58209.patch.96440760a5ec@nixpkgs.nixlore.dev>
References: <58209@nixpkgs.nixlore.dev> <58209.patch.96440760a5ec@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58209#discussion_r312496625
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/x11/dunst.nix b/nixos/modules/services/x11/dunst.nix
> @@ -0,0 +1,141 @@
> [...]
> +      global = cfg.globalConfig;
> +      shortcut = cfg.shortcutConfig;
> +      urgency_normal = cfg.urgencyConfig.normal;
> +      urgency_low = cfg.urgencyConfig.low;
> +      urgency_critical = cfg.urgencyConfig.critical;
> +    } // cfg.rules;
> +
> +    iconPath = builtins.concatStringsSep ":" cfg.iconDirs;

```suggestion
    iconPath = concatStringsSep ":" cfg.iconDirs;
```
