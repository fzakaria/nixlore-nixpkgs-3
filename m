From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_tasks/network-interfaces.nix:_Enable_ip=5Fforwa?= =?utf-8?q?rding_for_ipv4_and_p=E2=80=A6?=
Date: Sun, 24 May 2020 21:44:18 +0000
Message-ID: <62671.rc429678167@nixpkgs.nixlore.dev>
In-Reply-To: <62671.rc429631744@nixpkgs.nixlore.dev>
References: <62671@nixpkgs.nixlore.dev> <62671.rc429631744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62671#discussion_r429678167
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/tasks/network-interfaces.nix b/nixos/modules/tasks/network-interfaces.nix
> @@ -1055,11 +1055,13 @@ in
> [...]
> +      "net.ipv4.conf.all.forwarding" = mkDefault (any (i: i.proxyARP) interfaces);
>        "net.ipv6.conf.all.disable_ipv6" = mkDefault (!cfg.enableIPv6);
>        "net.ipv6.conf.default.disable_ipv6" = mkDefault (!cfg.enableIPv6);
>        "net.ipv6.conf.all.forwarding" = mkDefault (any (i: i.proxyARP) interfaces);
>      } // listToAttrs (flip concatMap (filter (i: i.proxyARP) interfaces)
> -        (i: forEach [ "4" "6" ] (v: nameValuePair "net.ipv${v}.conf.${replaceChars ["."] ["/"] i.name}.proxy_arp" true)))
> +        (i: [(nameValuePair "net.ipv4.conf.${replaceChars ["."] ["/"] i.name}.proxy_arp" true)
> +             (nameValuePair "net.ipv6.conf.${replaceChars ["."] ["/"] i.name}.proxy_ndp" true)]))

`proxyARP` shouldn't enable proxy NDP - these are two different concepts, and we shouldn't mix them. Given it never worked, I don't see a problem with removing the (disfunctional and dangerous) proxy NDP part.
