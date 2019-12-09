From: "Ninlives" <Ninlives@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nvidia: prime render offload
Date: Mon, 09 Dec 2019 15:29:28 +0000
Message-ID: <66601.c563292544@nixpkgs.nixlore.dev>
In-Reply-To: <66601@nixpkgs.nixlore.dev>
References: <66601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66601#issuecomment-563292544
X-GitHub-Login: Ninlives
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@gnidorah Hi, have you figured out why there is X process showing in the `nvidia-smi`? I got two in the list, and GPU is not power off:
```
λ µ . nvidia-smi
Mon Dec  9 23:26:07 2019
+-----------------------------------------------------------------------------+
| NVIDIA-SMI 440.36       Driver Version: 440.36       CUDA Version: 10.2     |
|-------------------------------+----------------------+----------------------+
| GPU  Name        Persistence-M| Bus-Id        Disp.A | Volatile Uncorr. ECC |
| Fan  Temp  Perf  Pwr:Usage/Cap|         Memory-Usage | GPU-Util  Compute M. |
|===============================+======================+======================|
|   0  GeForce GTX 1650    Off  | 00000000:01:00.0 Off |                  N/A |
| N/A   54C    P8     3W /  N/A |    138MiB /  3914MiB |      0%      Default |
+-------------------------------+----------------------+----------------------+

+-----------------------------------------------------------------------------+
| Processes:                                                       GPU Memory |
|  GPU       PID   Type   Process name                             Usage      |
|=============================================================================|
|    0      2325      G   ...vix5ps3nz8c6kp-xorg-server-1.20.6/bin/X    36MiB |
|    0      3066      G   ...vix5ps3nz8c6kp-xorg-server-1.20.6/bin/X   101MiB |
+-----------------------------------------------------------------------------+
```

Here is configs related to graphics:
```nix
  hardware.nvidia.prime.nvidiaBusId = "PCI:1:0:0";
  hardware.nvidia.prime.intelBusId = "PCI:0:2:0";
  services.xserver.videoDrivers = [ "nvidia" ];
  hardware.nvidia.prime.offload.enable = true;
  services.xserver.desktopManager.gnome3.enable = true;
  services.xserver.displayManager.gdm.enable = true;
  services.xserver.displayManager.gdm.wayland = false;
```
