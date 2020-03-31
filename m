From: "kwohlfahrt" <kwohlfahrt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Improve device-tree overlay support
Date: Tue, 31 Mar 2020 12:55:40 +0000
Message-ID: <79370.rc400890076@nixpkgs.nixlore.dev>
In-Reply-To: <79370.patch.6c9df40a4bc8@nixpkgs.nixlore.dev>
References: <79370@nixpkgs.nixlore.dev> <79370.patch.6c9df40a4bc8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79370#discussion_r400890076
X-GitHub-Login: kwohlfahrt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/hardware/device-tree.nix b/nixos/modules/hardware/device-tree.nix
> @@ -4,7 +4,106 @@ with lib;
> [...]
> +  filterDTBs = src: if isNull cfg.filter
> +    then "${src}/dtbs"
> +    else
> +      pkgs.runCommand "dtbs-filtered" {} ''
> +        mkdir -p $out
> +        for f in $( find ${src} -maxdepth 2 -type f -name '${cfg.filter}' ); do
> +          cp -v $f $out/
> +        done

Currently, this produces no output DTBs with the following configuration:

```
  hardware.deviceTree = {
    enable = true;
    filter = "*-rpi-*.dtb";
    overlays = [{
      name = "w1-gpio";
      dtboFile = "${pkgs.dt-overlays}/w1-gpio.dtbo";
    }];
  };
```

I think the error is `find ${src}` combined with `-maxdepth 2`. The dtbs live in `${src}/dtbs/broadcom/*.dtb`, so this is not enough to reach them.

I suggest the following:

```suggestion
        mkdir -p $out
        cd ${src}/dtbs
        find . -type f -name '${cfg.filter}' -print0 \
          | xargs -0 cp -v --no-preserve=mode --target-directory $out --parents
```

This preserves the same directory structure as when no overlays are present.
