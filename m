From: "j-steinbach" <j-steinbach@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Kitty does not start more
Date: Wed, 16 Feb 2022 17:29:25 +0000
Message-ID: <80936.c1041911342@nixpkgs.nixlore.dev>
In-Reply-To: <80936@nixpkgs.nixlore.dev>
References: <80936@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/80936#issuecomment-1041911342
X-GitHub-Login: j-steinbach
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Updating made it work again. Thanks for the tip.

I've noticed that we use a different architecture:

- amd  `kernelModules = [ "kvm-amd" ];` 
- `availableKernelModules = [ "nvme" "xhci_pci" "ahci" "usb_storage" "usbhid" "sd_mod" ];`
- no ZFS

You probably did this, but have you tried it with a stripped-to-the-bones minimal config?

---

I tried running a few of your commands so that we maybe can see some differences:

```shell
 ↳ modinfo nvidia
filename:       /run/booted-system/kernel-modules/lib/modules/5.16.7/misc/nvidia.ko
firmware:       nvidia/510.47.03/gsp.bin
alias:          char-major-195-*
version:        510.47.03
```

```shell
 ↳ sudo lshw -c display
  *-display
       physical id: 0
       bus info: pci@0000:1c:00.0
       version: a1
       width: 64 bits
       clock: 33MHz
       capabilities: pm msi pciexpress bus_master cap_list rom
       configuration: driver=nvidia latency=0
       resources: irq:57 memory:f6000000-f6ffffff memory:e0000000-efffffff memory:f0000000-f1ffffff ioport:f000(size=128) memory:c0000-dffff
```

---

E: I have the following in my docs: 

> `kernelModules = [ "kvm-amd" ];` is _very_ important, as the OS will miss OpenGL otherwise. Don't ask me how I know this..

E2: https://gist.github.com/CMCDragonkai/810f78ee29c8fce916d072875f7e1751
