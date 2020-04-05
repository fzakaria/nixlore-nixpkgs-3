From: "kraem" <kraem@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] facetimehd: update src to build with linux >= 5.6
Date: Sun, 05 Apr 2020 19:54:04 +0000
Message-ID: <84387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84387
X-GitHub-Login: kraem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Motivation for this change

When building `facetimehd` with Linux > `5.6` I'm getting this error
```
  /nix/store/mal5kzg5h23mha321kj59ai9ckz7ldvr-nixos-system-frigate-20.09pre-git.drv
building '/nix/store/dyr4pvy1kh8j3wi652kmzxipppmr3pcp-facetimehd-unstable-2019-12-10-5.6.2.drv'...
unpacking sources
unpacking source archive /nix/store/n4bm3asc6360z7ba4ip7257czwg677hl-source
source root is source
patching sources
configuring
no configure script, doing nothing
building
build flags: SHELL=/nix/store/z4ajipns0l1s8b2lrgpy6nng4cys7h99-bash-4.4-p23/bin/bash KDIR=/nix/store/hz13cyz8nkyjpyfszppyhf0idiszyj91-linux-5.6.2-dev/lib/modules/5.6.2/build
make -C /nix/store/hz13cyz8nkyjpyfszppyhf0idiszyj91-linux-5.6.2-dev/lib/modules/5.6.2/build M=/build/source modules
make[1]: Entering directory '/nix/store/hz13cyz8nkyjpyfszppyhf0idiszyj91-linux-5.6.2-dev/lib/modules/5.6.2/build'
  CC [M]  /build/source/fthd_ddr.o
  CC [M]  /build/source/fthd_hw.o
  CC [M]  /build/source/fthd_drv.o
/build/source/fthd_drv.c: In function 'fthd_pci_reserve_mem':
/build/source/fthd_drv.c:73:20: error: implicit declaration of function 'ioremap_nocache'; did you mean 'ioremap_cache'? [-Werror=implicit-function-declaration]
   73 |  dev_priv->s2_io = ioremap_nocache(start, len);
      |                    ^~~~~~~~~~~~~~~
      |                    ioremap_cache
```

###### Things done

Successfully built with https://github.com/NixOS/nixpkgs/pull/84303

- [X] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [X] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [X] Ensured that relevant documentation is up to date
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/84387
base-commit: 247458f606d87b54610b796fd3fb85fe75aa0006
