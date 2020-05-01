From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/tests: add systemd-networkd-ipv6-prefix-delegation
Date: Fri, 01 May 2020 13:54:11 +0000
Message-ID: <86471.rc418550642@nixpkgs.nixlore.dev>
In-Reply-To: <86471.patch.47529bcf7ffe@nixpkgs.nixlore.dev>
References: <86471@nixpkgs.nixlore.dev> <86471.patch.47529bcf7ffe@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86471#discussion_r418550642
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/systemd-networkd-ipv6-prefix-delegation.nix b/nixos/tests/systemd-networkd-ipv6-prefix-delegation.nix
> @@ -0,0 +1,295 @@
> [...]
> +        # Configure the DHCPv6 server
> +        #
> +        # We will hand out /48 prefixes from the subnet 2001:DB8:f000::/36.
> +        # That gives us ~8k prefixes. That should be enough for this test.
> +        #
> +        # Since (usually) you will not receive a prefix with the router
> +        # advertisements we also hand out /128 leases from the range
> +        # 2001:DB8:0000:0000:ffff::/112.

```suggestion
        # 2001:DB8:0000:0000:FFFF::/112.
```

etc.
