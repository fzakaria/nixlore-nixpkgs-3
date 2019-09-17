From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NVidia driver does not work on Dell Precision 5530 laptop
Date: Tue, 17 Sep 2019 06:06:17 +0000
Message-ID: <68929.c532073754@nixpkgs.nixlore.dev>
In-Reply-To: <68929@nixpkgs.nixlore.dev>
References: <68929@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/68929#issuecomment-532073754
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OK, I finally succeeded. Support for NVidia on a Dell Precision 5530 works like this:

~~~
  boot = {
    extraModulePackages = [ config.boot.kernelPackages.nvidia_x11 ];
    kernelPackages = pkgs.linuxPackages_latest;
  };

  hardware.nvidia.modesetting.enable = true;
  hardware.nvidia.optimus_prime = {
    enable = true;
    intelBusId = "PCI:0:2:0";
    nvidiaBusId = "PCI:1:0:0";
  };

  services.xserver.videoDrivers = [ "nvidia" ];
~~~

That's all on a current version of `nixos-unstable`.
