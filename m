From: "ccicnce113424" <ccicnce113424@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] linuxPackages.nvidiaPackages: build each driver in a scope, expose the userspace tools without a kernel
Date: Tue, 13 Oct 2026 15:14:10 +0000
Message-ID: <570177.rc4260461093@nixpkgs.nixlore.dev>
In-Reply-To: <570177.rc4258070410@nixpkgs.nixlore.dev>
References: <570177@nixpkgs.nixlore.dev> <570177.rc4258070410@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570177#discussion_r4260461093
X-GitHub-Login: ccicnce113424
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261013151410.asngSNwq0c4O8GcWrNJ6gPakIuc2fFUmuhG7SjBAO3o@z>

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

I checked this again and I was wrong. The release walk only descends into sets with `recurseForDerivations` (`pkgs/top-level/release-lib.nix:207-212`), and neither `linuxPackages.nvidiaPackages` nor a branch scope sets it, so `.driver`, `.mod` and `.open` are not jobs. The `nvidia_x11*` names that used to be jobs are now behind the `allowAliases` gate, which `pkgs/top-level/release.nix:39` turns off. So this branch currently has no NVIDIA job at all. Marking the branch scopes `recurseIntoAttrs` brings them back, which needs the removed output names to move behind the same gate first, since the eval job aborts on any warning.
