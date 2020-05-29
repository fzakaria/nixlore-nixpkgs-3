From: "kfiz" <kfiz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_tasks/network-interfaces.nix:_Enable_ip=5Fforwa?= =?utf-8?q?rding_for_ipv4_and_p=E2=80=A6?=
Date: Fri, 29 May 2020 23:05:03 +0000
Message-ID: <62671.rc432776103@nixpkgs.nixlore.dev>
In-Reply-To: <62671.rc430048221@nixpkgs.nixlore.dev>
References: <62671@nixpkgs.nixlore.dev> <62671.rc430048221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62671#discussion_r432776103
X-GitHub-Login: kfiz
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

@flokli What do you think. Are we good to go?
