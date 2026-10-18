From: "ccicnce113424" <ccicnce113424@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] linuxPackages.nvidiaPackages: build each driver in a scope, expose the userspace tools without a kernel
Date: Sun, 18 Oct 2026 04:16:49 +0000
Message-ID: <570177.rc4305692419@nixpkgs.nixlore.dev>
In-Reply-To: <570177.rc4260954840@nixpkgs.nixlore.dev>
References: <570177@nixpkgs.nixlore.dev> <570177.rc4260954840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570177#discussion_r4305692419
X-GitHub-Login: ccicnce113424
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261018041649.uCN4gpvE13rlF8vAAZEUkWi_2Bu953ENhkE7vUJeF_U@z>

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

Handled by `kernelBranch`, which looks the branch up in `config.boot.kernelPackages.nvidiaPackages` and throws naming `mkDriver` otherwise, plus the assertion that ties the two branches together.
