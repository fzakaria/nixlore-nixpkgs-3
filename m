From: "ccicnce113424" <ccicnce113424@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] linuxPackages.nvidiaPackages: build each driver in a scope, expose the userspace tools without a kernel
Date: Sun, 18 Oct 2026 04:16:51 +0000
Message-ID: <570177.rc4305692517@nixpkgs.nixlore.dev>
In-Reply-To: <570177.rc4260168720@nixpkgs.nixlore.dev>
References: <570177@nixpkgs.nixlore.dev> <570177.rc4260168720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570177#discussion_r4305692517
X-GitHub-Login: ccicnce113424
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261018041651.q7zXYj-JXqLTvL9fsT3hd32fVAY03sR-TRa-tIN4cTU@z>

> diff --git a/pkgs/os-specific/linux/nvidia-x11/default.nix b/pkgs/os-specific/linux/nvidia-x11/default.nix
> @@ -1,290 +1,288 @@
> [...]
> -    callPackage imported {
> -      lib32 =
> -        (pkgsi686Linux.callPackage imported {
> -          libsOnly = true;
> -        }).out;
> +assert kernel != null -> kernelModuleMakeFlags != [ ];
> +
> +lib.makeScope newScope (

The `branches` list feeds `lib.genAttrs` for `nvidiaModules` and the branch enum in the module, and it carries `mkDriver`, so it is not only for the aliases.
