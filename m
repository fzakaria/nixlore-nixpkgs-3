From: "ccicnce113424" <ccicnce113424@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] linuxPackages.nvidiaPackages: build each driver in a scope, expose the userspace tools without a kernel
Date: Wed, 14 Oct 2026 02:02:50 +0000
Message-ID: <570177.rc4266009402@nixpkgs.nixlore.dev>
In-Reply-To: <570177.rc4260168720@nixpkgs.nixlore.dev>
References: <570177@nixpkgs.nixlore.dev> <570177.rc4260168720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570177#discussion_r4266009402
X-GitHub-Login: ccicnce113424
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261014020250.2NkSrZy07tJe_mX1UJUf0dCkOGW03SwSzBkUDgrTQSY@z>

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

`branches` comes from `self` and is what `pkgs/top-level/linux-kernels.nix` feeds to `lib.genAttrs` for `nvidiaModules`, and `.mod` and `.open` exist only where `kernel != null`. Those need the scope, not a driver-to-driver lookup, so say the word and I will pass `callPackage` into `default.nix` and build a branch from `let` bindings instead.
