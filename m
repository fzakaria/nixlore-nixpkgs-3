From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] amd-hybrid-graphics: fix race condition
Date: Sun, 23 Apr 2017 09:38:59 +0000
Message-ID: <21227.rc112829401@nixpkgs.nixlore.dev>
In-Reply-To: <21227.rc93885263@nixpkgs.nixlore.dev>
References: <21227@nixpkgs.nixlore.dev> <21227.rc93885263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21227#discussion_r112829401
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/hardware/amd-hybrid-graphics.nix b/nixos/modules/services/hardware/amd-hybrid-graphics.nix
> @@ -25,15 +25,22 @@
> [...]
> +      requires = [ "sys-kernel-debug.mount" "vgaswitcheroo.path" ];
>        serviceConfig = {
>          Type = "oneshot";
>          RemainAfterExit = true;
> -        ExecStart = "${pkgs.bash}/bin/sh -c 'echo -e \"IGD\\nOFF\" > /sys/kernel/debug/vgaswitcheroo/switch; exit 0'";
> -        ExecStop = "${pkgs.bash}/bin/sh -c 'echo ON >/sys/kernel/debug/vgaswitcheroo/switch; exit 0'";
> +        ExecStart = "${pkgs.bash}/bin/sh -c 'echo -e \"IGD\\nOFF\" > /sys/kernel/debug/vgaswitcheroo/switch'";
> +        ExecStop = "${pkgs.bash}/bin/sh -c 'echo ON >/sys/kernel/debug/vgaswitcheroo/switch'";

#19775 — they caused the script to fail silently. I don't know why they were there.
