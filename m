From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Revert "nixos/fish: generate autocompletions from man pages"
Date: Tue, 26 Feb 2019 22:51:41 +0000
Message-ID: <56439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56439
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Reverts NixOS/nixpkgs#52464

I'm getting
```
$ sudo nixos-rebuild switch --upgrade
[sudo] password for rschuetz: 
unpacking channels...
building Nix...
building the system configuration...
these derivations will be built:
  /nix/store/hxapfj465a1zq9mxyqq5bs8ssmysvpg3-system-path.drv
  /nix/store/0acs3xcyncrbm8q10szwmjm1ppsbadzg-unit-polkit.service.drv
  /nix/store/c955c9b16crcx94khq6grg8impzm9k8f-dbus-1.drv
  /nix/store/gqgq09200p1y11nwp37s3q0pydadjfsr-unit-dbus.service.drv
  /nix/store/mm548j8hmr2fm8z3162hx5v2hxml99nc-unit-systemd-fsck-.service.drv
  /nix/store/0kks76hvabbz83ki1pbgjvhirapklxd2-system-units.drv
  /nix/store/7xjc2k6k6ahqvxywgsvyzhl5pz95aj6p-unit-dbus.service.drv
  /nix/store/7v7659mgd3y1jw4840qqvcdl25sn7783-user-units.drv
  /nix/store/my50yq2jrkfn4236gh97wn4fr4b36703-system-fish-completions.drv
  /nix/store/1bysir6pwkk3icv8qq44vxmc6zmavd33-etc.drv
  /nix/store/91jf5r8kajdpyls3l6wp55h9jm85yw0s-nixos-system-kurt-19.09pre170705.1233c8d9e9b.drv
building '/nix/store/hxapfj465a1zq9mxyqq5bs8ssmysvpg3-system-path.drv'...
building '/nix/store/my50yq2jrkfn4236gh97wn4fr4b36703-system-fish-completions.drv'...
collision between `/nix/store/8sj7f49hq62bgn66qkhjdiq5k1knk7pi-systemd-239.20190219/sbin/resolvconf' and `/nix/store/qrwvyvrnvvs4isjrmzpi4y8abhnlnjvx-openresolv-3.9.0/sbin/resolvconf'
collision between `/nix/store/8sj7f49hq62bgn66qkhjdiq5k1knk7pi-systemd-239.20190219/bin/resolvconf' and `/nix/store/qrwvyvrnvvs4isjrmzpi4y8abhnlnjvx-openresolv-3.9.0/bin/resolvconf'
collision between `/nix/store/4n8m05i2zjnkgxqv1i1kbgm84r52ds9l-platform-tools-28.0.1/bin/mke2fs' and `/nix/store/72j2rphh3ldz7gzjk6d88vggj781xa7h-e2fsprogs-1.44.5-bin/bin/mke2fs'
collision between `/nix/store/c4mr5y71ri1i8ryv91q755ajkyrla96f-procps-3.3.15-fish-completions/kill.fish' and `/nix/store/ybgxpd7yz9d6513gg3knwvlzfc0zy9a9-coreutils-8.30-fish-completions/kill.fish'
collision between `/nix/store/gnyad5wqf37ggwcdrp5rxjbxi8ciyx87-getent-1003.1-2008/bin/getent' and `/nix/store/p1aicp5gllvlnnr8a49i3inrgal1w812-glibc-2.27-bin/bin/getent'
collision between `/nix/store/q5lbfi48m8ghkkciwwldpxwyhp68jrmg-getconf-1003.1-2008/bin/getconf' and `/nix/store/p1aicp5gllvlnnr8a49i3inrgal1w812-glibc-2.27-bin/bin/getconf'
builder for '/nix/store/my50yq2jrkfn4236gh97wn4fr4b36703-system-fish-completions.drv' failed with exit code 25
cannot build derivation '/nix/store/1bysir6pwkk3icv8qq44vxmc6zmavd33-etc.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/91jf5r8kajdpyls3l6wp55h9jm85yw0s-nixos-system-kurt-19.09pre170705.1233c8d9e9b.drv': 1 dependencies couldn't be built
error: build of '/nix/store/91jf5r8kajdpyls3l6wp55h9jm85yw0s-nixos-system-kurt-19.09pre170705.1233c8d9e9b.drv' failed
```

cc @hyperfekt @lheckemann

---
GitHub: https://github.com/NixOS/nixpkgs/pull/56439
base-commit: dd94b0724cfcae751190ca001b827574c8aa94cc
