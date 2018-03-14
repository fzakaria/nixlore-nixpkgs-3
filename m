From: "netixx" <netixx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/networkd: improved behavior with networking.enableIPv6=false
Date: Wed, 14 Mar 2018 07:32:31 +0000
Message-ID: <35841.rc174371439@nixpkgs.nixlore.dev>
In-Reply-To: <35841.rc171673792@nixpkgs.nixlore.dev>
References: <35841@nixpkgs.nixlore.dev> <35841.rc171673792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35841#discussion_r174371439
X-GitHub-Login: netixx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/tasks/network-interfaces-systemd.nix b/nixos/modules/tasks/network-interfaces-systemd.nix
> @@ -53,20 +59,27 @@ in
> [...]
> +          } // optionalAttrs (defaultGateways != [ ]) {
> +            gateway = override defaultGateways;
>            } // optionalAttrs (domains != [ ]) {
>              domains = override domains;
> +          } // optionalAttrs (! cfg.enableIPv6) {
> +            # if IPv6 is disabled, we shoud define additionnal attributes
> +            # see https://github.com/coreos/bugs/issues/1419
> +            networkConfig.LinkLocalAddressing = "no";

I'll think about a test, do you have any pointers for writing one ?

Also, I need to fix the `error: The unique option `systemd.network.networks.40-pLAN.networkConfig.IPv6AcceptRA' is defined multiple times, in `/var/nixpkgs/nixos/modules/tasks/network-interfaces-systemd.nix' and `/var/nixpkgs/nixos/modules/tasks/network-interfaces-systemd.nix'.
` error I am having with the current implementation (due to the fact that, for vlans, the underlying physical interface is referred to multiple times). Do you know anyone would could help me fix this ?

Thanks
