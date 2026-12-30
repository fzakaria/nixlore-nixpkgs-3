From: "GZGavinZhao" <GZGavinZhao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] radiance: init at 2.13.0
Date: Wed, 30 Dec 2026 19:30:34 +0000
Message-ID: <606316.rc5102209637@nixpkgs.nixlore.dev>
In-Reply-To: <606316.rc5037413049@nixpkgs.nixlore.dev>
References: <606316@nixpkgs.nixlore.dev> <606316.rc5037413049@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606316#discussion_r5102209637
X-GitHub-Login: GZGavinZhao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ra/radiance/package.nix b/pkgs/by-name/ra/radiance/package.nix
> @@ -0,0 +1,95 @@
> [...]
> +  rocmPackages,
> +  rocmGpuTargets ? rocmPackages.clr.localGpuTargets or rocmPackages.clr.gpuTargets,
> +
> +  ffmpeg,
> +  openssl,
> +}:
> +let
> +  # Remove unsupported targets - maybe this should be an explicit list instead?

Sorry for the delay. Opinion not strongly held but I still think list/set intersection is the right approach. Plus, since we already have the `meta.broken = supportedRocmGpuTargets == [ ];` check in place, I think @Wulfsta's `lib.intersectLists` change above is the correct one to have.

There is a `selectGpuTargets` helper function from `clr` but currently it's not being used anywhere and it intersects against `clr.localGpuTargets`, which is by default / oftentimes null 😅 Even if it works, we still need to include the `radianceGpuTargets` list either way. Maybe we'll find a better API in the future, but I think after applying @Wulfsta's change above `radiance` is already working and we don't need perfect to be the enemy of good.
