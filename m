From: "kfiz" <kfiz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_tasks/network-interfaces.nix:_Enable_ip=5Fforwa?= =?utf-8?q?rding_for_ipv4_and_p=E2=80=A6?=
Date: Sun, 24 May 2020 20:11:18 +0000
Message-ID: <62671.rc429670811@nixpkgs.nixlore.dev>
In-Reply-To: <62671.rc429631744@nixpkgs.nixlore.dev>
References: <62671@nixpkgs.nixlore.dev> <62671.rc429631744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62671#discussion_r429670811
X-GitHub-Login: kfiz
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

Hmm...you are right. Setting proxy_ndp alone is not enough to make this work.

The question for me here would be whether a user who sets this knows that she has to additionally set something like `ip -6 neigh add proxy <ip> dev <if>` or not. If she is aware of this then this PR is aligned with her expectations, if not than obviously not.

In any way, another way to go apart from your suggestion would be to generate a warning message that tells users that additional settings have to be specified for this to work and alternatively point to ndppd.
