From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Initrd size regression
Date: Mon, 30 Mar 2015 12:54:55 +0000
Message-ID: <7085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7085
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The initial ramdisk has gotten much bigger between 14.12 and 15.05.

14.12:

```
$ du $(nix-build nixos/tests/login.nix -A nodes.machine.config.system.build.initialRamdisk)
5852    /nix/store/y2zbpv2iff1r593j36wgmddzlbrajj30-initrd
```

15.05:

```
$ du $(nix-build nixos/tests/login.nix -A nodes.machine.config.system.build.initialRamdisk)
18880   /nix/store/v0vgkqf5dqay9cmvygmnh1q2xdsyb574-initrd
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/7085
