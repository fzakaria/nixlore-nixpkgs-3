From: "lhecker" <lhecker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/firewalld: Fix zones not allowing for target=default
Date: Sat, 12 Dec 2026 22:12:31 +0000
Message-ID: <600389.rc4900925593@nixpkgs.nixlore.dev>
In-Reply-To: <600389.rc4897055325@nixpkgs.nixlore.dev>
References: <600389@nixpkgs.nixlore.dev> <600389.rc4897055325@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600389#discussion_r4900925593
X-GitHub-Login: lhecker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261212221231.B1w9dxI-2TX2BfX4FFwHBnu-Lk8B0mqpOe685U1Xhi0@z>

> diff --git a/nixos/modules/services/networking/firewalld/zone.nix b/nixos/modules/services/networking/firewalld/zone.nix
> @@ -93,13 +93,13 @@ in
> [...]
>              "ACCEPT"
>              "%%REJECT%%"
>              "DROP"
> -          ];
> -          description = "Action for packets that doesn't match any rules.";
> -          default = "%%REJECT%%";
> +          ]);
> +          description = "Action for packets that doesn't match any rules. If null, ICMP are accepted and all other packets are rejected (default behavior).";

I wanted to express that `null` results in a "target=default" value in firewalld. But I agree that yours sounds better.
