From: "netixx" <netixx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/networkd: improved behavior with networking.enableIPv6=false
Date: Sun, 29 Apr 2018 10:59:09 +0000
Message-ID: <35841.rc184879090@nixpkgs.nixlore.dev>
In-Reply-To: <35841.patch.6e78964b2cbe@nixpkgs.nixlore.dev>
References: <35841@nixpkgs.nixlore.dev> <35841.patch.6e78964b2cbe@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35841#discussion_r184879090
X-GitHub-Login: netixx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/tasks/network-interfaces-systemd.nix b/nixos/modules/tasks/network-interfaces-systemd.nix
> @@ -53,20 +59,27 @@ in
> [...]
>              DHCP = override (dhcpStr cfg.useDHCP);
> -          } // optionalAttrs (gateway != [ ]) {
> -            gateway = override gateway;
> +          } // optionalAttrs (defaultGateways != [ ]) {
> +            gateway = override defaultGateways;
>            } // optionalAttrs (domains != [ ]) {
>              domains = override domains;
> +          } // optionalAttrs (! cfg.enableIPv6) {

This part is still causing problems when using vlans (because the property is merged twice, see other comments)
