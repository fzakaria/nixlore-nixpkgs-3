From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/networkd: improved behavior with networking.enableIPv6=false
Date: Wed, 14 Mar 2018 06:10:49 +0000
Message-ID: <35841.rc174360789@nixpkgs.nixlore.dev>
In-Reply-To: <35841.rc171677896@nixpkgs.nixlore.dev>
References: <35841@nixpkgs.nixlore.dev> <35841.rc171677896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35841#discussion_r174360789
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

We are gaining a lot of complexity in the networking configuration. If you think that would solve the issue go for it.

I would like to see tests for these kind of things so we can verify that it is working as intended vs. having humans parse nix expressions :-)
