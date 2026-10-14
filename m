From: "ccicnce113424" <ccicnce113424@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] linuxPackages.nvidiaPackages: build each driver in a scope, expose the userspace tools without a kernel
Date: Wed, 14 Oct 2026 02:02:59 +0000
Message-ID: <570177.rc4266010179@nixpkgs.nixlore.dev>
In-Reply-To: <570177.rc4260954840@nixpkgs.nixlore.dev>
References: <570177@nixpkgs.nixlore.dev> <570177.rc4260954840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570177#discussion_r4266010179
X-GitHub-Login: ccicnce113424
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261014020259.92Reuws9WJl2C386dPt1E_yEERpYEfpYNRzBwsS1n-0@z>

> diff --git a/nixos/modules/hardware/video/nvidia.nix b/nixos/modules/hardware/video/nvidia.nix
> @@ -568,12 +601,12 @@ in
> [...]
> -              assertion = cfg.gsp.enable -> (cfg.package ? firmware);
> +              assertion = cfg.gsp.enable -> (nvidia_x11 ? firmware);
>                message = "This version of NVIDIA driver does not provide a GSP firmware.";
>              }
>  
>              {
> -              assertion = useOpenModules -> (cfg.package ? open);
> +              assertion = useOpenModules -> (nvidiaPackages.${cfg.package.branch or "stable"}.open != null);

`kernelBranch` takes the modules from `cfg.package` when it carries them and otherwise looks the branch up by name in `config.boot.kernelPackages.nvidiaPackages`, so the module lookup and the open-module assertion read the same branch as the driver. A driver from the top-level `nvidiaPackages.mkDriver` whose branch is not in the kernel-side set throws with a pointer to `boot.kernelPackages.nvidiaPackages.mkDriver`.
