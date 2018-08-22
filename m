From: "clefru" <clefru@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Fix hostapd's place in systemd dependency tree.
Date: Wed, 22 Aug 2018 12:07:40 +0000
Message-ID: <45464.rc211929244@nixpkgs.nixlore.dev>
In-Reply-To: <45464.rc211922711@nixpkgs.nixlore.dev>
References: <45464@nixpkgs.nixlore.dev> <45464.rc211922711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45464#discussion_r211929244
X-GitHub-Login: clefru
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/hostapd.nix b/nixos/modules/services/networking/hostapd.nix
> @@ -157,9 +157,8 @@ in
>        { description = "hostapd wireless AP";
>  
>          path = [ pkgs.hostapd ];
> -        wantedBy = [ "network.target" ];
> -
> -        after = [ "${cfg.interface}-cfg.service" "nat.service" "bind.service" "dhcpd.service" "sys-subsystem-net-devices-${cfg.interface}.device" ];
> +        after = [ "sys-subsystem-net-devices-${cfg.interface}.device" ];
> +        requiredBy = [ "network-link-${cfg.interface}.service" ];

Yes, `BindsTo` seems appropriate. I'll switch `after` to `BindsTo` as `BindsTo` is already implies the effects of `after`.

`after=network.target` is not correct, as this potentially would hoist hostapd to the top of the dependency tree and causes the race to reappear. To get a visual idea of that, please look at the pdf attached in my PR comment. Also `after=network.target` gives a cyclic `after` chain of `hostapd->network->br0-netdev->network-link-wl4s0->hostapd`. Somebody in https://github.com/NixOS/nixpkgs/issues/16090 said they had the same bridge race with Arch. Maybe that's the reason. I'll ping this PR to them.
