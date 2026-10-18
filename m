From: "ccicnce113424" <ccicnce113424@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] linuxPackages.nvidiaPackages: build each driver in a scope, expose the userspace tools without a kernel
Date: Sun, 18 Oct 2026 04:16:44 +0000
Message-ID: <570177.rc4305692237@nixpkgs.nixlore.dev>
In-Reply-To: <570177.rc4258070410@nixpkgs.nixlore.dev>
References: <570177@nixpkgs.nixlore.dev> <570177.rc4258070410@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570177#discussion_r4305692237
X-GitHub-Login: ccicnce113424
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261018041644.lIBTLeZ6LZLSr8hnaasb6ZdTLbSxGvTK5kPdfBpYDko@z>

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

The kernel-side `nvidiaPackages` is deliberately not recursed; that would turn every userspace member into a release job. The branch scopes, `nvidiaModules` and the top-level `nvidiaPackages` are the ones that recurse, and the modules are reached through `linuxPackages.nvidiaModules`.
