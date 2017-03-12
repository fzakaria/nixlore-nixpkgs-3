From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] amd-hybrid-graphics: fix race condition
Date: Sun, 12 Mar 2017 22:59:47 +0000
Message-ID: <21227.rc105571739@nixpkgs.nixlore.dev>
In-Reply-To: <21227.patch.689d8349aab7@nixpkgs.nixlore.dev>
References: <21227@nixpkgs.nixlore.dev> <21227.patch.689d8349aab7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21227#discussion_r105571739
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/hardware/amd-hybrid-graphics.nix b/nixos/modules/services/hardware/amd-hybrid-graphics.nix
> @@ -25,15 +25,22 @@
> [...]
>          RemainAfterExit = true;
> -        ExecStart = "${pkgs.bash}/bin/sh -c 'echo -e \"IGD\\nOFF\" > /sys/kernel/debug/vgaswitcheroo/switch; exit 0'";
> -        ExecStop = "${pkgs.bash}/bin/sh -c 'echo ON >/sys/kernel/debug/vgaswitcheroo/switch; exit 0'";
> +        ExecStart = "${pkgs.bash}/bin/sh -c 'echo -e \"IGD\\nOFF\" > /sys/kernel/debug/vgaswitcheroo/switch'";
> +        ExecStop = "${pkgs.bash}/bin/sh -c 'echo ON >/sys/kernel/debug/vgaswitcheroo/switch'";
>        };
>      };
> +    systemd.paths."vgaswitcheroo" = {

Can you elaborate on the motivation for this versus using `unitConfig.ConditionPathExists` in the above unit?
