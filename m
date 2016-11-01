From: "KibaFox" <KibaFox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Bumblebee gives an error on ThinkPad - DRM interface version 1.4: Permission denied
Date: Tue, 01 Nov 2016 22:49:58 +0000
Message-ID: <20009.c257722560@nixpkgs.nixlore.dev>
In-Reply-To: <20009@nixpkgs.nixlore.dev>
References: <20009@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/20009#issuecomment-257722560
X-GitHub-Login: KibaFox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you, @gnidorah!  I've been excited to give this a try once I got home from work.

Sadly, it did not work.  I still have the issue when I try to run `optirun glxgears`.

I was able to verify that the `xorg.conf.nvidia` was correct:

```
$ cat $(dirname $(readlink -f $(which bumblebeed)))/../etc/bumblebee/xorg.conf.nvidia                                                                                                 
Section "ServerLayout"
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

EndSection # close option section

Section "Screen"
  Identifier "Default Screen"
  Device "DiscreteNvidia"

# our section is closed later

EndSection
```
