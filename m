From: "KiaraGrouwstra" <KiaraGrouwstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: dpkg complains about rm missing from path
Date: Thu, 27 Dec 2018 18:49:11 +0000
Message-ID: <52987@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/52987
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

The [NixOS cheatsheet](https://nixos.wiki/wiki/Cheatsheet) claims I can install `.deb` files through a Nix-installed `dpkg`, but when trying this I encounter some errors.

### Steps to reproduce

Example using the [`.deb`](http://cdn2.ime.sogou.com/dl/index/1524572264/sogoupinyin_2.2.0.0108_amd64.deb?st=CfF6Kauq-OnY4i5tBqZTIg&e=1545936534&fn=sogoupinyin_2.2.0.0108_amd64.deb) for [Sogou Pinyin](https://pinyin.sogou.com/linux/), a popular proprietary Chinese IME:

```
$ sudo dpkg -i sogoupinyin_2.2.0.0108_amd64.deb
dpkg: error: cannot scan updates directory '/var/lib/dpkg/updates/': No such file or directory
# sure, I'll make you some directories.
$ sudo mkdir -p /var/lib/dpkg/updates/

$ sudo dpkg -i sogoupinyin_2.2.0.0108_amd64.deb
dpkg: error: failed to open package info file '/var/lib/dpkg/status' for reading: No such file or directory
# sure, I can make that.
$ sudo touch /var/lib/dpkg/status

$ sudo dpkg -i sogoupinyin_2.2.0.0108_amd64.deb
dpkg: warning: '/nix/store/dm20hrdk6s4jzfmk1197p2nya0p8fy3a-coreutils-8.29/bin/rm' not found in PATH or not executable
dpkg: warning: '/nix/store/dm20hrdk6s4jzfmk1197p2nya0p8fy3a-coreutils-8.29/bin/diff' not found in PATH or not executable
dpkg: warning: '/nix/store/143saabh5yjfbpwwadvc8hm31khxxrb6-dpkg-1.19.0.5/bin/dpkg-deb' not found in PATH or not executable
dpkg: error: 3 expected programs not found in PATH or not executable
Note: root's PATH should usually contain /usr/local/sbin, /usr/sbin and /sbin

# so, something's wrong with `rm` and the like involving $PATH and those locations? let's check them out.
$ which rm
/run/current-system/sw/bin/rm
# so there's our `rm`. is this in $PATH?
$  echo $PATH
/home/tycho/bin /run/wrappers/bin /home/tycho/.nix-profile/bin /nix/var/nix/profiles/default/bin /run/current-system/sw/bin /etc/profiles/per-user/tycho/bin
# looks like its folder is! let's check it there?
$  ll /run/current-system/sw/bin/rm
lrwxrwxrwx 15 root root 65 Jan  1  1970 /run/current-system/sw/bin/rm -> /nix/store/dm20hrdk6s4jzfmk1197p2nya0p8fy3a-coreutils-8.29/bin/rm
# we know that place from the error trace. let's check that?
$ ll /nix/store/dm20hrdk6s4jzfmk1197p2nya0p8fy3a-coreutils-8.29/bin/rm
lrwxrwxrwx 1 root root 9 Jan  1  1970 /nix/store/dm20hrdk6s4jzfmk1197p2nya0p8fy3a-coreutils-8.29/bin/rm -> coreutils
# it points to coreutils? I'm confused how that works.
$ coreutils
Try 'coreutils --help' for more information.
$ coreutils --help
Usage: coreutils --coreutils-prog=PROGRAM_NAME [PARAMETERS]... 
...
```

At this point I'm feeling confused what's going on here and what the errors might be going on about, as well as why I haven't seen similar reports here despite `dpkg` used apparently having been tried.

## Technical details

 - system: `"x86_64-linux"`
 - host os: `Linux 4.18.0, NixOS, 18.09.1799.b9fa31cea0e (Jellyfish)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.1.3`
 - channels(root): `"nixos-18.09.1799.b9fa31cea0e, nixos-unstable-small-19.03pre164396.24cdaa7b488"`
 - channels(tycho): `"nixos-unstable-small-19.03pre164396.24cdaa7b488"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/52987
