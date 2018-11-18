From: "jb55" <jb55@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/bitcoind: add bitcoind service
Date: Sun, 18 Nov 2018 23:40:56 +0000
Message-ID: <50618.rc234468495@nixpkgs.nixlore.dev>
In-Reply-To: <50618.patch.f15118a883d5@nixpkgs.nixlore.dev>
References: <50618@nixpkgs.nixlore.dev> <50618.patch.f15118a883d5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50618#discussion_r234468495
X-GitHub-Login: jb55
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/bitcoind.nix b/nixos/modules/services/networking/bitcoind.nix
> @@ -0,0 +1,181 @@
> [...]
> +          type = with types; loaOf (submodule rpcUserOpts);
> +          description = ''
> +            RPC user information for JSON-RPC connnections.
> +          '';
> +        };
> +      };
> +
> +      testnet = mkOption {

not sure if we wan't to deal with this now or in a later PR, but there's currently no way to run both mainnet and testnet. Check out the [clightning service](https://github.com/NixOS/nixpkgs/blob/22c48d88016f727715f7db8dcf1c39fed4a5c0a6/nixos/modules/services/networking/clightning.nix#L27) I just packaged to see how this might be done.
