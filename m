From: "dongcarl" <dongcarl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/bitcoind: add bitcoind service
Date: Sat, 24 Nov 2018 02:05:07 +0000
Message-ID: <50618.rc236029926@nixpkgs.nixlore.dev>
In-Reply-To: <50618.rc236016245@nixpkgs.nixlore.dev>
References: <50618@nixpkgs.nixlore.dev> <50618.rc236016245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50618#discussion_r236029926
X-GitHub-Login: dongcarl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/bitcoind.nix b/nixos/modules/services/networking/bitcoind.nix
> @@ -0,0 +1,196 @@
> [...]
> +        example = 4000;
> +        description = "Override the default database cache size in megabytes.";
> +      };
> +      prune = mkOption {
> +        type = types.nullOr (types.coercedTo
> +          (types.enum [ "disable" "manual" ])
> +          (x: if x == "disable" then 0 else 1)
> +          types.ints.unsigned

I don't think that would work, because I want the user to be able to specify an unsigned integer as well. Here's the original, unmodified bitcoind help for the `-prune` option:
```
  -prune=<n>
       Reduce storage requirements by enabling pruning (deleting) of old
       blocks. This allows the pruneblockchain RPC to be called to
       delete specific blocks, and enables automatic pruning of old
       blocks if a target size in MiB is provided. This mode is
       incompatible with -txindex and -rescan. Warning: Reverting this
       setting requires re-downloading the entire blockchain. (default:
       0 = disable pruning blocks, 1 = allow manual pruning via RPC,
       >=550 = automatically prune block files to stay under the
       specified target size in MiB)
```
