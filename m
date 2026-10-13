From: "Kiskae" <Kiskae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] linuxPackages.nvidiaPackages: build each driver in a scope, expose the userspace tools without a kernel
Date: Tue, 13 Oct 2026 15:57:45 +0000
Message-ID: <570177.rc4260954840@nixpkgs.nixlore.dev>
In-Reply-To: <570177.patch.818ad2ebe185@nixpkgs.nixlore.dev>
References: <570177@nixpkgs.nixlore.dev> <570177.patch.818ad2ebe185@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570177#discussion_r4260954840
X-GitHub-Login: Kiskae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261013155745.msjvgl0HVlOG3UHyPuf0MWpbMaTDtbCRP5pf4-0eTe4@z>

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

This is going to break with `mkDriver` and an old driver version, since `branch` then defaults to the version so it checks `stable` which always has an open module.
