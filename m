From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add dunst service
Date: Fri, 09 Aug 2019 15:47:51 +0000
Message-ID: <58209.rc312541376@nixpkgs.nixlore.dev>
In-Reply-To: <58209.patch.96440760a5ec@nixpkgs.nixlore.dev>
References: <58209@nixpkgs.nixlore.dev> <58209.patch.96440760a5ec@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58209#discussion_r312541376
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/x11/dunst.nix b/nixos/modules/services/x11/dunst.nix
> @@ -0,0 +1,134 @@
> [...]
> +      urgency_normal = cfg.urgencyConfig.normal;
> +      urgency_low = cfg.urgencyConfig.low;
> +      urgency_critical = cfg.urgencyConfig.critical;
> +    } // cfg.rules;
> +
> +    iconPath = concatStringsSep ":" cfg.iconDirs;
> +
> +    dunst-args = "-config ${pkgs.writeText "dunstrc" dunstConfig} -icon_path ${iconPath} ${concatStringsSep " " cfg.extraCliOptions}";

This should then be
```nix
{
   dunstArgs = [
     "-config" (pkgs.writeText "dunstrc" dunstConfig)
     "-icon_path" iconPath
   ] ++ extraCliOptions;
}
```

And you can use `escapeShellArgs dunstArgs` in the ExecStart
