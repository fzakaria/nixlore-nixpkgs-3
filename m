From: "JojOatXGME" <JojOatXGME@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Can't start X11 in Hyper-V VM because "no screen detected"
Date: Wed, 21 Feb 2024 14:46:23 +0000
Message-ID: <57290.c1956812230@nixpkgs.nixlore.dev>
In-Reply-To: <57290@nixpkgs.nixlore.dev>
References: <57290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/57290#issuecomment-1956812230
X-GitHub-Login: JojOatXGME
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I recently started to look into Hyper-V as well, as I had some problems with VirtualBox on Windows (subpar performance, random freezes). The steps suggested by @on3iropolos fixed the problem for me as well. However, [`hyperv_fb`](https://git.kernel.org/pub/scm/linux/kernel/git/stable/linux.git/tree/drivers/video/fbdev/hyperv_fb.c?h=v6.7.5) had a low frame rate for me. This causes some a rather unpleasant UI experience. I found the following solution as an alternative:
```nix
# The video driver hyperv_fb seems to cause a low frame rate.
boot.blacklistedKernelModules = [ "hyperv_fb" ];
```
See also https://askubuntu.com/a/1336377. Linux 5.14 introduced [`hyperv_drm`](https://git.kernel.org/pub/scm/linux/kernel/git/stable/linux.git/tree/drivers/gpu/drm/hyperv?h=v6.7.5), which I think is used by default after you block `hyperv_fb`. I am not that familiar with the technical details, but it seems that _fb_ (framebuffer) and _drm_ (Direct Rendering Manager) are two different kinds of video drivers implementing a different interface. Anyway, with this new driver, you no-longer need the options suggested by @on3iropolos.

Maybe it is possible to update [`virtualisation.hypervGuest.enabled = true;`](https://github.com/NixOS/nixpkgs/blob/37377f6e62b088ff314c795bc849bd48357ceb6a/nixos/modules/virtualisation/hyperv-guest.nix), so that it uses `hyperv_drm` by default? (The option is enabled by the installer automatically.) It currently explicitly enables `hyperv_fb`.

Besides that, I also had to take the following three steps to make everything work on Hyper-V (Generation 2):

 1. Use the GNOME ISO (if you want a graphical installer) as the Plasma Desktop ISO does not boot properly on Hyper-V
 2. Disable _Secure Boot_ (_Hyper-V Quick Create_ does it for you)
 3. Enable kernel option `vm.overcommit_memory` as suggested by https://github.com/NixOS/nix/issues/421#issuecomment-289065099
    ```nix
    # Sometimes applications may "randomly" run out of memory on Hyper-V.
    # This is probably caused by some non-optimal interaction between the
    # Linux kernal and the dynamic memory allocation of Hyper-V. The
    # following option fixes the issue.
    boot.kernel.sysctl."vm.overcommit_memory" = "1";
    ```
The guest integration of Hyper-V is unfortunately far behind VirtualBox and VMware. I have not yet found a solution to enable the enhanced session mode. I hope I will find a solution for that as well.

PS: If you made an error during the installation and cannot boot the system, you can change the configuration of an installed system after booting the installer from an ISO.
```shell
lsblk # To identify the right partions.
# I will assume sda2 being the root partition, and sda1 being the boot partition.
sudo mount /dev/sda2 /mnt
sudo mount /dev/sda1 /mnt/boot
sudo vim /mnt/etc/nixos/configuration.nix # Adjust your configuration
sudo nixos-enter -- nixos-rebuild boot
```
