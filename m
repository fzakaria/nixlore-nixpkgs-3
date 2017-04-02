From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Add services for Bitcoin, Dash, Parity and Monero
Date: Sun, 02 Apr 2017 22:00:06 +0000
Message-ID: <24576.rc109321385@nixpkgs.nixlore.dev>
In-Reply-To: <24576.patch.a6542ecf1e7b@nixpkgs.nixlore.dev>
References: <24576@nixpkgs.nixlore.dev> <24576.patch.a6542ecf1e7b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24576#discussion_r109321385
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/blockchain/bitcoin-core-generic.nix b/nixos/modules/services/blockchain/bitcoin-core-generic.nix
> @@ -0,0 +1,123 @@
> [...]
> +        type = types.package;
> +      };
> +
> +      user = mkOption {
> +         default = defaultUser;
> +         description = userDescription;
> +         type = types.str;
> +      };

since static user/group names are allocated, it is not really configurable. I would just drop these two options here and in every other service.
