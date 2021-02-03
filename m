From: "sorki" <sorki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Improve device-tree overlay support
Date: Wed, 03 Feb 2021 09:41:07 +0000
Message-ID: <79370.c772373007@nixpkgs.nixlore.dev>
In-Reply-To: <79370@nixpkgs.nixlore.dev>
References: <79370@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79370#issuecomment-772373007
X-GitHub-Login: sorki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I have a device tree overlay (hifiberry-dacplus.dtbo from `raspberrypifw`) that is not compatible with `fdtoverlay`, but however it is compatible with `dtmerge` from `libraspberrypi`.
> 
> `ftdoverlay` exits with `FDT_ERR_NOTFOUND`.
> 
> I created my own device tree file and copied it to the `/boot/nixos/` directory and it worked.
> 
> On the `nixos-20.09` channel it is possible to say `base = ./.;` and `name = ./my.dtb`. Is there an equivalent configuration in the new `deviceTree` module?

I think you can craft `hardware.deviceTree.package` manually. Module won't populate it if you set `hardware.deviceTree.enable = false` but it will be picked up by activation:

```nix
        ${optionalString (config.hardware.deviceTree.package != null) ''
          ln -s ${config.hardware.deviceTree.package} $out/dtbs
        ''}
```
