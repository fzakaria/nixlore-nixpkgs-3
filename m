From: "dpc" <dpc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] gnome3: Allow disabling gnome-keyring
Date: Wed, 20 Jun 2018 06:56:57 +0000
Message-ID: <42293@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42293
X-GitHub-Login: dpc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Allow workaround for #42291 

###### Things done

I actually wasn't able to test it, because 


```
sudo nixos-rebuild switch -I nixpkgs=(pwd)
(...)
patching /nix/store/lnpnpabyc557g3qzdlww5s7djqjc0gwh-extra-utils/bin/cryptsetup-askpass...
not an ELF executable
testing patched programs...
hello world
238
mdadm - v4.0 - 2017-01-09
btrfs-progs v4.15.1
/nix/store/lnpnpabyc557g3qzdlww5s7djqjc0gwh-extra-utils/bin/cryptsetup: error while loading shared libraries: libssl.so.1.0.0: cannot open shared object file: No such file or directory
builder for '/nix/store/g1xy82aw9byq7yvvi4xqx3kf3xz8fqsi-extra-utils.drv' failed with exit code 127
cannot build derivation '/nix/store/9jrd9xsagyimg9l83mjbg3z38b3axf3n-stage-1-init.sh.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/s1ifmwplfgywvdrl99qbwl8p2i3z28p1-initrd.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/knqa113rwkpkyb8qiv78h1lmkjzs2y8g-nixos-system-futex.dpc.pw-18.09.git.1903bfc.drv': 1 dependencies couldn't be built
error: build of '/nix/store/knqa113rwkpkyb8qiv78h1lmkjzs2y8g-nixos-system-futex.dpc.pw-18.09.git.1903bfc.drv' failed
```

with or without this change. And I'm a noob, so it will take me a while to understand what's wrong.

- [ ] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [ ] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/42293
base-commit: 6916565510f013fe86eb44013fe196d3f5e8ff9a
