From: "Szczyp" <Szczyp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: bumblebee starts xorg with log file in nix store
Date: Mon, 07 Dec 2015 16:24:53 +0000
Message-ID: <11530@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11530
X-GitHub-Login: Szczyp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
kernel: bbswitch: enabling discrete graphics
kernel: vgaarb: device changed decodes: PCI:0000:01:00.0,olddecodes=io+mem,decodes=none:owns=none
kernel: [drm] Initialized nvidia-drm 0.0.0 20150116 for 0000:01:00.0 on minor 1
kernel: NVRM: loading NVIDIA UNIX x86_64 Kernel Module  352.63  Sat Nov  7 21:25:42 PST 2015
display-manager-start[812]: xf86: found device 1
bumblebeed[755]: [XORG] (EE)
bumblebeed[755]: [XORG] (EE) Cannot open log file "/nix/store/1fxyhm8262vvsqyh4mhi8gcj84skj983-xorg-server-1.17.2/var/log/Xorg.8.log"
bumblebeed[755]: [XORG] (EE)
bumblebeed[755]: [XORG] (EE)
bumblebeed[755]: [XORG] (EE)
bumblebeed[755]: X did not start properly
```

I'm using `hardware.bumblebee.enable = true;` in my configuration.nix and `primusrun`. Seems like the case of relative path instead of absolute as `/var/log/Xorg.8.log` would probably work.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/11530
