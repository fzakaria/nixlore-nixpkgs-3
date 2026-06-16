From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] fetchPnpmCache: init
Date: Tue, 16 Jun 2026 17:59:10 +0000
Message-ID: <531657.rc3422917259@nixpkgs.nixlore.dev>
In-Reply-To: <531657.patch.f4f5b4e5d41c@nixpkgs.nixlore.dev>
References: <531657@nixpkgs.nixlore.dev> <531657.patch.f4f5b4e5d41c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531657#discussion_r3422917259
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260616175910.SzBYC2j5DMk5Ta1h5fGl9DBTCNzzmbhtLCq1-p4p2qU@z>

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -2911,6 +2911,11 @@ with pkgs;
>      pnpmConfigHook
>      ;
>  
> +  inherit (callPackages ../build-support/node/fetch-pnpm-cache { })
> +    fetchPnpmCache
> +    pnpmCacheConfigHook

I think this should probably go in `by-name`
