From: "CrazedProgrammer" <CrazedProgrammer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [19.03] neovim fails to build
Date: Sat, 06 Apr 2019 11:22:13 +0000
Message-ID: <59057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/59057
X-GitHub-Login: CrazedProgrammer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
When I tried to update my system, the builder for `luajit-2.1.0-beta3-env` and in turn `neovim` failed because of a collision:

```
building Nix...
building the system configuration...
these derivations will be built:
  /nix/store/fwwf6ifi7q4iyxdf6hawasxzb967c8sg-luajit-2.1.0-beta3-env.drv
  /nix/store/6d9icyxmk2w9yppvi70svlaa5akzcykz-neovim-unwrapped-0.3.4.drv
  /nix/store/fzphjpp9w5rmnl9sazz757k8pb09lnlc-neovim-0.3.4.drv
  /nix/store/6z0hckbifg0mdyn8y6fdsz5kvigjrlwx-urn-rt-0.7.2.drv
  /nix/store/img713426wpjjlhz9jjrbb40f5y7gwis-source.drv
  /nix/store/s4wqkhvm3hi2rjfnr7p5z6x7hb8gg9vc-urn-0.7.2-pre.drv
  /nix/store/lrzmjzcdhnyma2n637srl6v1n1y30rdr-system-path.drv
  /nix/store/51pg5hzpd715amhddc91n6pz606nz8mz-unit-systemd-fsck-.service.drv
  /nix/store/l21f790d977ryhmfg7fgdjbpk0jvbvib-dbus-1.drv
  /nix/store/p2slwhmgf4a0vhvmf2lz7azp5x0q14r8-unit-dbus.service.drv
  /nix/store/ramd9wlh2bb6hzgpnkapwzyd7rzb4bjj-unit-accounts-daemon.service.drv
  /nix/store/x518xa3k39h6lbv37j6i78ybdl93x8kr-unit-polkit.service.drv
  /nix/store/0684rzjzg1d43l5jck1gdicn8xnn2gzp-system-units.drv
  /nix/store/bcrvap0ikpzvh965fbn15f6x5ybvm8hw-xsession.drv
  /nix/store/g13bcsc2h8wbbjb3dja50p2azzc88175-desktops.drv
  /nix/store/rf9ksclhnxjxb6f54025np3hvf0rkhpn-xsession-wrapper.drv
  /nix/store/7xxfsgqnv46g44zbs7bn5d81622704ak-lightdm.conf.drv
  /nix/store/fmnv7n77c88l2s4fbc792d0vl5z5d8w9-unit-dbus.service.drv
  /nix/store/jfd8ghhaz7hww3zzp49nk1sdvmzy729h-user-units.drv
  /nix/store/jzxbzqjqyyd7w2v021p6x3n6vvxaprgb-etc.drv
  /nix/store/whmvdnn5n3dc4f7cv0kqhmz6ai0b8ppv-nixos-system-xenon-19.03beta172025.91fa6990b25.drv
these paths will be fetched (32.97 MiB download, 106.75 MiB unpacked):
  /nix/store/06qhys2248snhhmi9mqgbrrbq4qqpyk0-openjdk-8u202bga-jre
  /nix/store/2q0qb7cynpxlwyfnikdrv5bsr8xibdc0-wf-recorder-unstable-2019-03-12
  /nix/store/hkkwld1h5qhd2mpjbgx7nnx7n1wybdl7-ccemux-1.1.1
copying path '/nix/store/2q0qb7cynpxlwyfnikdrv5bsr8xibdc0-wf-recorder-unstable-2019-03-12' from 'https://cache.nixos.org'...
copying path '/nix/store/06qhys2248snhhmi9mqgbrrbq4qqpyk0-openjdk-8u202bga-jre' from 'https://cache.nixos.org'...
building '/nix/store/6z0hckbifg0mdyn8y6fdsz5kvigjrlwx-urn-rt-0.7.2.drv'...
building '/nix/store/img713426wpjjlhz9jjrbb40f5y7gwis-source.drv'...
building '/nix/store/fwwf6ifi7q4iyxdf6hawasxzb967c8sg-luajit-2.1.0-beta3-env.drv'...
created 4 symlinks in user environment
collision between `/nix/store/7k2ln192zjm622pfk7p2h922v1c13pqy-lua5.1-luabitop-1.0.2-3/lib/luarocks/rocks-5.1/manifest' and `/nix/store/z6vry69b33w7rsz252wc0q5afdll15pi-lua5.1-mpack-1.0.7-0/lib/luarocks/rocks-5.1/manifest'
builder for '/nix/store/fwwf6ifi7q4iyxdf6hawasxzb967c8sg-luajit-2.1.0-beta3-env.drv' failed with exit code 25
cannot build derivation '/nix/store/6d9icyxmk2w9yppvi70svlaa5akzcykz-neovim-unwrapped-0.3.4.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/fzphjpp9w5rmnl9sazz757k8pb09lnlc-neovim-0.3.4.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/lrzmjzcdhnyma2n637srl6v1n1y30rdr-system-path.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/whmvdnn5n3dc4f7cv0kqhmz6ai0b8ppv-nixos-system-xenon-19.03beta172025.91fa6990b25.drv': 1 dependencies couldn't be built
error: build of '/nix/store/whmvdnn5n3dc4f7cv0kqhmz6ai0b8ppv-nixos-system-xenon-19.03beta172025.91fa6990b25.drv' failed
```

Installing `luajit` without installing `neovim` works fine, so the `luajit` package is not at fault.

### Steps to reproduce
Update your system to the latest nixos-19.03 version with `neovim` in your `system.environmentPackages`. Alternatively, running `nix-shell -p neovim` will most likely also give the same issue.

## Technical details
```
 - system: `"x86_64-linux"`
 - host os: `Linux 5.0.5, NixOS, 19.03beta171990.ef28995795d (Koi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.2`
 - channels(root): `"nixos-19.03beta172025.91fa6990b25, nixos-unstable-19.09pre174415.d956f2279b8"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/59057
