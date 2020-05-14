From: "brainrake" <brainrake@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_tasks/network-interfaces.nix:_Enable_ip=5Fforwa?= =?utf-8?q?rding_for_ipv4_and_p=E2=80=A6?=
Date: Thu, 14 May 2020 19:05:08 +0000
Message-ID: <62671.rc425367258@nixpkgs.nixlore.dev>
In-Reply-To: <62671.patch.5d3a72f68394@nixpkgs.nixlore.dev>
References: <62671@nixpkgs.nixlore.dev> <62671.patch.5d3a72f68394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62671#discussion_r425367258
X-GitHub-Login: brainrake
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/tasks/network-interfaces.nix b/nixos/modules/tasks/network-interfaces.nix
> @@ -963,11 +963,14 @@ in
> [...]
>      boot.kernel.sysctl = {
> +      "net.ipv4.conf.all.forwarding" = mkDefault (any (i: i.proxyARP) interfaces);
>        "net.ipv6.conf.all.disable_ipv6" = mkDefault (!cfg.enableIPv6);
>        "net.ipv6.conf.default.disable_ipv6" = mkDefault (!cfg.enableIPv6);
>        "net.ipv6.conf.all.forwarding" = mkDefault (any (i: i.proxyARP) interfaces);
>      } // listToAttrs (flip concatMap (filter (i: i.proxyARP) interfaces)
> -        (i: flip map [ "4" "6" ] (v: nameValuePair "net.ipv${v}.conf.${i.name}.proxy_arp" true)))
> +        (i: flip map [ "4" "6" ] (v: if v == "4"

the `if` can be all the way inside, like `${if v == "4" then "arp" else "ndp"}`
