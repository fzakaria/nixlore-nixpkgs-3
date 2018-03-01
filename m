From: "netixx" <netixx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/networkd: improved behavior with networking.enableIPv6=false
Date: Thu, 01 Mar 2018 21:16:07 +0000
Message-ID: <35841.rc171695934@nixpkgs.nixlore.dev>
In-Reply-To: <35841.rc171673792@nixpkgs.nixlore.dev>
References: <35841@nixpkgs.nixlore.dev> <35841.rc171673792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35841#discussion_r171695934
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

I use my nixos box in a home gateway scenario. My provider does not provide a static v6 address, which is why I didn't configure IPv6 in my home (I was waiting for time to devise a solution for this).

Anyways, I think if ipv6 is actually disabled (`cfg.enableIPv6 = false`), then we should indeed disable those options, for coherence sake, and to avoid interfaces getting stuck in the `configuring` stage (and thus the `network-online.target` failing). If the user wants to disable IPv6, we should respect this everywhere we ca,.
