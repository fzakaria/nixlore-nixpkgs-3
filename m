From: "Patryk27" <Patryk27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: bumblebee does not switch opencl drivers
Date: Mon, 09 Mar 2020 17:03:27 +0000
Message-ID: <31558.c596654603@nixpkgs.nixlore.dev>
In-Reply-To: <31558@nixpkgs.nixlore.dev>
References: <31558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/31558#issuecomment-596654603
X-GitHub-Login: Patryk27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi,

I've managed to get Bumblebee + OpenCL on Nvidia working using:
```nix
{ config, pkgs, ... }: {
  boot.kernelModules = [
    "nvidia-uvm"
  ];

  environment.systemPackages = [
    pkgs.cudatoolkit
    config.boot.kernelPackages.nvidia_x11.bin
    config.boot.kernelPackages.nvidia_x11.settings
  ];

  environment.variables = {
    OPENCL_VENDOR_PATH = "${pkgs.linuxPackages.nvidia_x11}/etc/OpenCL/vendors";
  };

  hardware.bumblebee.enable = true;

  # Copy-pasted from /nix/var/nix/profiles/per-user/root/channels/nixos/nixos/modules/hardware/video/nvidia.nix
  services.udev.extraRules =
    ''
      KERNEL=="nvidia", RUN+="${pkgs.runtimeShell} -c 'mknod -m 666 /dev/nvidiactl c $$(grep nvidia-frontend /proc/devices | cut -d \  -f 1) 255'"
      KERNEL=="nvidia_modeset", RUN+="${pkgs.runtimeShell} -c 'mknod -m 666 /dev/nvidia-modeset c $$(grep nvidia-frontend /proc/devices | cut -d \  -f 1) 254'"
      KERNEL=="card*", SUBSYSTEM=="drm", DRIVERS=="nvidia", RUN+="${pkgs.runtimeShell} -c 'mknod -m 666 /dev/nvidia%n c $$(grep nvidia-frontend /proc/devices | cut -d \  -f 1) %n'"
      KERNEL=="nvidia_uvm", RUN+="${pkgs.runtimeShell} -c 'mknod -m 666 /dev/nvidia-uvm c $$(grep nvidia-uvm /proc/devices | cut -d \  -f 1) 0'"
      KERNEL=="nvidia_uvm", RUN+="${pkgs.runtimeShell} -c 'mknod -m 666 /dev/nvidia-uvm-tools c $$(grep nvidia-uvm /proc/devices | cut -d \  -f 1) 0'"
    '';
}
```
You can then do:
```
$ optirun nix-shell -p clinfo
$ sudo modprobe nvidia-uvm # the driver doesn't get loaded automatically, dunno why
$ clinfo
```
:-)

I'm not that proficient in Nix, so I can't tell whether it's worth submitting into the repository (or whether this is a correct solution in the first place), but - ya' know - _works for me_ ™.
