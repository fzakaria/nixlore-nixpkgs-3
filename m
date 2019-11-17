From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] systemd-networkd: add DHCPServer test
Date: Sun, 17 Nov 2019 12:17:21 +0000
Message-ID: <73505.rc347133089@nixpkgs.nixlore.dev>
In-Reply-To: <73505.patch.0a49d329cb34@nixpkgs.nixlore.dev>
References: <73505@nixpkgs.nixlore.dev> <73505.patch.0a49d329cb34@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73505#discussion_r347133089
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/systemd-networkd-dhcpserver.nix b/nixos/tests/systemd-networkd-dhcpserver.nix
> @@ -0,0 +1,61 @@
> [...]
> +        useNetworkd = true;
> +        useDHCP = false;
> +        firewall.enable = false;
> +        interfaces.eth1.useDHCP = true;
> +      };
> +    };
> +  };
> +  testScript = { ... }: ''

```
  testScript = { ... }: ''
    router.wait_for_unit("systemd-networkd-wait-online.service")
    client.wait_for_unit("systemd-networkd-wait-online.service")
    client.wait_until_succeeds("ping -c 5 10.0.0.1")
    router.wait_until_succeeds("ping -c 5 10.0.0.100")
  '';
```
