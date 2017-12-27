From: "sjau" <sjau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: linuxPackages_4_14.rtlwifi_new fails to build
Date: Wed, 27 Dec 2017 09:13:08 +0000
Message-ID: <33102@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/33102
X-GitHub-Login: sjau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Trying to update to latest nixos-unstable-small

```
'/nix/store/2g5bbhgf7nj0dhgkjq5vdyrvdiahbzwa-busybox-1.27.2/bin/bunzip2' -> '/nix/store/8hqhvi4p1m1spax8nppc0yvs7yf3z7v4-extra-utils/bin/bunzip2'
'/nix/store/2g5bbhgf7nj0dhgkjq5vdyrvdiahbzwa-busybox-1.27.2/bin/busybox' -> '/nix/store/8hqhvi4p1m1spax8nppc0yvs7yf3z7v4-extra-utils/bin/busybox'
'/nix/store/2g5bbhgf7nj0dhgkjq5vdyrvdiahbzwa-busybox-1.27.2/bin/bzcat' -> '/nix/store/8hqhvi4p1m1spax8nppc0yvs7yf3z7v4-extra-utils/bin/bzcat'
'/nix/store/2g5bbhgf7nj0dhgkjq5vdyrvdiahbzwa-busybox-1.27.2/bin/bzip2' -> '/nix/store/8hqhvi4p1m1spax8nppc0yvs7yf3z7v4-extra-utils/bin/bzip2'
'/nix/store/2g5bbhgf7nj0dhgkjq5vdyrvdiahbzwa-busybox-1.27.2/bin/cal' -> '/nix/store/8hqhvi4p1m1spax8nppc0yvs7yf3z7v4-extra-utils/bin/cal'
/nix/store/h1vzl6bq4wif3m8dd1bw2p3fv4shjg3n-linux-4.14.9-dev/lib/modules/4.14.9/source/Makefile:939: *** "Cannot generate ORC metadata for CONFIG_UNWINDER_ORC=y, please install libelf-dev, libelf-devel or elfutils-libelf-devel".  Stop.
make[2]: *** [Makefile:146: sub-make] Error 2
make[1]: *** [Makefile:24: __sub-make] Error 2
make[1]: Leaving directory '/nix/store/h1vzl6bq4wif3m8dd1bw2p3fv4shjg3n-linux-4.14.9-dev/lib/modules/4.14.9/build'
make: *** [Makefile:58: all] Error 2
'/nix/store/2g5bbhgf7nj0dhgkjq5vdyrvdiahbzwa-busybox-1.27.2/bin/cat' -> '/nix/store/8hqhvi4p1m1spax8nppc0yvs7yf3z7v4-extra-utils/bin/cat'
builder for ‘/nix/store/jhbwbv52djv5xmn6z6km8jy1qiflaic5-rtlwifi_new-2017-07-18.drv’ failed with exit code 2
cannot build derivation ‘/nix/store/dd2al7gxryfb5ir5b15lpzfh860vhp7r-kernel-modules.drv’: 1 dependencies couldn't be built
building path(s) ‘/nix/store/9fgknwpl0in10v4jgfsb4ag1jbq6p23i-unit-sshd.service’
building path(s) ‘/nix/store/xmyrqgpfnzjhkcw4l05vpflw5jcyj5kv-unit-syncthing.service’
```

### Steps to reproduce

Switch to nixos unstable small
Add something busybox to your list of installed packages (e.g. enable dropbear)
Run update

## Technical details

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the
results.

 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.8, NixOS, 18.03pre123569.407198c1ccd (Impala)`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 1.11.16`
 - channels(hyper): `"nixos-18.03pre123638.1258d9a4914"`
 - channels(root): `"nixos-18.03pre123638.1258d9a4914"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/33102
