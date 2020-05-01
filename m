From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/tests: add systemd-networkd-ipv6-prefix-delegation
Date: Fri, 01 May 2020 14:31:48 +0000
Message-ID: <86471.rc418566888@nixpkgs.nixlore.dev>
In-Reply-To: <86471.patch.47529bcf7ffe@nixpkgs.nixlore.dev>
References: <86471@nixpkgs.nixlore.dev> <86471.patch.47529bcf7ffe@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86471#discussion_r418566888
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/systemd-networkd-ipv6-prefix-delegation.nix b/nixos/tests/systemd-networkd-ipv6-prefix-delegation.nix
> @@ -0,0 +1,298 @@
> [...]
> +              { addressConfig.Address = "FD42::1/128"; }
> +            ];
> +          };
> +        };
> +      };
> +
> +      # make the network-online target a requirement, we wait for it in our test script
> +      systemd.targets.network-online.wantedBy = [ "multi-user.target" ];

Hrm, I don't see us waiting for `router`'s `multi-user.target` anywhere in the test script, we wait for `systemd-networkd`, which should already be part of `multi-user.target` - we might just want to drop this line, and wait for `router` to reach `systemd-networkd.service`, and later `network-online.target` in the test script.
