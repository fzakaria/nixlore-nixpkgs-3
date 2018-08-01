From: "eadwu" <eadwu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nvidia Driver Failure on GeForce GTX 1050 Ti
Date: Wed, 01 Aug 2018 23:45:15 +0000
Message-ID: <44284.c409760405@nixpkgs.nixlore.dev>
In-Reply-To: <44284@nixpkgs.nixlore.dev>
References: <44284@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/44284#issuecomment-409760405
X-GitHub-Login: eadwu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@galaxite Yes, through ambrop72's solution though not on my current kernel (4.18.0-rc7). If I remember correctly, at the time I was using `boot.kernelPackages = pkgs.linuxPackages_latest` while my relevant prime config
```nix
{ config, pkgs, ... }:

{
  hardware = {
    nvidia = {
      modesetting = {
        enable = true;
      };

      optimus_prime = {
        enable = true;
        # values are from lspci
        # try lspci | grep -P 'VGA|3D'
        intelBusId = "PCI:0:2:0";
        nvidiaBusId = "PCI:1:0:0";
      };
    };
  };

  services = {
    xserver = {
      videoDrivers = [
        "nvidiaBeta" # nvidia should work fine as well
      ];
    };
  };
}
```

Just tried it and works fine on 4.17.11. Normally I keep it off unless I actually need to use it, since it averages at around ~30W. `nvidia-smi` output:
```
Wed Aug  1 19:57:31 2018
+-----------------------------------------------------------------------------+
| NVIDIA-SMI 390.67                 Driver Version: 390.67                    |
|-------------------------------+----------------------+----------------------+
| GPU  Name        Persistence-M| Bus-Id        Disp.A | Volatile Uncorr. ECC |
| Fan  Temp  Perf  Pwr:Usage/Cap|         Memory-Usage | GPU-Util  Compute M. |
|===============================+======================+======================|
|   0  GeForce GTX 105...  Off  | 00000000:01:00.0 Off |                  N/A |
| N/A   48C    P3    N/A /  N/A |    447MiB /  4042MiB |     25%      Default |
+-------------------------------+----------------------+----------------------+

+-----------------------------------------------------------------------------+
| Processes:                                                       GPU Memory |
|  GPU       PID   Type   Process name                             Usage      |
|=============================================================================|
|    0      1511      G   ...3wga9525dcxby4-xorg-server-1.19.6/bin/X   411MiB |
|    0      1846      G   ...cnqymla-compton-0.1_beta2.5/bin/compton    35MiB |
+-----------------------------------------------------------------------------+
```
