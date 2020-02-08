From: "sorki" <sorki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Improve device-tree overlay support
Date: Sat, 08 Feb 2020 15:01:21 +0000
Message-ID: <79370.rc376714739@nixpkgs.nixlore.dev>
In-Reply-To: <79370.rc376579323@nixpkgs.nixlore.dev>
References: <79370@nixpkgs.nixlore.dev> <79370.rc376579323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79370#discussion_r376714739
X-GitHub-Login: sorki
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

`compileDTS` sounds good, not sure about `filterDTBs` as that is a pretty generic store path filter which resembles `filterSource` but for store paths..
