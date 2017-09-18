From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nouveau loaded with nvidia
Date: Mon, 18 Sep 2017 05:07:07 +0000
Message-ID: <29514.c330130281@nixpkgs.nixlore.dev>
In-Reply-To: <29514@nixpkgs.nixlore.dev>
References: <29514@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/29514#issuecomment-330130281
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You don't need ```extraModulePackages```. Instead do this:

```nix
  boot = {
    extraModprobeConfig = "options nvidia-drm modeset=1";

    initrd.kernelModules = [
      "nvidia"
      "nvidia_modeset"
      "nvidia_uvm"
      "nvidia_drm"
    ];
  };
  services.xserver.videoDrivers = [ "nvidia" ];
```
