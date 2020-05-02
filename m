From: "sorki" <sorki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Improve device-tree overlay support
Date: Sat, 02 May 2020 17:07:37 +0000
Message-ID: <79370.rc418982609@nixpkgs.nixlore.dev>
In-Reply-To: <79370.rc401116796@nixpkgs.nixlore.dev>
References: <79370@nixpkgs.nixlore.dev> <79370.rc401116796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79370#discussion_r418982609
X-GitHub-Login: sorki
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

Thanks!
