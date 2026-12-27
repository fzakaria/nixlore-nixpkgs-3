From: "LunNova" <LunNova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] radiance: init at 2.13.0
Date: Sun, 27 Dec 2026 14:54:44 +0000
Message-ID: <606316.rc5066886357@nixpkgs.nixlore.dev>
In-Reply-To: <606316.rc5037413049@nixpkgs.nixlore.dev>
References: <606316@nixpkgs.nixlore.dev> <606316.rc5037413049@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606316#discussion_r5066886357
X-GitHub-Login: LunNova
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

uh so like having a supported pattern for this that doesn't suck for the package set would be nice
sorry for this being a mess
it'll kinda suck for now
