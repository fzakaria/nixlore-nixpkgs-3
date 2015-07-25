From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] ARM SD card image expressions
Date: Sat, 25 Jul 2015 18:12:46 +0000
Message-ID: <8978.c124868794@nixpkgs.nixlore.dev>
In-Reply-To: <8978@nixpkgs.nixlore.dev>
References: <8978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8978#issuecomment-124868794
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hm, I thought the sd-card derivations were meant to be evaluated on x86 machine (cross-compile), but  doesn't look like it(?), seeing as the name "sd-image-x86_64-linux.img" appears in the output and that the build fails:

```
$ nix-build nixos -A config.system.build.sdImage -I nixos-config=nixos/modules/installer/cd-dvd/sd-image-armv7l-multiplatform.nix
warning: dumping very large path (> 256 MiB); this may run out of memory
download-from-binary-cache.pl: still waiting for ‘https://cache.nixos.org/2j2hbvvs9l58rs1ml6v5k43z18rv7y2n.narinfo’ after 5 seconds...
these derivations will be built:
  /nix/store/dysh0m5qzvrqhx65an2ib0vxmwc9ga1l-nixos-15.07.git.c8ee2af.drv
  /nix/store/4djnpmg8qwbq1niizgr7f0rjd533na6n-local-cmds.drv
  /nix/store/a0d6im0nfwcbfba4gnlb9qxvad1vbqcg-stage-2-init.sh.drv
  /nix/store/93j8bhv9xh8pg20xg8a5lrx21kikg2w9-nixos-15.07.git.c8ee2af.drv
  /nix/store/891s6103zf195ilbzp2181k4qdd9abmm-ext4-fs.img.drv
  /nix/store/6az0hin4yh9sx0w8798w2kw4a8jdxwv0-sd-image-x86_64-linux.img.drv
building path(s) ‘/nix/store/7mixz7bh33znig4b4lnl8wpbpq5vmzvg-nixos-15.07.git.c8ee2af’
building path(s) ‘/nix/store/j7fgqq1d8jpr6gg38y8sp72xn755p08y-local-cmds’
building path(s) ‘/nix/store/jjscf27319h7splgjgy1fpg73a36mghr-stage-2-init.sh’
building path(s) ‘/nix/store/l34xh4z39swji7cx8pgsg2mz9ndxmlij-nixos-15.07.git.c8ee2af’
building path(s) ‘/nix/store/ph884s122jcqknbp1ygq58hrkdlzygwh-ext4-fs.img’
Creating an EXT4 image of 2060423168 bytes (numInodes=94634, numDataBlocks=313765)
mke2fs 1.42.13 (17-May-2015)
ext2fs_check_if_mount: Can't check if filesystem is mounted due to missing mtab file while determining whether /nix/store/ph884s122jcqknbp1ygq58hrkdlzygwh-ext4-fs.img is mounted.
Discarding device blocks: done                            
Creating filesystem with 503033 4k blocks and 125952 inodes
Filesystem UUID: 44444444-4444-4444-8888-888888888888
Superblock backups stored on blocks: 
    32768, 98304, 163840, 229376, 294912

Allocating group tables: done                            
Writing inode tables: done                            
Creating journal (8192 blocks): done
Writing superblocks and filesystem accounting information: done 

/nix/store/p75sm846yb0pdxziiy6982sknjynsdn9-stdenv/setup: line 846: 040000 | 0/nix/store/7mixz7bh33znig4b4lnl8wpbpq5vmzvg-nixos-15.07.git.c8ee2af/nixos/nixpkgs/popcorntime-0.3.7.2-src/node_modules/adm-zip/test/assets/attributes_test 555: division by 0 (error token is "nix/store/7mixz7bh33znig4b4lnl8wpbpq5vmzvg-nixos-15.07.git.c8ee2af/nixos/nixpkgs/popcorntime-0.3.7.2-src/node_modules/adm-zip/test/assets/attributes_test 555")
builder for ‘/nix/store/891s6103zf195ilbzp2181k4qdd9abmm-ext4-fs.img.drv’ failed with exit code 1
cannot build derivation ‘/nix/store/6az0hin4yh9sx0w8798w2kw4a8jdxwv0-sd-image-x86_64-linux.img.drv’: 1 dependencies couldn't be built
error: build of ‘/nix/store/6az0hin4yh9sx0w8798w2kw4a8jdxwv0-sd-image-x86_64-linux.img.drv’ failed
```

Wait... the error is in "nix/store/7mixz7bh33znig4b4lnl8wpbpq5vmzvg-nixos-15.07.git.c8ee2af/nixos/nixpkgs/popcorntime-0.3.7.2-src/....", why does it pull in that?! I have popcorntime-0.3.7.2-src/ as an "untracked" directory in my git working tree. It shouldn't be referenced by anything.

After removing popcorntime-0.3.7.2-src/ and restarting build, it works (build completes). But it prints this suspicious warning:

```
$ nix-build nixos -A config.system.build.sdImage -I nixos-config=nixos/modules/installer/cd-dvd/sd-image-armv7l-multiplatform.nix
...
mkfs.fat 3.0.28 (2015-05-16)
/nix/store/hclz1k77i74av9ph4ymwsklj5bhkp3ww-extlinux-conf-builder.sh: line 121: cd: /nix/var/nix/profiles: No such file or directory
```
