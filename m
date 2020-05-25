From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_tasks/network-interfaces.nix:_Enable_ip=5Fforwa?= =?utf-8?q?rding_for_ipv4_and_p=E2=80=A6?=
Date: Mon, 25 May 2020 18:57:36 +0000
Message-ID: <62671.rc430048221@nixpkgs.nixlore.dev>
In-Reply-To: <62671.patch.5d3a72f68394@nixpkgs.nixlore.dev>
References: <62671@nixpkgs.nixlore.dev> <62671.patch.5d3a72f68394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62671#discussion_r430048221
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/tasks/network-interfaces.nix b/nixos/modules/tasks/network-interfaces.nix
> @@ -1055,11 +1055,12 @@ in
>        optionalString hasBonds "options bonding max_bonds=0";
>  
>      boot.kernel.sysctl = {
> +      "net.ipv4.conf.all.forwarding" = mkDefault (any (i: i.proxyARP) interfaces);
>        "net.ipv6.conf.all.disable_ipv6" = mkDefault (!cfg.enableIPv6);
>        "net.ipv6.conf.default.disable_ipv6" = mkDefault (!cfg.enableIPv6);
>        "net.ipv6.conf.all.forwarding" = mkDefault (any (i: i.proxyARP) interfaces);

Sorry, I missed this line. With all the NDP stuff gone, we also shouldn't enable ipv6 forwarding on `proxyARP` anymore.

This however now should get a release note entry now.
