From: "netixx" <netixx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/networkd: improved behavior with networking.enableIPv6=false
Date: Wed, 14 Mar 2018 07:50:51 +0000
Message-ID: <35841.rc174374618@nixpkgs.nixlore.dev>
In-Reply-To: <35841.rc171677896@nixpkgs.nixlore.dev>
References: <35841@nixpkgs.nixlore.dev> <35841.rc171677896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35841#discussion_r174374618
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

I also don't like this implementation very much.

We can use the following to prevent networkd from messing with all the interfaces :
```
[Link]
Unmanaged=yes
```

What do you think about the following solution: we add a global parameter `networking.acceptRA`, if `networking.useDHCP=false` and `networking.enableIPv6=false` and `networking.acceptRA=false` we add the unmanaged flag in the "99-main" unit.

I think this is simpler, and enables use of domains and defaultGateway without messing with interfaces (e.g. tunnels) when it's not needed. I will test this if you think this is better.
