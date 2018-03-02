From: "dpc" <dpc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?`builder_for_=E2=80=98(...)neovim-ruby-env.drv=E2=80=99_failed_?= =?utf-8?q?with_exit_code_1`?=
Date: Fri, 02 Mar 2018 01:23:55 +0000
Message-ID: <36196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/36196
X-GitHub-Login: dpc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

I can't install `neovim` package anymore, and I don't know why


### Steps to reproduce


```
[I] dpc@futex ~> sudo nixos-rebuild switch
building Nix...
building the system configuration...
these derivations will be built:
  /nix/store/lv4khjybbjhh4dgzbjg2xk3bgrgiw4za-neovim-ruby-env.drv
  /nix/store/0m56d86bnxil80l808dz7a8dsc9xq6xb-neovim.drv
  /nix/store/v72hq4h3bmkjlwpvn36zp10zb4v8mysb-system-path.drv
  /nix/store/37y93p45chl3k9j30bdsjm0l7nx4iyd2-xsession.drv
  /nix/store/8hixx1m4svv5a6qi119rmy0psa00wsm5-desktops.drv
  /nix/store/0ij37brcyb210970plr92nlwrwg1l49x-unit-display-manager.service.drv
  /nix/store/0p37xcif0mwcn2k81yrlx9zfmbffbph6-dbus-1.drv
  /nix/store/2w6wzdknfi4jb9w6zfz5k4vqzwf0ipbp-unit-polkit.service.drv
  /nix/store/n1v1f406n26da6m17xc6fx0lnymx4lsc-unit-systemd-fsck-.service.drv
  /nix/store/zb0q645x4sy58v0xidcdzyqs4ahbpgwg-unit-dbus.service.drv
  /nix/store/dc5a64fc7sqzlkq23d7dnc4ik8pq4060-system-units.drv
  /nix/store/vrha4v4imrgcnkkh8y60pha6v6333jww-user-units.drv
  /nix/store/kapiwf91kbkn39305463caf0a8hx949f-etc.drv
  /nix/store/955w4zm4anjq4i2ry1rdi7n1nb1bfqix-nixos-system-futex.dpc.pw--18.03pre129076.831ef4756e3.drv
building path(s) ‘/nix/store/hnr5cvavqcd12iiclcpqy2vvwz2pry7d-neovim-ruby-env’
created 16 symlinks in user environment
ln: failed to create symbolic link '/nix/store/hnr5cvavqcd12iiclcpqy2vvwz2pry7d-neovim-ruby-env/bin/bundle': File exists
builder for ‘/nix/store/lv4khjybbjhh4dgzbjg2xk3bgrgiw4za-neovim-ruby-env.drv’ failed with exit code 1
cannot build derivation ‘/nix/store/0m56d86bnxil80l808dz7a8dsc9xq6xb-neovim.drv’: 1 dependencies couldn't be built
cannot build derivation ‘/nix/store/v72hq4h3bmkjlwpvn36zp10zb4v8mysb-system-path.drv’: 1 dependencies couldn't be built
cannot build derivation ‘/nix/store/955w4zm4anjq4i2ry1rdi7n1nb1bfqix-nixos-system-futex.dpc.pw--18.03pre129076.831ef4756e3.drv’: 1 dependencies couldn't be built
error: build of ‘/nix/store/955w4zm4anjq4i2ry1rdi7n1nb1bfqix-nixos-system-futex.dpc.pw--18.03pre129076.831ef4756e3.drv’ failed
```

It used to work fine. I was able to figure out that `neovim` package is the problem and when I remove it from my config, the problem is gone.

## Technical details

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the
results.


```
[I] dpc@futex ~ [100]> nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.20, NixOS, 18.03pre129076.831ef4756e3 (Impala)`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 1.11.16`
 - channels(root): `"nixos-18.03pre129076.831ef4756e3, nixpkgs-18.03pre129212.098c7f3d945"`
 - channels(dpc): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/36196
