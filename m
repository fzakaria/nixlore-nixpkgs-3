From: "telent" <telent@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-rebuild build-vm-with-bootloader fails
Date: Sun, 10 Jan 2016 23:32:06 +0000
Message-ID: <8666.c170406058@nixpkgs.nixlore.dev>
In-Reply-To: <8666@nixpkgs.nixlore.dev>
References: <8666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/8666#issuecomment-170406058
X-GitHub-Login: telent
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I get exactly the same, modulo that it's a newer version of qemu.  Also, it hangs for a couple of seconds after printing `(qemu) char device redirected to /dev/pts/2 (label serial0)`

```
[dan@noetbook:~]$ nixos-rebuild build-vm-with-bootloader -j 1
building Nix...
building the system configuration...
these derivations will be built:
  /nix/store/2hsygpqg8vklyldjkn74p1hn24wxhbk2-nixos-boot-disk.drv
  /nix/store/lbq3b9f6m1c9kz65aw7hqs8xhxv51x1q-run-nixos-vm.drv
  /nix/store/82kjh0mizm57h0wj86m9rpsd7p9c3sp1-nixos-vm.drv
building path(s) ‘/nix/store/h23payspm1ic7kanjp6sq3ygvi5niya1-nixos-boot-disk’
Formatting '/nix/store/h23payspm1ic7kanjp6sq3ygvi5niya1-nixos-boot-disk/disk.img', fmt=qcow2 size=41943040 encryption=off cluster_size=65536 lazy_refcounts=off refcount_bits=16
QEMU 2.4.0 monitor - type 'help' for more information
(qemu) char device redirected to /dev/pts/2 (label serial0)
builder for ‘/nix/store/2hsygpqg8vklyldjkn74p1hn24wxhbk2-nixos-boot-disk.drv’ failed with exit code 1
cannot build derivation ‘/nix/store/lbq3b9f6m1c9kz65aw7hqs8xhxv51x1q-run-nixos-vm.drv’: 1 dependencies couldn't be built
cannot build derivation ‘/nix/store/82kjh0mizm57h0wj86m9rpsd7p9c3sp1-nixos-vm.drv’: 1 dependencies couldn't be built
error: build of ‘/nix/store/82kjh0mizm57h0wj86m9rpsd7p9c3sp1-nixos-vm.drv’ failed
```

This is on NixOS 15.09.897.aa2d714, as installed via usb from the "minimal" image.  Any ideas?
