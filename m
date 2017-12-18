From: "mrkgnao" <mrkgnao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Can't install nvidiaBeta drivers (collision)
Date: Mon, 18 Dec 2017 03:38:45 +0000
Message-ID: <32792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/32792
X-GitHub-Login: mrkgnao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

With `videoDrivers = [ "intel" "nvidiaBeta" ]`:

```
...
building path(s) ‘/nix/store/xdszy1jqymlchsfaay74j4gnhkckms78-kernel-modules’
building path(s) ‘/nix/store/k8wj0n5wvf41s2cvyl7mkfdb67wi34km-nvidia-libs’
building path(s) ‘/nix/store/5p28dwn2ps3vdbvai8m51jskl6rairdm-nvidia-persistenced-381.22’
building path(s) ‘/nix/store/zfdybfckis3qg1sjxg0y74j325mz9915-nvidia-settings-381.22’
collision between `/nix/store/nkh7b5clf83cxpq6qb600yynl0mzdp4f-nvidia-x11-384.98-4.9.68-bin/bin/nvidia-debugdump' and `/nix/store/n5y9g35qcmk5pkichf00p2qdqr259n2j-nvidia-x11-381.22-4.9.68-bin/bin/nvidia-debugdump'
builder for ‘/nix/store/jphd2fx2nzmg2rjk68sxz84r37m4lryd-kernel-modules.drv’ failed with exit code 25
cannot build derivation ‘/nix/store/aq700rxpsrg0kphk9h7rk8fblzszhhfb-nixos-system-leviathan-17.09.2378.af7e47921c4.drv’: 1 dependencies couldn't be built
error: build of ‘/nix/store/aq700rxpsrg0kphk9h7rk8fblzszhhfb-nixos-system-leviathan-17.09.2378.af7e47921c4.drv’ failed
```

### Steps to reproduce

The rest of my `configuration.nix` is [here](http://lpaste.net/781765269998534656).

## Technical details

 - system: `"x86_64-linux"`
 - host os: `Linux 4.9.66, NixOS, 17.09.2378.af7e47921c4 (Hummingbird)`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 1.11.15`
 - channels(frob): `"unstable-18.03pre122585.b212125b541"`
 - channels(root): `"nixos-17.09.2378.af7e47921c4"`
 - channels(mrkgnao): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/32792
