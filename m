From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Swapspace: dynamically manage swapspace on NixOS
Date: Thu, 21 May 2020 16:35:13 +0000
Message-ID: <88093.rc428771399@nixpkgs.nixlore.dev>
In-Reply-To: <88093.patch.b95508166ba8@nixpkgs.nixlore.dev>
References: <88093@nixpkgs.nixlore.dev> <88093.patch.b95508166ba8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88093#discussion_r428771399
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/system/swapspace.nix b/nixos/modules/services/system/swapspace.nix
> @@ -0,0 +1,92 @@
> [...]
> +          + optionalString (cfg.minSwapSize != null)
> +          " --min_swapsize=${toString cfg.minSwapSize}"
> +          + optionalString (cfg.maxSwapSize != null)
> +          " --max_swapsize=${toString cfg.maxSwapSize}" + " ${cfg.extraArgs}";
> +        Restart = "always";
> +        RestartSec = 30;
> +      };
> +      after = [ "local-fs.target" "systemd-udev-settle.service" ];

`local-fs.target` is part of `sysinit.target`, which is in the set of default dependencies. No need to specify it here.

What's the `systemd-udev-settle.service` about?
