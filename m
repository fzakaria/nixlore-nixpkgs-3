From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] ds4: init at 0-unstable-2026-09-16
Date: Sun, 27 Sep 2026 14:06:45 +0000
Message-ID: <565378.rc4115633304@nixpkgs.nixlore.dev>
In-Reply-To: <565378.patch.09fd31d397f5@nixpkgs.nixlore.dev>
References: <565378@nixpkgs.nixlore.dev> <565378.patch.09fd31d397f5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565378#discussion_r4115633304
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260927140645.A4X8-YhM2j4xFU8xLL8qMYz2Yh_bvXNNnmwOg2prugk@z>

> diff --git a/nixos/modules/services/misc/ds4.nix b/nixos/modules/services/misc/ds4.nix
> @@ -0,0 +1,320 @@
> [...]
> +
> +        - `ds4`: CPU-only build
> +        - `ds4-rocm`: ROCm build (AMD GPUs, e.g. Strix Halo)
> +        - `ds4-cuda`: CUDA build (NVIDIA GPUs)
> +
> +        The GPU variants are compiled for a specific GPU arch (see the package
> +        `cudaArch`/`rocmArch` options) and must be built on a machine carrying
> +        the matching toolchain.

You mean where the GPU is installed? Don't we need to open the sandbox for that? If it is about the SDK itself, then that is a none issue for nixos.
