From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: networking.interfaces.<name?>.proxyARP doesn't enable IPv4 forwarding
Date: Sat, 01 Jun 2019 10:39:00 +0000
Message-ID: <62339.c497933429@nixpkgs.nixlore.dev>
In-Reply-To: <62339@nixpkgs.nixlore.dev>
References: <62339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/62339#issuecomment-497933429
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The description states the following:
```
          WARNING: turns on ip-routing, so if you have multiple interfaces, you
          should think of the consequence and setup firewall rules to limit this.
```
and also:
```
(and proxy_ndp for ipv6)
```

But the implementation seems to neither enable forwarding for IPv6 nor `proxy_ndp` for IPv6 (form `nixos/modules/tasks/network-interfaces.nix`):
```nix
boot.kernel.sysctl = {
      "net.ipv6.conf.all.forwarding" = mkDefault (any (i: i.proxyARP) interfaces);
    } // listToAttrs (flip concatMap (filter (i: i.proxyARP) interfaces)
        (i: flip map [ "4" "6" ] (v: nameValuePair "net.ipv${v}.conf.${i.name}.proxy_arp" true)));
```

`proxy_ndp` is missing since 59f512ef7d2137586330f2cabffc41a70f4f0346 which also broke IPv4 forwarding (completely removed since b250ac929075d4ea2b186046bf28e5519ca9faae).
