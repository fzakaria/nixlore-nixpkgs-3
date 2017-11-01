From: "bugaev" <bugaev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Asymptote runtime problem in "three" module
Date: Wed, 01 Nov 2017 22:22:01 +0000
Message-ID: <31097.c341260945@nixpkgs.nixlore.dev>
In-Reply-To: <31097@nixpkgs.nixlore.dev>
References: <31097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/31097#issuecomment-341260945
X-GitHub-Login: bugaev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@7c6f434c:

> could post some basic summary about your video card

 Thanks, here is a possibly incomplete information about my video system:
* [glxinfo.txt](https://github.com/NixOS/nixpkgs/files/1435848/glxinfo.txt)

* /etc/nixos/hardware-configuration.nix:

    boot.initrd.availableKernelModules = [ "xhci_pci" "ehci_pci" "ahci" "usb_storage" "usbhid" "sd_mod" ];
    boot.kernelModules = [ "kvm-intel" ];

* /etc/nixos/configuration.nix:

    services.xserver.videoDrivers = [ "nvidia" ];

I am not sure which other sources of information may be relevant.
*  uname -a:
`Linux irene 4.9.58 #1-NixOS SMP Sat Oct 21 15:21:39 UTC 2017 x86_64 GNU/Linux`
