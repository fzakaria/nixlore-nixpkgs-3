From: "nomelif" <nomelif@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Bumblebee fails to keep GPU awake
Date: Sat, 04 Jan 2020 13:25:07 +0000
Message-ID: <76932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/76932
X-GitHub-Login: nomelif
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

When running programs with ```primusrun```, I experience dramatic frame drops ten minutes after the start of the ```primusrun``` command. This is a well-documented issue on other operating systems, see eg. a thread on Nvidia's forums here: https://devtalk.nvidia.com/default/topic/1067676/440-36-with-bumblebee-drops-to-1-fps-after-running-for-10-minutes/

Arch Wiki also comments on it here: https://wiki.archlinux.org/index.php/Bumblebee#Framerate_drops_to_1_FPS_after_a_fixed_period_of_time

There is a known solution to this, namely disabling DPMS on the X server started by Bumblebee by adding the line ```Option "HardDPMS" "false"``` to the screen section of ```/etc/bumblebee/xorg.conf.nvidia```. This file lives in the nix store in the case of a NixOS installation and as such isn't really editable. Here are it's contents (```/nix/store/67f4hgkn7in6ka53zni97rwf7s94p2xc-bumblebee-3.2.1/etc/bumblebee/xorg.conf.nvidia``` in my case)

```Section "ServerLayout"
    Identifier  "Layout0"
    Option      "AutoAddDevices" "false"
    Option      "AutoAddGPU" "false"
EndSection

Section "Device"
    Identifier  "DiscreteNvidia"
    Driver      "nvidia"
    VendorName  "NVIDIA Corporation"

#   If the X server does not automatically detect your VGA device,
#   you can manually set it here.
#   To get the BusID prop, run `lspci | egrep 'VGA|3D'` and input the data
#   as you see in the commented example.
#   This Setting may be needed in some platforms with more than one
#   nvidia card, which may confuse the proprietary driver (e.g.,
#   trying to take ownership of the wrong device). Also needed on Ubuntu 13.04.
#   BusID "PCI:01:00:0"

#   Setting ProbeAllGpus to false prevents the new proprietary driver
#   instance spawned to try to control the integrated graphics card,
#   which is already being managed outside bumblebee.
#   This option doesn't hurt and it is required on platforms running
#   more than one nvidia graphics card with the proprietary driver.
#   (E.g. Macbook Pro pre-2010 with nVidia 9400M + 9600M GT).
#   If this option is not set, the new Xorg may blacken the screen and
#   render it unusable (unless you have some way to run killall Xorg).
    Option "ProbeAllGpus" "false"

    Option "NoLogo" "true"

# Disable display device
Option "UseEDID" "false"
Option "UseDisplayDevice" "none"

EndSection
```

Previous versions of the NVidia graphics driver had this as their default behaviour, but as of 440.36 DPMS is enabled by default.

### Steps to reproduce

Use Nvidia's 440.36 driver, enable bumblebee in ```configuration.nix``` with ```hardware.bumblebee.enable = true;```, launch an app with ```primusrun``` and let it sit for ten minutes. Performance should severely degrade at the ten minute mark (though some sources do quote a different lapse of time, ten minutes is at least my case and the most commonly mentioned figure).

## Technical details

 - system: `"x86_64-linux"`
 - host os: `Linux 4.19.92, NixOS, 19.09.1748.ad1e1af5ad3 (Loris)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.1`
 - channels(glados): `""`
 - channels(root): `"nixos-19.09.1748.ad1e1af5ad3"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/76932
