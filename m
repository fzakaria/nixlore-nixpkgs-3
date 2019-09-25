From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Virtualbox guest fails with latest kernel. Missing ttm library.
Date: Wed, 25 Sep 2019 08:42:14 +0000
Message-ID: <65689.c534917923@nixpkgs.nixlore.dev>
In-Reply-To: <65689@nixpkgs.nixlore.dev>
References: <65689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/65689#issuecomment-534917923
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can you check whether this is still the case on the `release-19.09` branch?

I was able to build that with the same configuration as above:

```
=== Building 'vboxvideo' module ===
make[1]: Entering directory '/build/install/src/vboxguest-6.0.10/vboxvideo'
make V= CONFIG_MODULE_SIG= -C /nix/store/xzaai1dapa007bsbkln1zc6zdw3mr82a-linux-4.19.75-dev/lib/modules/4.19.75/build M=/build/install/src/vboxguest-6.0.10/vboxvideo SRCROOT=/build/install/src/vboxguest-6.0.10/vboxvideo -j48 modules
make[2]: Entering directory '/nix/store/xzaai1dapa007bsbkln1zc6zdw3mr82a-linux-4.19.75-dev/lib/modules/4.19.75/build'
  CC [M]  /build/install/src/vboxguest-6.0.10/vboxvideo/hgsmi_base.o
  CC [M]  /build/install/src/vboxguest-6.0.10/vboxvideo/modesetting.o
  CC [M]  /build/install/src/vboxguest-6.0.10/vboxvideo/vbox_drv.o
  CC [M]  /build/install/src/vboxguest-6.0.10/vboxvideo/vbox_fb.o
  CC [M]  /build/install/src/vboxguest-6.0.10/vboxvideo/vbox_irq.o
  CC [M]  /build/install/src/vboxguest-6.0.10/vboxvideo/vbox_main.o
  CC [M]  /build/install/src/vboxguest-6.0.10/vboxvideo/vbox_mode.o
  CC [M]  /build/install/src/vboxguest-6.0.10/vboxvideo/vbox_ttm.o
  CC [M]  /build/install/src/vboxguest-6.0.10/vboxvideo/vbva_base.o
  CC [M]  /build/install/src/vboxguest-6.0.10/vboxvideo/vbox_prime.o
  CC [M]  /build/install/src/vboxguest-6.0.10/vboxvideo/vbox_hgsmi.o
  LD [M]  /build/install/src/vboxguest-6.0.10/vboxvideo/vboxvideo.o
  Building modules, stage 2.
  MODPOST 1 modules
  CC      /build/install/src/vboxguest-6.0.10/vboxvideo/vboxvideo.mod.o
  LD [M]  /build/install/src/vboxguest-6.0.10/vboxvideo/vboxvideo.ko
make[2]: Leaving directory '/nix/store/xzaai1dapa007bsbkln1zc6zdw3mr82a-linux-4.19.75-dev/lib/modules/4.19.75/build'
make[1]: Leaving directory '/build/install/src/vboxguest-6.0.10/vboxvideo'


```
