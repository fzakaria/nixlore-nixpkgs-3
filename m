From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/tests: add systemd-networkd-ipv6-prefix-delegation
Date: Fri, 01 May 2020 13:53:51 +0000
Message-ID: <86471.rc418550491@nixpkgs.nixlore.dev>
In-Reply-To: <86471.patch.47529bcf7ffe@nixpkgs.nixlore.dev>
References: <86471@nixpkgs.nixlore.dev> <86471.patch.47529bcf7ffe@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86471#discussion_r418550491
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/systemd-networkd-ipv6-prefix-delegation.nix b/nixos/tests/systemd-networkd-ipv6-prefix-delegation.nix
> @@ -0,0 +1,295 @@
> [...]
> +          exec ${pkgs.iproute}/bin/ip -6 route replace "$1" via "$2"
> +        '';
> +        capabilities = "cap_net_admin+ep";
> +      };
> +      services = {
> +        # Configure the DHCPv6 server
> +        #
> +        # We will hand out /48 prefixes from the subnet 2001:DB8:f000::/36.

```suggestion
        # We will hand out /48 prefixes from the subnet 2001:DB8:F000::/36.
```
