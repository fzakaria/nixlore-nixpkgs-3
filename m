From: "ccicnce113424" <ccicnce113424@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] linuxPackages.nvidiaPackages: build each driver in a scope, expose the userspace tools without a kernel
Date: Wed, 14 Oct 2026 02:02:52 +0000
Message-ID: <570177.rc4266009561@nixpkgs.nixlore.dev>
In-Reply-To: <570177.rc4260243772@nixpkgs.nixlore.dev>
References: <570177@nixpkgs.nixlore.dev> <570177.rc4260243772@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570177#discussion_r4266009561
X-GitHub-Login: ccicnce113424
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261014020252.p_7bpyOq4GVP_XkJIP73pmvo1TeIBlEWtaqVoJifc6w@z>

> diff --git a/pkgs/os-specific/linux/nvidia-x11/generic.nix b/pkgs/os-specific/linux/nvidia-x11/generic.nix
> @@ -19,319 +45,260 @@
> [...]
> -assert lib.versionOlder version "391" -> sha256_32bit != null;
>  assert useSettings -> settingsSha256 != null;
>  assert usePersistenced -> persistencedSha256 != null;
>  assert useFabricmanager -> fabricmanagerSha256 != null;
>  assert useFabricmanager -> !useSettings;
> +assert kernel != null -> kernelModuleMakeFlags != [ ];
> +# `makeScope` hands out a `callPackage` bound to the scope, and taking it
> +# forces every member, so a scope cannot carry the throwing names below.

The aliases only need the per-branch `self` to reach `.driver`. If you would rather not have `makeExtensible`, I will drop it together with `makeScope` and take `callPackage` as an argument in `default.nix`.
