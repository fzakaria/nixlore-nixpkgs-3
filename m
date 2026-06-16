From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] fetchPnpmCache: init
Date: Tue, 16 Jun 2026 17:59:10 +0000
Message-ID: <531657.rc3422917259@nixpkgs.nixlore.dev>
In-Reply-To: <531657.patch.03bee63463c4@nixpkgs.nixlore.dev>
References: <531657@nixpkgs.nixlore.dev> <531657.patch.03bee63463c4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531657#discussion_r3422917259
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260616175910.iLtE_iWlsGX4TxMnHbH8e5k-RNt_p34J1BzuB5kivNs@z>

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -2911,6 +2911,11 @@ with pkgs;
>      pnpmConfigHook
>      ;
>  
> +  inherit (callPackages ../build-support/node/fetch-pnpm-cache { })
> +    fetchPnpmCache
> +    pnpmCacheConfigHook

I think this should probably go in `by-name`
