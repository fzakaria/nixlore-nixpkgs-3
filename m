From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Some systemd fixes revolving dbus and socket activation of systemd services
Date: Fri, 22 May 2020 11:05:18 +0000
Message-ID: <88158.rc429183781@nixpkgs.nixlore.dev>
In-Reply-To: <88158.patch.cd1dedac67d4@nixpkgs.nixlore.dev>
References: <88158@nixpkgs.nixlore.dev> <88158.patch.cd1dedac67d4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88158#discussion_r429183781
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/networkd.nix b/nixos/modules/system/boot/networkd.nix
> @@ -1178,14 +1178,19 @@ in
> [...]
> +        "systemd-networkd.socket" "systemd-networkd.service" "systemd-networkd-wait-online.service"
>        ];
>  
>        systemd.network.units = mapAttrs' (n: v: nameValuePair "${n}.netdev" (netdevToUnit n v)) cfg.netdevs
>          // mapAttrs' (n: v: nameValuePair "${n}.network" (networkToUnit n v)) cfg.networks;
>  
> +      # systemd-networkd is socket-activated by kernel netlink route change
> +      # messages. Important to have systemd buffer those on behalf of networkd.

```suggestion
      # messages. It is important to have systemd buffer those on behalf of networkd.
```
