From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/tests: add systemd-networkd-ipv6-prefix-delegation
Date: Fri, 01 May 2020 14:28:45 +0000
Message-ID: <86471.rc418565457@nixpkgs.nixlore.dev>
In-Reply-To: <86471.patch.47529bcf7ffe@nixpkgs.nixlore.dev>
References: <86471@nixpkgs.nixlore.dev> <86471.patch.47529bcf7ffe@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86471#discussion_r418565457
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/systemd-networkd-ipv6-prefix-delegation.nix b/nixos/tests/systemd-networkd-ipv6-prefix-delegation.nix
> @@ -0,0 +1,298 @@
> [...]
> +              {
> +                ipv6PrefixConfig = {
> +                  AddressAutoconfiguration = true;
> +                  PreferredLifetimeSec = 1800;
> +                  ValidLifetimeSec = 1800;
> +                };
> +              }
> +            ];

It's probably not too complicated to set `IPv6PrefixDelegation = yes` above, and check for some ULA prefix to be around on the client, shouldn't it? Otherwise, maybe degrade this config to a comment?
