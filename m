From: "diogotcorreia" <diogotcorreia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] fetchPnpmCache: init
Date: Tue, 22 Dec 2026 17:21:03 +0000
Message-ID: <531657.rc5021113422@nixpkgs.nixlore.dev>
In-Reply-To: <531657.rc3422917259@nixpkgs.nixlore.dev>
References: <531657@nixpkgs.nixlore.dev> <531657.rc3422917259@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531657#discussion_r5021113422
X-GitHub-Login: diogotcorreia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261222172103.eYZRE8QmLKo4BlWvAwRE1Oa5rGiVwZlA6hVom8nHfB0@z>

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -2911,6 +2911,11 @@ with pkgs;
>      pnpmConfigHook
>      ;
>  
> +  inherit (callPackages ../build-support/node/fetch-pnpm-cache { })
> +    fetchPnpmCache
> +    pnpmCacheConfigHook

Not sure if this comment is outdated, but `fetchPnpmCache` and `pnpmCacheConfigHook` seem fine here, just like their old cousins. `pnpm-mirror` is in `by-name`, which seems fine too.
