From: "ivan" <ivan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Package request: nixos-generate-config
Date: Thu, 17 Jan 2019 12:44:12 +0000
Message-ID: <54174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/54174
X-GitHub-Login: ivan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I would like to run `nixos-generate-config` outside the installer environment on non-NixOS distributions, to get the hardware configuration, particularly the list of kernel modules that should go into `boot.initrd.availableKernelModules`. (I am installing these machines with something similar to `nixos-infect` rather than `nixos-install`.)

`nixos-generate-config` is currently generated [only in a module](https://github.com/NixOS/nixpkgs/blob/3a6cd12a476ae9d9989e04fd2078fecd088eba16/nixos/modules/installer/tools/tools.nix#L36-L42).

The workaround I'm using on Debian because I can't `nix-env -iA` it:

```
apt-get install file-slurp
perl /nix/store/h3j6xqbzxl6wasxm0s61n5q3683ypfkp-nixpkgs-19.03pre166583.872502aa56b/nixpkgs/nixos/modules/installer/tools/nixos-generate-config.pl --show-hardware-config
```

update: now

```
apt-get install libfile-slurp-perl git
git clone --depth=1 https://github.com/NixOS/nixpkgs
perl nixpkgs/nixos/modules/installer/tools/nixos-generate-config.pl --show-hardware-config
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/54174
