From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/tests: add systemd-networkd-ipv6-prefix-delegation
Date: Fri, 01 May 2020 14:24:40 +0000
Message-ID: <86471.rc418563589@nixpkgs.nixlore.dev>
In-Reply-To: <86471.patch.47529bcf7ffe@nixpkgs.nixlore.dev>
References: <86471@nixpkgs.nixlore.dev> <86471.patch.47529bcf7ffe@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86471#discussion_r418563589
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/systemd-networkd-ipv6-prefix-delegation.nix b/nixos/tests/systemd-networkd-ipv6-prefix-delegation.nix
> @@ -0,0 +1,298 @@
> [...]
> +              set PrefixLength = pick-first-value(binary-to-ascii(10, 8, ":", substring(suffix(option dhcp6.ia-pd, 17), 0, 1)), "n/a");
> +              log(concat(IP, " ", Prefix, " ", PrefixLength));
> +              execute("/run/wrappers/bin/add-dhcpd-lease", concat(Prefix,"/",PrefixLength), IP);
> +            }
> +          '';
> +        };
> +
> +        # Finally we have to set up the router advertisments. While we could be

```suggestion
        # Finally we have to set up the router advertisements. While we could be
```
