From: "ccicnce113424" <ccicnce113424@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] linuxPackages.nvidiaPackages: build each driver in a scope, expose the userspace tools without a kernel
Date: Sun, 18 Oct 2026 04:16:53 +0000
Message-ID: <570177.rc4305692588@nixpkgs.nixlore.dev>
In-Reply-To: <570177.rc4260501718@nixpkgs.nixlore.dev>
References: <570177@nixpkgs.nixlore.dev> <570177.rc4260501718@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570177#discussion_r4305692588
X-GitHub-Login: ccicnce113424
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261018041653.Zf8e8xySZ_IK1ulhqfIHWGn3V1s7u1Uya7KGNtcEgjI@z>

> diff --git a/pkgs/os-specific/linux/nvidia-x11/generic.nix b/pkgs/os-specific/linux/nvidia-x11/generic.nix
> @@ -19,319 +45,260 @@
> [...]
>  }:
>  
> -assert lib.versionOlder version "391" -> sha256_32bit != null;
>  assert useSettings -> settingsSha256 != null;
>  assert usePersistenced -> persistencedSha256 != null;
>  assert useFabricmanager -> fabricmanagerSha256 != null;
>  assert useFabricmanager -> !useSettings;
> +assert kernel != null -> kernelModuleMakeFlags != [ ];

`kernelModuleMakeFlags` is still optional with an empty default in the factory; it is only meaningful together with a kernel.
