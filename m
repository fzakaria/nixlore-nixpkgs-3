From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/networkd: improved behavior with networking.enableIPv6=false
Date: Thu, 01 Mar 2018 20:03:47 +0000
Message-ID: <35841.rc171677896@nixpkgs.nixlore.dev>
In-Reply-To: <35841.patch.6e78964b2cbe@nixpkgs.nixlore.dev>
References: <35841@nixpkgs.nixlore.dev> <35841.patch.6e78964b2cbe@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35841#discussion_r171677896
X-GitHub-Login: andir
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

Does that mean we won't create a default network (read: we won't do ANY configuration) without DHCP, search domain or an Gateway?

Out of my hea: If I use SLAAC with IPv6 I MUST set `useDHCP` or else I do not have a `.network` file (and thus no networking)?
