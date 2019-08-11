From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_=F0=9F=90=89=F0=9F=94=A5=F0=9F=92=80_(draft)_(W?= =?utf-8?q?IP)_wireguard:_allow_whole-internet_VPN_configuration_(do_not_m?= =?utf-8?q?erge)_=F0=9F=92=80=F0=9F=94=A5=F0=9F=90=89?=
Date: Sun, 11 Aug 2019 19:35:29 +0000
Message-ID: <66300.rc312751653@nixpkgs.nixlore.dev>
In-Reply-To: <66300.rc311788643@nixpkgs.nixlore.dev>
References: <66300@nixpkgs.nixlore.dev> <66300.rc311788643@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66300#discussion_r312751653
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/wireguard.nix b/nixos/modules/services/networking/wireguard.nix
> @@ -316,12 +329,22 @@ let
>            wg set ${name} private-key ${privKey} ${
>              optionalString (values.listenPort != null) " listen-port ${toString values.listenPort}"}
>  
> +          ${optionalString (values.fwmark != null) ''
> +            wg set ${name} fwmark "${toString values.fwmark}"
> +            ip rule add not fwmark "${toString values.fwmark}" table "${toString values.table}"
> +            ip rule add table "${values.table}" suppress_prefixlength 0

```suggestion
            ip rule add table main suppress_prefixlength 0
```

That line should be `main` - we want to suppress the default route in the main routing table.

This seems to also be missing IPv6 support.


I agree with @zx2c4 this shouldn't be conditionalized on fwmark being set, but we probably shouldn't conditionalize on "allowed-ips contain a default route" either.

Users might set `allowedIPsAsRoutes` to false, configure peers with `::/0`, `0.0.0.0/0`, and add routes manually, or have a routing daemon doing it - in that case, we don't really have control about whether a default route is inserted.

Still, we should provide an option to enable the "fancy table stuff" and configure the routing table name and fwmark number being used.
