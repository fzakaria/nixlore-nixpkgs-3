From: "sjau" <sjau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: rtlwifi_new cannot be built on unstable
Date: Mon, 05 Feb 2018 03:37:41 +0000
Message-ID: <34605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/34605
X-GitHub-Login: sjau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

rtlwifi_new cannot be built on unstable anymore.

```
++ expr 37748736 / 759745
+ pcent=49
+ test 49 -lt 100
+ MS_Printf '\b\b\b\b\b\b\b'
+ printf '\b\b\b\b\b\b\b'
+ test 49 -lt 10
+ MS_Printf '   49%% '
+ printf '   49%% '
   49% ++ expr 37748736 + 4194304
+ pos=41943040
+ test 41943040 -le 75974535
+ dd bs=4194304 count=1
++ expr 75974535 / 100
+ pcent=759745
++ expr 41943040 / 759745
+ pcent=55
+ test 55 -lt 100
+ MS_Printf '\b\b\b\b\b\b\b'
+ printf '\b\b\b\b\b\b\b'
+ test 55 -lt 10
+ MS_Printf '   55%% '
+ printf '   55%% '
   55% ++ expr 41943040 + 4194304
+ pos=46137344
+ test 46137344 -le 75974535
+ dd bs=4194304 count=1
cc1: some warnings being treated as errors
make[4]: *** [/nix/store/ganihdijy50pgqxpqmlwlk9alikv9nf0-linux-4.15-dev/lib/modules/4.15.0/source/scripts/Makefile.build:317: /tmp/nix-build-rtlwifi_new-2017-07-18.drv-0/source/base.o] Error 1
make[3]: *** [/nix/store/ganihdijy50pgqxpqmlwlk9alikv9nf0-linux-4.15-dev/lib/modules/4.15.0/source/Makefile:1508: _module_/tmp/nix-build-rtlwifi_new-2017-07-18.drv-0/source] Error 2
make[2]: *** [Makefile:146: sub-make] Error 2
make[1]: *** [Makefile:24: __sub-make] Error 2
make[1]: Leaving directory '/nix/store/ganihdijy50pgqxpqmlwlk9alikv9nf0-linux-4.15-dev/lib/modules/4.15.0/build'
make: *** [Makefile:58: all] Error 2
builder for ‘/nix/store/x3w1gyjvki4y8mf9d16mmmvc1kpigpin-rtlwifi_new-2017-07-18.drv’ failed with exit code 2
cannot build derivation ‘/nix/store/sfax0jm1id535imhs3b966cvpd08pgdv-kernel-modules.drv’: 1 dependencies couldn't be built
building path(s) ‘/nix/store/67k9505kcplrdlk3hvnfvbrsfvf282yv-unit-systemd-udevd.service’
building path(s) ‘/nix/store/ybr7qr1gf53kh0sy17k88yp5jx9g9qyq-unit-upower.service’
building path(s) ‘/nix/store/gzqs1b7xqnn1nbkggrm2df3650llx61i-unit-vboxnet0.service’
building path(s) ‘/nix/store/k2qxj2050ildmz1wh4a88rvzl4pkxv6r-unit-virtlockd.service’
cannot build derivation ‘/nix/store/9yz0kzisky2fwgnwyfx80d4n51w3ad21-nixos-system-subi-18.03pre126729.2e4aded3669.drv’: 1 dependencies couldn't be built
error: build of ‘/nix/store/9yz0kzisky2fwgnwyfx80d4n51w3ad21-nixos-system-subi-18.03pre126729.2e4aded3669.drv’ failed
```

### Steps to reproduce

Use nixos-unstable and add to hardware-configuration.nix

```
  boot.extraModulePackages = [ config.boot.kernelPackages.rtlwifi_new ];
```

## Technical details

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the
results.

 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.14, NixOS, 18.03.git.0663e97 (Impala)`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 1.11.16`
 - channels(hyper): `"nixos-18.03pre123638.1258d9a4914"`
 - channels(root): `"nixos-18.03pre126729.2e4aded3669"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/34605
