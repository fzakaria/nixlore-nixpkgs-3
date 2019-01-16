From: "periklis" <periklis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Can't run Xorg on Intel-Nvidia laptop
Date: Wed, 16 Jan 2019 10:19:03 +0000
Message-ID: <53269.c454726649@nixpkgs.nixlore.dev>
In-Reply-To: <53269@nixpkgs.nixlore.dev>
References: <53269@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/53269#issuecomment-454726649
X-GitHub-Login: periklis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@chekoopa i run i a similar issue when i switched my T480 in 18.09 to kernel 4.19.x, which became the new LTS version. The Levono T480 machines also use an intel card (UHD Graphics 620) in combination with a muxless nvidia card (Geforce MX510). I could fix that by limiting the drivers loaded for my cards in the kernel and in xorg.

```
boot.kernelModules = [ "kvm-intel" "nvidia" ];
services.xserver.videoDrivers = [ "intel" "nvidia" ];
hardware.opengl.extraPackages = [
    pkgs.libGL_driver
    pkgs.linuxPackages.nvidia_x11.out
];
```

With this setup i am mainly using the intel card as main graphics card. However, it manages to load the correct drivers in kernel and xorg for the detected nvidia. The defaults for `videoDrivers` fallback to modesetting for the nvidia card which is not working for me.

FTIW graphic drivers are separated due to the X architecture to a kernelspace part and a userspace part. These two parts need to maintain compatibility. For nvidia cards afaik only the proprietary drivers make the life easy, but i am not a 3D guy, i just load the right pair and don't use the card at all. Intel had amazing support until 2014 for kernel and userspace, but the haven't released their xorg userspace drivers for since then.

If your laptop has a different grahics device as my T480, i would recommend to check the archwiki as well to check the xorg driver version loaded for both of your cards and adapt `videoDrivers` option. i would to the same for the kernel modules loaded and adapt `kernelModules` as well.
