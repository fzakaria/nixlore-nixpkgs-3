From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] installer: Adds AArch64 UEFI installer support. (Work towards SBBR and EBBR support)
Date: Mon, 03 Dec 2018 14:13:50 +0000
Message-ID: <51397.c443723529@nixpkgs.nixlore.dev>
In-Reply-To: <51397@nixpkgs.nixlore.dev>
References: <51397@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51397#issuecomment-443723529
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On an AArch64 machine, my Raspberry Pi 3, I tested the iso image booting under qemu-kvm.

```
# Get a release-18.09 commit with a good cache coverage
git checkout 6ea49f6f8630eab8824daf3542d11fafcbcd525c
nix-build -A OVMF.fd -A qemu
./result/bin/qemu-kvm -nographic \
    --enable-kvm -bios ./result-fd/FV/QEMU_EFI.fd \
    -device e1000,netdev=net0 -netdev user,id=net0 \
    -cpu cortex-a53 -M virt \
    -m 512M \
    -cdrom ~/installer.iso
```

After a small while qemu will show the grub menu on the serial output.

~~It is possible `-cpu` needs to be changed to your host architecture (`lscpu | grep '^Model name'`) as AFAIK qemu will neither auto-detect nor start with another architecture.~~ You cna use `-cpu host` to copy the host's CPU configuration for kvm.
