From: "svend" <svend@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nmap fails to build on Darwin
Date: Thu, 22 Aug 2019 00:16:43 +0000
Message-ID: <67223@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/67223
X-GitHub-Login: svend
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

nmap 7.80 fails to build on Darwin due to a patch that fails to apply. An upstream patch no longer cleanly applies:

https://github.com/nmap/nmap/pull/1363

**To Reproduce**

`nix-env -i nmap`

```
$ nix-env -i nmap
warning: there are multiple derivations named 'nmap-7.80'; using the first one
installing 'nmap-7.80'
these derivations will be built:
  /nix/store/29skzzmvll6l66lsyhpyx9pkcyavvxm0-nmap-7.80.drv
building '/nix/store/29skzzmvll6l66lsyhpyx9pkcyavvxm0-nmap-7.80.drv'...
unpacking sources
unpacking source archive /nix/store/d34y65yv8sr9hc09i1y3yw4abwws1j3y-nmap-7.80.tar.bz2
source root is nmap-7.80
setting SOURCE_DATE_EPOCH to timestamp 1564721388 of file nmap-7.80/zenmap-7.80-1.spec
patching sources
applying patch /nix/store/q9sv5r40lq5y3kknf30vbf862jwa9cgv-zenmap.patch
patching file zenmap/zenmapCore/Paths.py
Hunk #1 succeeded at 155 (offset 40 lines).
applying patch /nix/store/aswy1h70sdw2x6vj9z6nd3mjc8s9lz6a-5bbe66f1bd8cbd3718f5805139e2e8139e6849bb.diff
patching file nmap_error.cc
Hunk #1 FAILED at 135.
1 out of 1 hunk FAILED -- saving rejects to file nmap_error.cc.rej
patching file nping/EchoServer.cc
builder for '/nix/store/29skzzmvll6l66lsyhpyx9pkcyavvxm0-nmap-7.80.drv' failed with exit code 1
error: build of '/nix/store/29skzzmvll6l66lsyhpyx9pkcyavvxm0-nmap-7.80.drv' failed
```

**Expected behavior**

**Screenshots**
If applicable, add screenshots to help explain your problem.

**Additional context**


**Metadata**

 - system: `"x86_64-darwin"`
 - host os: `Darwin 18.7.0, macOS 10.14.6`
 - multi-user?: `no`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.2.2`
 - channels(ssorensen): `"nixpkgs-19.09pre190003.ed07403382c"`
 - nixpkgs: `/Users/ssorensen/.nix-defexpr/channels/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/67223
