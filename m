From: "Mathnerd314" <Mathnerd314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Load ehci_hcd before ohci_hcd and uhci_hcd
Date: Sat, 05 Jul 2014 02:30:40 +0000
Message-ID: <3180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3180
X-GitHub-Login: Mathnerd314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In my dmesg:

```
Jul 01 01:07:50 nixos kernel: Warning! ehci_hcd should always be loaded before uhci_hcd and ohci_hcd, not after
```

In Gentoo: https://bugs.gentoo.org/show_bug.cgi?id=260139
In LFS: http://www.linuxfromscratch.org/lfs/view/development/chapter08/kernel.html#conf-modprobe

I'm not really certain how to test it without switching to unstable nixpkgs, which means downloading 440 MB, but maybe Hydra will do that?

---
GitHub: https://github.com/NixOS/nixpkgs/pull/3180
base-commit: 67e4df75dd361b2af34d3abbb0f174dada692fac
