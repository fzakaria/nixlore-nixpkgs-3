From: "moaxcp" <moaxcp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: fetchzip did not check change in url
Date: Mon, 16 Apr 2018 01:50:10 +0000
Message-ID: <38984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/38984
X-GitHub-Login: moaxcp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

I started working on a version bump of visualvm. When I updated the url to https://github.com/visualvm/visualvm.src/releases/download/1.4/visualvm_14.zip I expected nix-build to complain about the sha256 not matching the file. When I run ./results/bin/visualvm it looks like visualvm-1.3.9 was downloaded and installed in the results dir. Is this an issue?

### Steps to reproduce

from nixpkgs edit `pkgs/developlemnt/tools/java/visualvm/default.nix`

```
name = "visualvm-1.4";
url = "https://github.com/visualvm/visualvm.src/releases/download/1.4/visualvm_14.zip";
```
run `nix-build -A visualvm`

## Technical details

Ouput was:

```
john@n1 ~/p/nixpkgs (visualvm)> nix-build -A visualvm
these derivations will be built:
  /nix/store/3kfka3h3y4gcz46gldc86b5ph95914in-visualvm-1
these paths will be fetched (8.66 MiB download, 36.98 Mi
  /nix/store/xmblrc79cl57282jlzjz8kdiwpbs6wzp-source
copying path '/nix/store/xmblrc79cl57282jlzjz8kdiwpbs6wz
building '/nix/store/3kfka3h3y4gcz46gldc86b5ph95914in-vi
unpacking sources
unpacking source archive /nix/store/xmblrc79cl57282jlzjz
source root is source
patching sources
configuring
no configure script, doing nothing
building
no Makefile, doing nothing
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /ni
shrinking /nix/store/bnylcjr1ifgmnnrhdk9826jz11jfkiai-vibprofilerinterface.so
shrinking /nix/store/bnylcjr1ifgmnnrhdk9826jz11jfkiai-viprofilerinterface.so
shrinking /nix/store/bnylcjr1ifgmnnrhdk9826jz11jfkiai-virofilerinterface.so
shrinking /nix/store/bnylcjr1ifgmnnrhdk9826jz11jfkiai-virinterface.so
shrinking /nix/store/bnylcjr1ifgmnnrhdk9826jz11jfkiai-vi/libprofilerinterface.sl
shrinking /nix/store/bnylcjr1ifgmnnrhdk9826jz11jfkiai-vi
bprofilerinterface.so
shrinking /nix/store/bnylcjr1ifgmnnrhdk9826jz11jfkiai-vifilerinterface.so
shrinking /nix/store/bnylcjr1ifgmnnrhdk9826jz11jfkiai-vilibprofilerinterface.so
shrinking /nix/store/bnylcjr1ifgmnnrhdk9826jz11jfkiai-vitch-410.so
shrinking /nix/store/bnylcjr1ifgmnnrhdk9826jz11jfkiai-vich-410.so
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-bin
stripping (with command strip and flags -S) in /nix/stor
patching script interpreter paths in /nix/store/bnylcjr1
/nix/store/bnylcjr1ifgmnnrhdk9826jz11jfkiai-visualvm-1.4m "/bin/sh" to "/nix/store/zqh3l3lyw32q1ayb15bnvg9f24j5v
/nix/store/bnylcjr1ifgmnnrhdk9826jz11jfkiai-visualvm-1.4rom "/bin/sh" to "/nix/store/zqh3l3lyw32q1ayb15bnvg9f24j
checking for references to /tmp/nix-build-visualvm-1.4.dualvm-1.4...
/nix/store/bnylcjr1ifgmnnrhdk9826jz11jfkiai-visualvm-1.4
```

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the
results.

```
john@n1 ~/p/nixpkgs (visualvm)> nix-shell -p nix-info --run "nix-info -m"
these paths will be fetched (0.82 MiB download, 4.38 MiB unpacked):
  /nix/store/5hszvi0hczzh25mmsz5rkb9qa758c10p-bash-4.4-p12-dev
  /nix/store/9bkj2zjc8jdzwgwdwb5d890hrhrk9d3g-bash-4.4-p12-dev
  /nix/store/bkx6rzqciq0sdn1z5liard33ffvv1n3s-bash-4.4-p12-doc
  /nix/store/d5ki460cwwydf93f31is95sqpcf334r4-bash-4.4-p12-info
  /nix/store/f1rp3j71id6g6zcmiafrksmw1cgydl9k-bash-4.4-p12-doc
  /nix/store/fskpf2pdlgn4gm2kay7lfbw1cmjil6s3-bash-4.4-p12-man
copying path '/nix/store/bkx6rzqciq0sdn1z5liard33ffvv1n3s-bash-4.4-p12-doc' from 'https://cache.nixos.org'...
copying path '/nix/store/f1rp3j71id6g6zcmiafrksmw1cgydl9k-bash-4.4-p12-doc' from 'https://cache.nixos.org'...
copying path '/nix/store/d5ki460cwwydf93f31is95sqpcf334r4-bash-4.4-p12-info' from 'https://cache.nixos.org'...
copying path '/nix/store/fskpf2pdlgn4gm2kay7lfbw1cmjil6s3-bash-4.4-p12-man' from 'https://cache.nixos.org'...
copying path '/nix/store/5hszvi0hczzh25mmsz5rkb9qa758c10p-bash-4.4-p12-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/9bkj2zjc8jdzwgwdwb5d890hrhrk9d3g-bash-4.4-p12-dev' from 'https://cache.nixos.org'...
 - system: `"x86_64-linux"`
 - host os: `Linux 4.15.17, NixOS, 18.03.132008.ad771371fb2 (Impala)`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.0`
 - channels(root): `"nixos-18.03.132008.ad771371fb2"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/38984
