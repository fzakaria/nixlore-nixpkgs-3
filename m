From: "Wulfsta" <Wulfsta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] radiance: init at 2.13.0
Date: Wed, 23 Dec 2026 19:12:53 +0000
Message-ID: <606316.rc5037413049@nixpkgs.nixlore.dev>
In-Reply-To: <606316.patch.d1fc79fb10d7@nixpkgs.nixlore.dev>
References: <606316@nixpkgs.nixlore.dev> <606316.patch.d1fc79fb10d7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606316#discussion_r5037413049
X-GitHub-Login: Wulfsta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261223191253.pOIVvu00tdw13K4VORrJAjeciKbedBRi5kao2YYtWY8@z>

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

Calling this out because I don't know the right way to handle it.
