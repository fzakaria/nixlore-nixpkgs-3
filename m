From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/networkd: improved behavior with networking.enableIPv6=false
Date: Thu, 01 Mar 2018 19:49:35 +0000
Message-ID: <35841.rc171673792@nixpkgs.nixlore.dev>
In-Reply-To: <35841.patch.6e78964b2cbe@nixpkgs.nixlore.dev>
References: <35841@nixpkgs.nixlore.dev> <35841.patch.6e78964b2cbe@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35841#discussion_r171673792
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

I am not a fan of this... Do you really have to do this?

The way I read the bug report is:
If you disable IPv6 (which would only be configured by SLAAC anyway, so your network already is opted-in?) then booting up causes issues?
Why would you disable IPv6 then? I mean there is no good reason to NOT support IPv6 in 2018... Yes corporate networks and stuff but I am not sorry.. I has been many years to upgrade your legacy IT…
