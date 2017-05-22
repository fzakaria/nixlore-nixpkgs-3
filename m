From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] services.logind: add options for lid-switch behavior
Date: Mon, 22 May 2017 23:04:56 +0000
Message-ID: <25971.rc117864853@nixpkgs.nixlore.dev>
In-Reply-To: <25971.patch.23d1c7f4749c@nixpkgs.nixlore.dev>
References: <25971@nixpkgs.nixlore.dev> <25971.patch.23d1c7f4749c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25971#discussion_r117864853
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/systemd.nix b/nixos/modules/system/boot/systemd.nix
> @@ -396,6 +396,18 @@ let
> [...]
> +    "reboot"
> +    "halt"
> +    "kexec"
> +    "suspend"
> +    "hibernate"
> +    "hybrid-sleep"
> +    "lock"
> +  ]);

That code and the naming looks a bit clunky IMHO.

What about:

```
logindHandlerType = types.enum [
  "ignore" "poweroff" "reboot" "halt" "kexec" "suspend"
  "hibernate" "hybrid-sleep" "lock"
];
```
