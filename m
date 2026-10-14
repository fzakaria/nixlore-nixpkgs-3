From: "ccicnce113424" <ccicnce113424@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] linuxPackages.nvidiaPackages: build each driver in a scope, expose the userspace tools without a kernel
Date: Wed, 14 Oct 2026 02:02:53 +0000
Message-ID: <570177.rc4266009713@nixpkgs.nixlore.dev>
In-Reply-To: <570177.rc4260291187@nixpkgs.nixlore.dev>
References: <570177@nixpkgs.nixlore.dev> <570177.rc4260291187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570177#discussion_r4266009713
X-GitHub-Login: ccicnce113424
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261014020253.ZRH58aXipOMH6E5IVirnd2Nzp8Af6vrgAyjfNJs7rVI@z>

> diff --git a/pkgs/os-specific/linux/nvidia-x11/kernel-modules.nix b/pkgs/os-specific/linux/nvidia-x11/kernel-modules.nix
> @@ -1,36 +1,56 @@
> [...]
> +        nvrepo = "NVIDIA-kernel-module-source";
> +        nvext = "xz";
>          inherit hash;
> +        # remove files which causes hash mismatches
> +        postFetch = "rm -rf $out/.github $out/CHANGELOG.md";
>        }
>      else
> -      nvidia_x11.modsrc;

Nothing is unpacked twice at the current tip (7e8f99c2): `installer.nix` unpacks the archive once, both the userspace build and the proprietary module read that tree, and the setup hook is gone.
