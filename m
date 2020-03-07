From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Fix FreeBSD support
Date: Sat, 07 Mar 2020 09:36:56 +0000
Message-ID: <81459.c596067577@nixpkgs.nixlore.dev>
In-Reply-To: <81459@nixpkgs.nixlore.dev>
References: <81459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81459#issuecomment-596067577
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Could somebody help me out how to boot freebsd in qemu with functional network?

I tried:

```
$ wget http://ftp.freebsd.org/pub/FreeBSD/snapshots/VM-IMAGES/13.0-CURRENT/amd64/Latest/FreeBSD-13.0-CURRENT-amd64.qcow2.xz
$ xz -d FreeBSD-13.0-CURRENT-amd64.qcow2.xz
$ qemu-system-x86_64 -m 20G -hda FreeBSD-13.0-CURRENT-amd64.qcow2 -smp $(nproc) -enable-kvm -netdev user,id=mynet0,hostfwd=tcp:127.0.0.1:7722-:22 -cpu host -display curses -net nic,netdev=user.0,model=virtio -netdev user,id=user.0 -device virtio-rng-pci
```

I see an ip address in freebsd configured. However I cannot reach the VM.
This command is more or less what we use in NixOS to get userspace networking with qemu.
