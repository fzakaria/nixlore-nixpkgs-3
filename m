From: "eadwu" <eadwu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Use nvidia_x11 from different channel on 1809
Date: Fri, 26 Oct 2018 20:20:59 +0000
Message-ID: <49139.c433531890@nixpkgs.nixlore.dev>
In-Reply-To: <49139@nixpkgs.nixlore.dev>
References: <49139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/49139#issuecomment-433531890
X-GitHub-Login: eadwu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From what I know, nvidia drivers are enabled only through string values (https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/hardware/video/nvidia.nix#L14). Since it is indexed from `config.boot.kernelPackages`, you can try setting `boot.kernelPackages` to one from unstable, though that would probably upgrade your kernel as well. If you don't prefer to upgrade your kernel, the other way would be override the module yourself, adding `<nixpkgs/nixos/modules/hardware/video/nvidia.nix>` to `disabledModules` and importing the changed `nvidia.nix` through `imports`. Here, you probably would want add an option to override the package used for the driver.
