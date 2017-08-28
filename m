From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/networking-interfaces: make static routes configurable
Date: Mon, 28 Aug 2017 18:57:34 +0000
Message-ID: <27688.rc135604638@nixpkgs.nixlore.dev>
In-Reply-To: <27688.patch.c1bed05e3417@nixpkgs.nixlore.dev>
References: <27688@nixpkgs.nixlore.dev> <27688.patch.c1bed05e3417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27688#discussion_r135604638
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/tasks/network-interfaces.nix b/nixos/modules/tasks/network-interfaces.nix
> @@ -116,6 +116,40 @@ let
> [...]
> +        type = types.addCheck types.int (n: n >= 0 && n <= (if v == 4 then 32 else 128));
> +        description = ''
> +          Subnet mask of the network, specified as the number of
> +          bits in the prefix (<literal>${if v == 4 then "24" else "64"}</literal>).
> +        '';
> +      };
> +
> +      nextHop = mkOption {

Calling this option `nextHop` is IMHO a bit misleading because there is a `nexthop` option in `ip route` that is used for multipath routes yet this option only sets `via`.
