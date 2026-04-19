From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages: prepare for enabling strictDeps
Date: Sun, 19 Apr 2026 10:48:53 +0000
Message-ID: <511229.rc3106702045@nixpkgs.nixlore.dev>
In-Reply-To: <511229.patch.294d3bdb0102@nixpkgs.nixlore.dev>
References: <511229@nixpkgs.nixlore.dev> <511229.patch.294d3bdb0102@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511229#discussion_r3106702045
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260419104853.aEB5hRsXj8Wwv4trWhyCr0zIGehKkAz09y-Zlyac9dU@z>

> diff --git a/pkgs/development/haskell-modules/configuration-nix.nix b/pkgs/development/haskell-modules/configuration-nix.nix
> @@ -2266,6 +2281,318 @@ builtins.intersectAttrs super {
>      in
>      super.iserv-proxy.overrideScope (_: overlay);
> 
> +  # When a build fails with one of
> +  #   * Haskell pre-processor: could not execute: <tool>
> +  #   * <tool>: createProcess: posix_spawnp: does not exist
> +  # it's because the library lacks 'build-tool-depends: <tool>'.
> +  # Note cabal2nix hides this for a few tools, e.g.

b) is unrelated to cabal2nix.
