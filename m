From: "dongcarl" <dongcarl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/bitcoind: add bitcoind service
Date: Sat, 24 Nov 2018 02:01:47 +0000
Message-ID: <50618.rc236029873@nixpkgs.nixlore.dev>
In-Reply-To: <50618.rc236016404@nixpkgs.nixlore.dev>
References: <50618@nixpkgs.nixlore.dev> <50618.rc236016404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50618#discussion_r236029873
X-GitHub-Login: dongcarl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/bitcoind.nix b/nixos/modules/services/networking/bitcoind.nix
> @@ -0,0 +1,196 @@
> [...]
> +          type = types.nullOr types.ints.u16;
> +          default = null;
> +          description = "Override the default port on which to listen for JSON-RPC connections.";
> +        };
> +        users = mkOption {
> +          default = {};
> +          example = {
> +            alice.passwordHMAC = "f7efda5c189b999524f151318c0c86$d5b51b3beffbc02b724e5d095828e0bc8b2456e9ac8757ae3211a5d9b16a22ae";

I was copying the example of https://github.com/NixOS/nixpkgs/blob/af9ba3758fe4061ca755ae3a1baee17800c09d9f/nixos/modules/config/users-groups.nix#L447, should that be changed as well?
