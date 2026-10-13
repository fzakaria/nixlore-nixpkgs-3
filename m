From: "Kiskae" <Kiskae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] linuxPackages.nvidiaPackages: build each driver in a scope, expose the userspace tools without a kernel
Date: Tue, 13 Oct 2026 14:55:25 +0000
Message-ID: <570177.rc4260243772@nixpkgs.nixlore.dev>
In-Reply-To: <570177.patch.7ec7621e3f9d@nixpkgs.nixlore.dev>
References: <570177@nixpkgs.nixlore.dev> <570177.patch.7ec7621e3f9d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570177#discussion_r4260243772
X-GitHub-Login: Kiskae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261013145525.WcbQ_agnuKiM_IsYxVWJT7-1FaFE4uOtqoWr_tFb59s@z>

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

Then add the aliases outside of the `makeScope`?
