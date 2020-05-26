From: "kwohlfahrt" <kwohlfahrt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Improve device-tree overlay support
Date: Tue, 26 May 2020 13:49:12 +0000
Message-ID: <79370.rc430426286@nixpkgs.nixlore.dev>
In-Reply-To: <79370.patch.6c9df40a4bc8@nixpkgs.nixlore.dev>
References: <79370@nixpkgs.nixlore.dev> <79370.patch.6c9df40a4bc8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79370#discussion_r430426286
X-GitHub-Login: kwohlfahrt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/hardware/device-tree.nix b/nixos/modules/hardware/device-tree.nix
> @@ -4,7 +4,114 @@ with lib;
> [...]
> +  };
> +
> +  filterDTBs = src: if isNull cfg.filter
> +    then "${src}/dtbs"
> +    else
> +      pkgs.runCommand "dtbs-filtered" {} ''
> +        mkdir -p $out
> +        cd ${src}

This also needs to be `${src}/dtbs`. Otherwise, filtered/overlaid dtbs end up in `/boot/nixos/$out/dtbs/vendor/chip.dtb`, which is not found by uboot (it searches `/boot/nixos/$out/vendor/chip.dtb`).

```suggestion
        cd ${src}/dtbs
```
