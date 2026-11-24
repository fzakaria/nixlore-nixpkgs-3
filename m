From: "asosnovsky" <asosnovsky@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] ds4: init at 0-unstable-2026-09-16
Date: Tue, 24 Nov 2026 17:35:09 +0000
Message-ID: <565378.rc4684027606@nixpkgs.nixlore.dev>
In-Reply-To: <565378.rc4115633304@nixpkgs.nixlore.dev>
References: <565378@nixpkgs.nixlore.dev> <565378.rc4115633304@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565378#discussion_r4684027606
X-GitHub-Login: asosnovsky
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261124173509.J2J2IC7sMj_k7REdsZKQvbg-kgiM3UVbNEoZoD-KDeI@z>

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

Sorry that was on me, I didn't fully audit the clanker's comment.
The GPU packages can build in the normal Nix sandbox, You don’t have to loosen the sandbox. Building never touches a GPU.

I updated it to say " Builds can run on a machine without a GPU."

I actually build the pkgs on a machine without a gpu at all and it still works fine on my framework desktop
