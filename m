From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] NixOS/auto-upgrade: offer the possibility to define a reboot window during which the system may be automatically rebooted
Date: Mon, 28 Feb 2022 19:20:43 +0000
Message-ID: <77622.rc816182161@nixpkgs.nixlore.dev>
In-Reply-To: <77622.patch.39f3eb30048e@nixpkgs.nixlore.dev>
References: <77622@nixpkgs.nixlore.dev> <77622.patch.39f3eb30048e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77622#discussion_r816182161
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/tasks/auto-upgrade.nix b/nixos/modules/tasks/auto-upgrade.nix
> @@ -96,6 +97,32 @@ in {
> [...]
>        };
>  
> +      rebootWindow = mkOption {
> +        description = ''
> +          Define a lower and upper time value (in HH:MM format) which
> +          constitute a time window during which reboots are allowed after an upgrade.
> +          This option only has an effect when `allowReboot` is enabled.
> +          The default value of `null` means that reboots are allowed at any time.

```suggestion
          This option only has an effect when <option>allowReboot</option> is enabled.
          The default value of <literal>null</literal> means that reboots are allowed at any time.
```
