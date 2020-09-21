From: "sorki" <sorki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Improve device-tree overlay support
Date: Mon, 21 Sep 2020 10:48:24 +0000
Message-ID: <79370.c696038723@nixpkgs.nixlore.dev>
In-Reply-To: <79370@nixpkgs.nixlore.dev>
References: <79370@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79370#issuecomment-696038723
X-GitHub-Login: sorki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

During build, you should see a line saying `Applying overlay xyz to ...`. If that's not the case decompile the `.dtbo` file with `dtc -I dtb -O dts < some.dtbo` (using `dtc` from `nix-shell -p dtc`) and check its toplevel `compatible` directive which should say something like `compatible = "brcm,bcm2835";` or `compatible = "raspberrypi"`.

`vc4-fkms-v3d.dtbo` looks good to me, not sure about the hyperpixel one.

Setting a kernel package shouldn't be needed but I have some trouble reproducing this (wiki vp4 instructions) with `linuxPackages_rpi4` as it gives me an error during `make ... dtbs` cross compilation (kernel package itself seems to cross fine):
```
gcc: error: unrecognized argument in option '-mabi=aapcs-linux'
gcc: note: valid arguments to '-mabi=' are: ms sysv
gcc: error: unrecognized command line option '-mlittle-endian'
gcc: error: unrecognized command line option '-mfpu=vfp'
make[1]: *** [Kbuild:21: kernel/bounds.s] Error 1
```
I'll try native build later.
