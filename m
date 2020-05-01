From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/tests: add systemd-networkd-ipv6-prefix-delegation
Date: Fri, 01 May 2020 14:52:21 +0000
Message-ID: <86471.rc418576222@nixpkgs.nixlore.dev>
In-Reply-To: <86471.rc418566888@nixpkgs.nixlore.dev>
References: <86471@nixpkgs.nixlore.dev> <86471.rc418566888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86471#discussion_r418576222
X-GitHub-Login: andir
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

No, the `network-online.target` spawns a service that waits for networkd/or whatever to signal (via dbus) that the system is now online and block the target goal until then.
