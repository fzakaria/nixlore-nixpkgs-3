From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/iso-image: fix 32bit UEFI boot
Date: Sun, 23 Sep 2018 04:46:32 +0000
Message-ID: <47196.c423791679@nixpkgs.nixlore.dev>
In-Reply-To: <47196@nixpkgs.nixlore.dev>
References: <47196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47196#issuecomment-423791679
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Artist's rendition of how I feel
![image](https://user-images.githubusercontent.com/132835/45924236-f2244500-bec8-11e8-976d-831e9b23f485.png)

* * *

Verified to work with QEMU (looked into making qemu boot 32 bit UEFI).

![image](https://user-images.githubusercontent.com/132835/45924260-bfc71780-bec9-11e8-884a-285819cb208d.png)
```
$ qemu-system-i386 --enable-kvm -bios /nix/store/sa51g5xa4lhc56r4j844risbak2vva2x-OVMF-2017-12-05-fd/FV/OVMF.fd -device e1000,netdev=net0 -netdev user,id=net0 -m 8G -cdrom result/iso/nixos-minimal-19.03pre56789.gfedcba-i686-linux.iso
```
Where the OVMF path is from `nix-build --no-out-link --option system "i686-linux" -A OVMF.fd`.

With current master / current nixos-unstable it hangs on the Tianocore EFI screen.

:+1: and backporting.
