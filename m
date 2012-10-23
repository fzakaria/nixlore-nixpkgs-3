From: "falsifian" <falsifian@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Mostly blank screen after x-updates merge.
Date: Tue, 23 Oct 2012 18:20:44 +0000
Message-ID: <163.c9712267@nixpkgs.nixlore.dev>
In-Reply-To: <163@nixpkgs.nixlore.dev>
References: <163@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/163#issuecomment-9712267
X-GitHub-Login: falsifian
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

dmsg output: https://gist.github.com/3940435

I don't know if KMS is enabled (or how to check) but https://github.com/falsifian/nixpkgs/blob/master/pkgs/os-specific/linux/kernel/linux-3.2.nix makes me think yes.
$ uname -a
Linux angel-nixos 3.2.31 #1 SMP Thu Oct 11 03:12:57 UTC 2012 x86_64 GNU/Linux
I will try building a kernel with "DRM_RADEON_KMS n" in the config file when I have time.

Information below this line is probably unrelated to this bug.

BTW, building the unfree driver fails with
/tmp/nix-build-lbkb2hdizirnhx1fr9himyr0a98bhp45-ati-drivers-10-11-x86-3.2.32.drv-0/common/lib/modules/fglrx/build_mod/2.6.x/firegl_public.c:117:28: fatal error: linux/smp_lock.h: No such file or directory
It seems that that version of the driver is not compatible with newer kernels; see for example http://www.vultaire.net/blog/2011/08/14/using-nvidia-drivers-on-debian-squeeze-64-bit-with-backported-kernel/ .  I started updating to a newer version but it's nontrivial.

Also, services.xserver.videoDriver = "vesa" didn't change anything (X still uses the radeon driver), and services.xserver.videoDrivers = [ "vesa" ] resulted in X not starting; X.0.log contains "vesa: Ignoring device with a bound kernel driver".  Full X.0.log: https://gist.github.com/3940479 .  I have not started trying to fix this.
