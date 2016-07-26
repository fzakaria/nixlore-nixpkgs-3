From: "romildo" <romildo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: virtualbox does not build with NixOS unstable
Date: Tue, 26 Jul 2016 17:57:05 +0000
Message-ID: <17280@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17280
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

`virtualbox` is not building with current unstable NixOS.

I have the following in `configuration.nix`:
``` nix
  virtualisation.virtualbox.host.enable = true;
```
`nixos-rebuild boot` is giving the error:
```
  CC [M]  /tmp/nix-build-virtualbox-5.0.20-4.7.drv-0/VirtualBox-5.0.20/out/linux.amd64/release/bin/src/vboxnetadp/VBoxNetAdp.o
/tmp/nix-build-virtualbox-5.0.20-4.7.drv-0/VirtualBox-5.0.20/out/linux.amd64/release/bin/src/vboxnetadp/linux/VBoxNetAdp-linux.c: In function 'vboxNetAdpLinuxXmit':
/tmp/nix-build-virtualbox-5.0.20-4.7.drv-0/VirtualBox-5.0.20/out/linux.amd64/release/bin/src/vboxnetadp/linux/VBoxNetAdp-linux.c:156:12: error: 'struct net_device' has no member named 'trans_start'
     pNetDev->trans_start = jiffies;
            ^
make[3]: *** [/nix/store/imykd4hx9c0gh7q11sxf2jl581316glq-linux-4.7-dev/lib/modules/4.7.0/source/scripts/Makefile.build:289: /tmp/nix-build-virtualbox-5.0.20-4.7.drv-0/VirtualBox-5.0.20/out/linux.amd64/release/bin/src/vboxnetadp/linux/VBoxNetAdp-linux.o] Error 1
make[2]: *** [/nix/store/imykd4hx9c0gh7q11sxf2jl581316glq-linux-4.7-dev/lib/modules/4.7.0/source/Makefile:1457: _module_/tmp/nix-build-virtualbox-5.0.20-4.7.drv-0/VirtualBox-5.0.20/out/linux.amd64/release/bin/src/vboxnetadp] Error 2
make[1]: *** [Makefile:150: sub-make] Error 2
make: *** [Makefile:24: __sub-make] Error 2
make: Leaving directory '/nix/store/imykd4hx9c0gh7q11sxf2jl581316glq-linux-4.7-dev/lib/modules/4.7.0/build'
builder for ‘/nix/store/l842qflw8l732igl4iqd818n9f3lnn5k-virtualbox-5.0.20-4.7.drv’ failed with exit code 2
```
## Technical details
- System: (NixOS: `nixos-version`, Ubuntu/Fedora: `lsb_release -a`, ...)
  `16.09pre87431.3badad8 (Flounder)`
- Nix version: (run `nix-env --version`)
  `nix-env (Nix) 1.11.2`
- Nixpkgs version: (run `nix-instantiate --eval '<nixpkgs>' -A lib.nixpkgsVersion`)
  `"16.09pre87431.3badad8"`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/17280
