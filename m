From: "ambrop72" <ambrop72@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nvidia, Bumblebee, Hybrid Graphics, Nothing Working on NixOS 17.03
Date: Sun, 01 Jul 2018 20:24:00 +0000
Message-ID: <24711.c401630839@nixpkgs.nixlore.dev>
In-Reply-To: <24711@nixpkgs.nixlore.dev>
References: <24711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24711#issuecomment-401630839
X-GitHub-Login: ambrop72
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

NVIDIA officially supports Optimus laptops via PRIME, see more information in the driver's readme: http://us.download.nvidia.com/XFree86/Linux-x86_64/390.67/README/randr14.html

The configuration is quite involved and error-prone, but I have just submitted a pull request (https://github.com/NixOS/nixpkgs/pull/42846) which automates this on NixOS; one just needs to enable the feature and specify the bus IDs of the two GPUs. I also have a version for NixOS 18.03 [here](https://github.com/ambrop72/nixpkgs/commits/optimus-prime-config-18.03).

With this something like this should get it working (get the right bus IDs using `lspci`):

```
  services.xserver.videoDrivers = ["nvidia"];
  hardware.nvidia.modesetting.enable = true;
  hardware.nvidia.optimus_prime.enable = true;
  hardware.nvidia.optimus_prime.nvidiaBusId = "PCI:1:0:0";
  hardware.nvidia.optimus_prime.intelBusId = "PCI:0:2:0";

  # One of these display managers (others will not work!):
  services.xserver.displayManager.sddm.enable = true;
  #services.xserver.displayManager.lightdm.enable = true;
  #services.xserver.displayManager.gdm.enable = true;
```

When trying this be sure to remove any previous Optimus-related configuration.
