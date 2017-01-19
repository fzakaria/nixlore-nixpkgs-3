From: "dmmarkov" <dmmarkov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: ccacheWrapper broken
Date: Thu, 19 Jan 2017 06:46:12 +0000
Message-ID: <21984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21984
X-GitHub-Login: dmmarkov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
In channel nixpkgs-unstable ccacheWrapper is broken. I use it succesfully until this pull request https://github.com/NixOS/nixpkgs/pull/21415  was aceepted 

### Steps to reproduce
```
nixpkgs.config = {
  replaceStdenv = { pkgs }: trace "Enabling CCACHE" pkgs.ccacheStdenv;

  packageOverrides = pkgs: rec {
    ccacheWrapper = pkgs.lib.overrideDerivation (pkgs.ccacheWrapper.override {
        extraConfig = ''export CCACHE_COMPRESS=1 CCACHE_BASEDIR=/tmp CCACHE_DIR=/build/.ccache CCACHE_UMASK=002 CCACHE_MAXSIZE=5G'';
        }) (p: {
    });
};
```

After that try to build pkgs.cpio with ccache or any other package.

## Technical details
It's looks like override mechanism was broken. When I try to build cpio with dry-run option I get this log 
```
trace: Enabling CCACHE
these derivations will be built:
  /nix/store/3k02sr9jmrflm8y5py9ccbil7hhv195v-cpio-2.12.drv
these paths will be fetched (0.00 MiB download, 196.52 MiB unpacked):
  /nix/store/34vcv9j3w7d7niwand7dl8axy7c65zfr-ccache-links
  /nix/store/3al38ybllhnlckcjv1p35lm8cq0rhz55-coreutils-8.26
  /nix/store/49hz360b2i923wg8dcccwlbqc8yv4yii-glibc-2.24-dev
  /nix/store/4qkwbyayzvlsmwzj0y6mfw8awjf5fbd0-binutils-2.27
  /nix/store/63bjxmzwyqxikc537h5a915nhkbwi2qs-xz-5.2.2-bin
  /nix/store/7cfyhcd43xv8qz4x4lshz1llmbji3d35-patchelf-0.9
  /nix/store/7fka3pzc9jy29yxqdwr5g6bsg7s9hscx-ccache-3.2.5
  /nix/store/7szd9c3c688bf11hdzk6ml8lfnwr47r2-findutils-4.6.0
  /nix/store/94fbfg42f3sinwk17xfz2jjzg5v677vq-paxctl-0.9
  /nix/store/a3khm6g2lqp13a08r7y064dl5ysyrx08-gawk-4.1.3
  /nix/store/ap833cngp04ks5jnk11643ra899hrzpr-gzip-1.8
  /nix/store/bxy81zk2qix008a5hrkg6srvkbb2b7y4-stdenv
  /nix/store/cg0gxn11n6sadfrw3p7l8rh053gn3f0z-bash-4.4-p5
  /nix/store/gdw5qz99ihbv3l3nc91jdynfm3va46qq-zlib-1.2.10
  /nix/store/gq48z8ywqabwpf96k497chw52f5ypbs3-patch-2.7.5
  /nix/store/hq2xb24mnwczmf6qsxn9cvvi3n95cnw3-gnugrep-2.27
  /nix/store/hs8iwavmxmczvyxhjzwqdal4r8m7fxki-acl-2.2.52
  /nix/store/jar52969wyf10sh2wj62ipfjiw7xaq2j-gcc-5.4.0-lib
  /nix/store/jkas4im9rr89n86h8p4sh3p6j3zdapcr-glibc-2.24-bin
  /nix/store/jm6y7lwqhvxxg594ywi4ks7m3znfa4qi-gnumake-4.2.1
  /nix/store/jzrvam7wnb9rh3xb4c0napfwwggqyy3d-linux-headers-4.4.10
  /nix/store/kk71vkqipf30qc165718jmp0s8cggn2y-glibc-2.24
  /nix/store/lbpsvbylaki21vq14ncjvzzq8gln497v-xz-5.2.2
  /nix/store/m08mp1p349yq21ziii7a4il7knsahbzk-diffutils-3.5
  /nix/store/m3fmn3y2g95dnpirwg5zsbj08k3aw6xc-gnutar-1.29
  /nix/store/mvdbnyv9di3kkgp691rj98fyh24vk9lc-cpio-2.12.tar.bz2
  /nix/store/mzq2vxaa21hl0i3q8c8pk51ss9ix6dl7-ed-1.13
  /nix/store/ncqx1bmw4a6bpczyr08fz48467b2i7qw-CVE-2015-1197-cpio-2.12.patch
  /nix/store/nfkp1py9r5wdgpwy8wcivdhx6m06k9jy-attr-2.4.47
  /nix/store/py72h78ry1a6593dzv5qx75kaqrpnkgq-ccache-links-wrapper
  /nix/store/r9naizgz7w8wwsb64j2ir0fp4qqhlgc6-bzip2-1.0.6.0.1
  /nix/store/rmrkgnkdghahq7kjr1p1isv3d88npkb7-gnused-4.3
  /nix/store/yai0jb6s2myp7n5iziqa2nfwrvnbxi3c-gcc-5.4.0
  /nix/store/yn142bzjxlngbvikkw5qgwzpy1ynbikj-bzip2-1.0.6.0.1-bin
  /nix/store/zwsnrscqhqsghz3jzrhbbrjx6v8hxmmm-pcre-8.39
```

Inside scripts of ccache-links that wraps compiler should be environment params that was overrided by packageOverrides and replaceStdenv. But ccache-links only fetch from cache and they don't contains override option extraConfig.

```
cat /nix/store/34vcv9j3w7d7niwand7dl8axy7c65zfr-ccache-links/bin/gcc

#!/bin/sh

exec /nix/store/7fka3pzc9jy29yxqdwr5g6bsg7s9hscx-ccache-3.2.5/bin/ccache /nix/store/yai0jb6s2myp7n5iziqa2nfwrvnbxi3c-gcc-5.4.0/bin/gcc "$@"
```

* System: Ubuntu 16.04.1 LTS
* Nix version: 1.11.4(not depend, upper version has the same problem)
* Nixpkgs version: upstream from nixpkgs-unstable

---
GitHub: https://github.com/NixOS/nixpkgs/issues/21984
