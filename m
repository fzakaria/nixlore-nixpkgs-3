From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] grub: Support 32bit EFI on 64bit platforms
Date: Mon, 28 Jan 2019 19:45:18 +0000
Message-ID: <54625.c458274070@nixpkgs.nixlore.dev>
In-Reply-To: <54625@nixpkgs.nixlore.dev>
References: <54625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54625#issuecomment-458274070
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @samueldr This is x86 only so, no.

D'oh! I meant ia32 to boot x86_64... Too many arches. (I edited my previous comment.)

> And I am not sure how well you can emulated mixed EFI systems with qemu in general.

Turns out that using a 32-bit Tianocore build is all that's required. [Once the build is set to forcei686](https://gist.github.com/fc7778ef44e51693a5a6e2896e7be83f), building a 32 bit Tianocore and starting as follows works. Trying to boot a x86_64-only iso with the same setup fails.

```
$ nix-build -A pkgsi686Linux.OVMF.fd
$ nix-build nixos/release.nix -A iso_minimal.x86_64-linux
$ qemu-system-x86_64 -enable-kvm -bios ./result-fd/FV/OVMF.fd -cdrom ./result/iso/*-x86_64-linux.iso  -m 1024
```

![image](https://user-images.githubusercontent.com/132835/51861513-76b92100-230a-11e9-8148-9e16b538d1a0.png)

Seems to work fine, and from light reading online it's pretty much verified that boards with a 32 bit UEFI would behave the same way than that qemu invocation.

As far as *working*, :+1: this PR seems to work as intended, at least for the iso image.

@matthewbauer could you validate whether the changes including the name `targetPkgs` could cause issues with cross-compilation?
