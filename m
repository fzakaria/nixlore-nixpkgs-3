From: "Kiskae" <Kiskae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] linuxPackages.nvidiaPackages: build each driver in a scope, expose the userspace tools without a kernel
Date: Tue, 13 Oct 2026 14:49:01 +0000
Message-ID: <570177.rc4260168720@nixpkgs.nixlore.dev>
In-Reply-To: <570177.patch.818ad2ebe185@nixpkgs.nixlore.dev>
References: <570177@nixpkgs.nixlore.dev> <570177.patch.818ad2ebe185@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570177#discussion_r4260168720
X-GitHub-Login: Kiskae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261013144901.8bBOcTwb-9rYzx1wHc06_eSMKPks6K0tpkoiPCFaqcU@z>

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

I'm not sure what this scope achieves. Since it is only used for aliases.

It isn't like a driver should depend on  its sibling driver.
