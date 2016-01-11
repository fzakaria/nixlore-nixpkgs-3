From: "lucabrunox" <lucabrunox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unstable channel hasn't updated in 2 weeks
Date: Mon, 11 Jan 2016 10:00:02 +0000
Message-ID: <11865.c170494104@nixpkgs.nixlore.dev>
In-Reply-To: <11865@nixpkgs.nixlore.dev>
References: <11865@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11865#issuecomment-170494104
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm seeing new errors in nixos tests (http://hydra.nixos.org/build/30325559/log/raw):

```
machine# qemu-system-x86_64: -drive index=0,id=drive1,file=/tmp/nix-build-vm-test-run-installer-btrfsSimple.drv-0/vm-state-machine/machine.qcow2,if=virtio,cache=none,werror=report: file system may not support O_DIRECT
machine# qemu-system-x86_64: -drive index=0,id=drive1,file=/tmp/nix-build-vm-test-run-installer-btrfsSimple.drv-0/vm-state-machine/machine.qcow2,if=virtio,cache=none,werror=report: Could not open '/tmp/nix-build-vm-test-run-installer-btrfsSimple.drv-0/vm-state-machine/machine.qcow2': Invalid argument
vde_switch: EOF data port: No such file or directory
error: the VM quit before connecting
```

Is that an out of disk space?
