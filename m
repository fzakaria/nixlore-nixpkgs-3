From: "netixx" <netixx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/networkd: improved behavior with networking.enableIPv6=false
Date: Thu, 01 Mar 2018 21:18:40 +0000
Message-ID: <35841.rc171696561@nixpkgs.nixlore.dev>
In-Reply-To: <35841.rc171677896@nixpkgs.nixlore.dev>
References: <35841@nixpkgs.nixlore.dev> <35841.rc171677896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35841#discussion_r171696561
X-GitHub-Login: netixx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/tasks/network-interfaces-systemd.nix b/nixos/modules/tasks/network-interfaces-systemd.nix
> @@ -53,20 +59,27 @@ in
> [...]
> +            networkConfig.LinkLocalAddressing = "no";
> +            networkConfig.IPv6AcceptRA = "no";
>            };
>        in mkMerge [ {
>          enable = true;
> -        networks."99-main" = genericNetwork mkDefault;
>        }
> +      (mkIf (domains  != [ ] || defaultGateways != [ ] || cfg.useDHCP)  {

The problem I had, is that this `99-main` network file was messing my setup (again, without IPv6). For example, my tunnel interfaces (from openvpn) where rendered unusable because networkd was messing with them. Also, I had the `configuring` problems as well.

To cover the problem of ipv6, maybe we add `cfg.enableIPv6` to the conditionnal ?
