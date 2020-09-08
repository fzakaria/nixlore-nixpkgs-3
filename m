From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Improve device-tree overlay support
Date: Tue, 08 Sep 2020 21:48:09 +0000
Message-ID: <79370.rc485214859@nixpkgs.nixlore.dev>
In-Reply-To: <79370.patch.6c9df40a4bc8@nixpkgs.nixlore.dev>
References: <79370@nixpkgs.nixlore.dev> <79370.patch.6c9df40a4bc8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79370#discussion_r485214859
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/hardware/device-tree.nix b/nixos/modules/hardware/device-tree.nix
> @@ -4,7 +4,114 @@ with lib;
> [...]
> +    inherit (cfg.kernelPackage) src nativeBuildInputs depsBuildBuild;
> +    patches = map (patch: patch.patch) cfg.kernelPackage.kernelPatches;
> +    buildPhase = ''
> +      patchShebangs scripts/*
> +      substituteInPlace scripts/Makefile.lib \
> +        --replace 'DTC_FLAGS += $(DTC_FLAGS_$(basetarget))' 'DTC_FLAGS += $(DTC_FLAGS_$(basetarget)) -@'
> +      make ${pkgs.stdenv.hostPlatform.platform.kernelBaseConfig} ARCH="${pkgs.stdenv.hostPlatform.platform.kernelArch}"
> +      make dtbs  ARCH="${pkgs.stdenv.hostPlatform.platform.kernelArch}"

```suggestion
      make dtbs ARCH="${pkgs.stdenv.hostPlatform.platform.kernelArch}"
```
