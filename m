From: "noteed" <noteed@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Fixed-output derivation hash mismatch while building autoconf
Date: Wed, 05 Sep 2018 05:49:59 +0000
Message-ID: <46087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/46087
X-GitHub-Login: noteed
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


## Issue description

While building autoconf (disabling usage of cache.nixos.org to force a build), I obtain this error:

```
these derivations will be built:
...
  /nix/store/wjrgizgdaciby42rsk6js9pw8gdjinnv-gnum4-1.4.18.drv
  /nix/store/81p978xba56w138wxrzp55nsxvsqxzkm-autoconf-2.69.drv
building '/nix/store/i561fw1pqqxcicbqciisc8d8nbpdvkzk-curl-7.61.0.tar.bz2.drv'...
building '/nix/store/drsdq2ca1q1dj1hd0r1w2hl4s0fak1vh-bootstrap-tools.tar.xz.drv'...
fixed-output derivation produced path '/nix/store/gr45vf6hhqxawj7dpai80v4rqw6lfm7v-bootstrap-tools.tar.xz' with sha256 hash '150lbfq8d11fb0z25dz3a7mn3wfq94d0r9zy1a65bv0m3547dcab' instead of the expected hash '17y04f40qbw6h04484zw5847pg51ilq2v292g45scwfpgmrg1qxb'
cannot build derivation '/nix/store/bfil786fxmnjcwc7mqpm0mk4xnm2cphg-bootstrap-tools.drv': 1 dependencies couldn't be built
building '/nix/store/bb3jgllgc21jhn52kbsf3wsfykvr071x-c-ares-1.14.0.tar.gz.drv'...
cannot build derivation '/nix/store/cfd8kwpjak4yxs6jq20an627wh6rg864-zlib-1.2.11.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/aa9rfzrbsc3jmlbp5rljx4rjv922zk7q-curl-7.61.0.drv': 1 dependencies couldn't be built
building '/nix/store/xnw0pmd0h6gpbw26gp05b5x52kv28h6i-mirrors-list.drv'...
cannot build derivation '/nix/store/id6xhmpf46556fzcy5jfz9y95329wsiz-autoconf-2.69.tar.xz.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/2q5nd2iv2l24khriw2kk7bxd2b7vgrj4-m4-1.4.18.tar.bz2.drv': 1 dependencies couldn't be built
building '/nix/store/clwl4yh7pvsj5cy94n9chzr3dfrvi4hh-perl-5.28.0.drv'...
cannot build derivation '/nix/store/81p978xba56w138wxrzp55nsxvsqxzkm-autoconf-2.69.drv': 1 dependencies couldn't be built
error: build of '/nix/store/81p978xba56w138wxrzp55nsxvsqxzkm-autoconf-2.69.drv' failed
```

### Steps to reproduce

This one fails directly after announcing the build plan:

```
$ NIX_PATH=nixpkgs=https://github.com/nixos/nixpkgs/archive/e9d4bab0.tar.gz nix-shell --option build-use-substitutes false -p autoconf
```

The following builds a lot of stuff before failing similarly:

```
$ nix-shell --option build-use-substitutes false -p autoconf
```

## Technical details

```
$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 4.9.0-7-amd64, Debian GNU/Linux, 9 (stretch)`
 - multi-user?: `no`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.1`
 - channels(north): `"nixpkgs-18.09pre151052.4477cf04b67"`
 - nixpkgs: `/home/north/.nix-defexpr/channels/nixpkgs`
```

Note that I talk about autoconf because that's the error I saw. While gathering notes to write this issue, it is instead bootstrap-tools that is mentioned, but the problem is similar.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/46087
