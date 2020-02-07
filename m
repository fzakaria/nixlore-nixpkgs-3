From: "bennofs" <bennofs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Improve device-tree overlay support
Date: Fri, 07 Feb 2020 19:56:59 +0000
Message-ID: <79370.rc376579323@nixpkgs.nixlore.dev>
In-Reply-To: <79370.patch.6c9df40a4bc8@nixpkgs.nixlore.dev>
References: <79370@nixpkgs.nixlore.dev> <79370.patch.6c9df40a4bc8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79370#discussion_r376579323
X-GitHub-Login: bennofs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/hardware/device-tree.nix b/nixos/modules/hardware/device-tree.nix
> @@ -4,6 +4,100 @@ with lib;
> [...]
> +          make ${pkgs.stdenv.hostPlatform.platform.kernelBaseConfig}
> +          make dtbs
> +        '';
> +
> +        installPhase = ''
> +          make dtbs_install INSTALL_DTBS_PATH=$out/dtbs
> +        '';
> +      };

Would it make sense to move this function, and maybe also `filterDTBs` and `compileDTS` to nixpkgs (next to `applyOverlays`)? I think these functions might sometimes be useful for users to build their own device tree packages, and having them inside the module makes it hard to reuse.
