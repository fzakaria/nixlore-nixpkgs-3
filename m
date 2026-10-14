From: "ccicnce113424" <ccicnce113424@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] linuxPackages.nvidiaPackages: build each driver in a scope, expose the userspace tools without a kernel
Date: Wed, 14 Oct 2026 02:10:34 +0000
Message-ID: <570177.rc4266052030@nixpkgs.nixlore.dev>
In-Reply-To: <570177.rc4260168720@nixpkgs.nixlore.dev>
References: <570177@nixpkgs.nixlore.dev> <570177.rc4260168720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570177#discussion_r4266052030
X-GitHub-Login: ccicnce113424
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261014021034.hO_eJCaMCAyyqBrJMGmOGeUn-5lECBTO1M5FDajBaAc@z>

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

@Kiskae two things drove this.

The first is your review on #498612. SomeoneSerge called `passthru .open` "a mistake, a bad ux, and a source of confusion" and proposed a subscope with `package = kernelPackages.nvidiaPackages.535.open`; you agreed and asked for the flat `nvidia_x11_*` names to be retired. A branch name is the scope now, its modules are members of it, and the flat names sit behind `config.allowAliases`.

The second is `pkgsLLVM`. `nvidiaPackages` is constructed inside the `packagesFor` scope in `pkgs/top-level/linux-kernels.nix`, where `stdenv` is the kernel's, and `pkgs/top-level/variants.nix` only marks `pkgsLLVM` without pointing anything back at the base set. A kernel built with LLVM would then drag the userspace driver into the LLVM package set, which does not provide all of its dependencies today, so building the userspace side outside the kernel's package set is what keeps that path open.
