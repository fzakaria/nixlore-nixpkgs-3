From: "dongcarl" <dongcarl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/bitcoind: add bitcoind service
Date: Sun, 18 Nov 2018 23:53:30 +0000
Message-ID: <50618.rc234469071@nixpkgs.nixlore.dev>
In-Reply-To: <50618.rc234468495@nixpkgs.nixlore.dev>
References: <50618@nixpkgs.nixlore.dev> <50618.rc234468495@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50618#discussion_r234469071
X-GitHub-Login: dongcarl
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

Right, I'll do this in a future PR, but yeah submodules are super nice, and I used it for `rpc.users`.
