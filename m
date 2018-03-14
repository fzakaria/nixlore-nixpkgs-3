From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/networkd: improved behavior with networking.enableIPv6=false
Date: Wed, 14 Mar 2018 06:09:14 +0000
Message-ID: <35841.rc174360606@nixpkgs.nixlore.dev>
In-Reply-To: <35841.rc171673792@nixpkgs.nixlore.dev>
References: <35841@nixpkgs.nixlore.dev> <35841.rc171673792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35841#discussion_r174360606
X-GitHub-Login: andir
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

I agree. If someone decides to disable IPv6 we should honor that.

Are you able to write a small NixOS test to verify that the behavior is as expected? (Both with IPv6 disabled/enabled)
