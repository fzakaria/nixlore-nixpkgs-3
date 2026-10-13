From: "ccicnce113424" <ccicnce113424@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] linuxPackages.nvidiaPackages: build each driver in a scope, expose the userspace tools without a kernel
Date: Tue, 13 Oct 2026 15:39:23 +0000
Message-ID: <570177.rc4260750749@nixpkgs.nixlore.dev>
In-Reply-To: <570177.rc4258070410@nixpkgs.nixlore.dev>
References: <570177@nixpkgs.nixlore.dev> <570177.rc4258070410@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570177#discussion_r4260750749
X-GitHub-Login: ccicnce113424
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261013153923.lRHAPIvmcZriOE0uiVUEFk4AzKWzTAGgNWLj9AHkcDU@z>

> diff --git a/pkgs/top-level/linux-kernels.nix b/pkgs/top-level/linux-kernels.nix
> @@ -362,23 +362,31 @@ in
> [...]
> +        nvidiaPackages = callPackage ../os-specific/linux/nvidia-x11 {
> +          inherit kernel kernelModuleMakeFlags;
> +        };
> +
> +        # These name the driver of the corresponding branch. They cannot
> +        # deprecate themselves: this set is merged into `pkgs`, the release
> +        # walk reads the output path of every attribute, and the eval job
> +        # treats a warning as a failure.

Hydra should build them now. The branch scopes and the kernel-side `nvidiaPackages` both carry `recurseForDerivations`, so the release walk reaches `.driver`, the tools and `.mod`/`.open`, while the removed output names sit behind `config.allowAliases` and are absent from the release config.
