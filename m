From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: libbsd build fails on darwin
Date: Thu, 15 Feb 2018 01:17:03 +0000
Message-ID: <34989@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/34989
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

```
patching file include/bsd/string.h
Hunk #1 FAILED at 37.
1 out of 1 hunk FAILED -- saving rejects to file include/bsd/string.h.rej
```

cc @matthewbauer 

### Steps to reproduce

```
imac:~ davidak$ nix-shell -p nox --run "nox-review pr 34975"
=== Reviewing PR 34975 : stubby: init at 0.2.1
==> Fetching base (master)
==> Fetching PR
==> Fetching extra history for merging
==> Merging PR into base
Auto-merging pkgs/top-level/all-packages.nix
Building in /var/folders/fb/knpgn__s7_s20d_x1gsllflr0000gn/T/nox-review-e2eu1ee0: stubby
Invoking nix-build -A stubby /Users/davidak/.nox/nixpkgs
these derivations will be built:
  /nix/store/08npd4qks90iq79z55fg30dqacwhldhb-libbsd-0.8.7.drv
  /nix/store/s9qinr5vz8ri2f2f781cl1xc8s8h4y8s-source.drv
  /nix/store/97vws45sdsmbrym202jwv2lrfqj7ih78-stubby-0.2.1.drv
building path(s) ‘/nix/store/iccpz0n9fiap97wmfcsxv3ak0afyx41a-libbsd-0.8.7’
building path(s) ‘/nix/store/yvnkac1hy68hakmnqmnwy4yx0rhay3xn-source’
unpacking sources
unpacking source archive /nix/store/rzm65zpvn7qyyg2ls67vrmwgibljkq67-libbsd-0.8.7.tar.xz
source root is libbsd-0.8.7
setting SOURCE_DATE_EPOCH to timestamp 1515857404 of file libbsd-0.8.7/ChangeLog
patching sources
applying patch /nix/store/x12pj9za73n0dpnbs0dy9rf5106bvdqf-darwin.patch
patching file configure.ac
patching file include/bsd/libutil.h
patching file include/bsd/stdio.h
patching file include/bsd/string.h
Hunk #1 FAILED at 37.
1 out of 1 hunk FAILED -- saving rejects to file include/bsd/string.h.rej
patching file src/Makefile.am
patching file src/arc4random_bsd.h
patching file src/arc4random_linux.h
patching file src/arc4random_osx.h
patching file src/fgetln.c
patching file src/fpurge.c
patching file src/funopen.c
patching file src/getentropy.c
patching file src/hash/sha512.h
patching file src/hash/sha512c.c
patching file src/nlist.c
patching file src/setproctitle.c
patching file src/strlcat.c
patching file src/strlcpy.c
patching file src/strmode.c
builder for ‘/nix/store/08npd4qks90iq79z55fg30dqacwhldhb-libbsd-0.8.7.drv’ failed with exit code 1
cannot build derivation ‘/nix/store/97vws45sdsmbrym202jwv2lrfqj7ih78-stubby-0.2.1.drv’: 1 dependencies couldn't be built
error: build of ‘/nix/store/97vws45sdsmbrym202jwv2lrfqj7ih78-stubby-0.2.1.drv’ failed
The invocation of "nix-build -A stubby /Users/davidak/.nox/nixpkgs" failed
```

## Technical details

 - system: `"x86_64-darwin"`
 - host os: `Darwin 14.5.0, macOS 10.10.5`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 1.11.13`
 - channels(davidak): `"nixpkgs-18.03pre127915.eef9d363e1c"`
 - channels(root): `"nixpkgs-18.03pre121255.45a85eaceb"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/34989
