From: "PedroHLC" <PedroHLC@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] linuxPackages.nvidiaPackages: build each driver in a scope, expose the userspace tools without a kernel
Date: Tue, 13 Oct 2026 11:32:01 +0000
Message-ID: <570177.rc4258070410@nixpkgs.nixlore.dev>
In-Reply-To: <570177.patch.7ec7621e3f9d@nixpkgs.nixlore.dev>
References: <570177@nixpkgs.nixlore.dev> <570177.patch.7ec7621e3f9d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570177#discussion_r4258070410
X-GitHub-Login: PedroHLC
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261013113201.KP0XjdZ01gMEq8mT3T6d8tpmG--F3r1mmn5qYS8GlmA@z>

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

It's been like 5 years since `nvidiaPackages` was introduced; don't we have a better solution for this, like explicitly telling the eval job to recurse into `nvidiaPackages`? These aliases are at least confusing and a pain to override. Cc @Kiskae
