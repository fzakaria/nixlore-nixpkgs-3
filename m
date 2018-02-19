From: "cstrahan" <cstrahan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Rock64 SD image support
Date: Mon, 19 Feb 2018 05:43:20 +0000
Message-ID: <35166.c366594016@nixpkgs.nixlore.dev>
In-Reply-To: <35166@nixpkgs.nixlore.dev>
References: <35166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/35166#issuecomment-366594016
X-GitHub-Login: cstrahan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success! I can build ayufan's fork without hardcoding a pre-generated config:

```nix
{ stdenv, buildPackages, hostPlatform, fetchFromGitHub, perl, buildLinux, ... } @ args:

buildLinux (args // {
  version = "4.4.103";
  extraMeta.branch = "4.4";

  # override aarch64-multiplatform settings.
  # not the right way to do this; need advice.
  hostPlatform = hostPlatform // {
    platform = hostPlatform.platform // {
      kernelBaseConfig = "rockchip_linux_defconfig";
      kernelAutoModules = false; # compilation failures otherwise
    };
  };

  src =  fetchFromGitHub {
    owner = "ayufan-rock64";
    repo = "linux-kernel";
    rev = "cd53e86c7fc2b56d6b14150e5dbabeb18f7219ff";
    sha256 = "1nnwglgw177npm18i8wjqfdl6w5rbdj8rq9303lglsz70ma060ai";
  };
} // (args.argsOverride or {}))
```

Now I need to package the u-boot fork and work on a port of [`nixos/modules/installer/cd-dvd/sd-image-aarch64.nix`](https://github.com/NixOS/nixpkgs/blob/d02c2d694eb9ca65717a4848714abd8139568495/nixos/modules/installer/cd-dvd/sd-image-aarch64.nix).
