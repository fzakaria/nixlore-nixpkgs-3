From: "Wraul" <Wraul@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Improve device-tree overlay support
Date: Tue, 31 Mar 2020 18:14:57 +0000
Message-ID: <79370.rc401116796@nixpkgs.nixlore.dev>
In-Reply-To: <79370.patch.6c9df40a4bc8@nixpkgs.nixlore.dev>
References: <79370@nixpkgs.nixlore.dev> <79370.patch.6c9df40a4bc8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79370#discussion_r401116796
X-GitHub-Login: Wraul
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/hardware/device-tree.nix b/nixos/modules/hardware/device-tree.nix
> @@ -4,7 +4,106 @@ with lib;
> [...]
> +            --replace 'DTC_FLAGS += $(DTC_FLAGS_$(basetarget))' 'DTC_FLAGS += $(DTC_FLAGS_$(basetarget)) -@'
> +          make ${pkgs.stdenv.hostPlatform.platform.kernelBaseConfig}
> +          make dtbs
> +        '';
> +
> +        installPhase = ''
> +          make dtbs_install INSTALL_DTBS_PATH=$out/dtbs
> +        '';

For cross-compiling I had to make the following changes.

- The `depsBuildBuild` were necessary or else I got an error stating that `bin/sh: gcc: not found`.
- The `ARCH` defines where necessary or else the `dtbs` target weren't available.

```suggestion
        inherit (cfg.kernelPackage) src nativeBuildInputs depsBuildBuild;
        patches = map (patch: patch.patch) cfg.kernelPackage.kernelPatches;

        buildPhase = ''
          substituteInPlace scripts/Makefile.lib \
            --replace 'DTC_FLAGS += $(DTC_FLAGS_$(basetarget))' 'DTC_FLAGS += $(DTC_FLAGS_$(basetarget)) -@'
          make ${pkgs.stdenv.hostPlatform.platform.kernelBaseConfig} ARCH="${pkgs.stdenv.hostPlatform.platform.kernelArch}"
          make dtbs  ARCH="${pkgs.stdenv.hostPlatform.platform.kernelArch}"
        '';

        installPhase = ''
          make dtbs_install INSTALL_DTBS_PATH=$out/dtbs  ARCH="${pkgs.stdenv.hostPlatform.platform.kernelArch}"
        '';
```
