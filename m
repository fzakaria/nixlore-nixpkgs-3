From: "GZGavinZhao" <GZGavinZhao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] radiance: init at 2.13.0
Date: Thu, 24 Dec 2026 01:15:40 +0000
Message-ID: <606316.rc5040661643@nixpkgs.nixlore.dev>
In-Reply-To: <606316.rc5037413049@nixpkgs.nixlore.dev>
References: <606316@nixpkgs.nixlore.dev> <606316.rc5037413049@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606316#discussion_r5040661643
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

Since the project advertises an explicit list of supported (GPU) targets, I think it makes sense to do a naive set intersection between `rocmGpuTargets` and raidance's supported GPU target list, then error if this set is empty.
