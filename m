From: "lucabrunox" <lucabrunox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Cannot build nodejs sqlite package
Date: Wed, 05 Nov 2014 09:21:22 +0000
Message-ID: <4842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/4842
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've tried everything, did patchShebangs, replaced the original sources with custom sources with patchShebangs etc. In any way, I get the same error.

The reason is that sqlite ships its own copy of node-pre-gyp. I even did a patchShebangs of the sources of sqlite before building, but for some reason it's still using the old tgz.

```
$ nix-build -A nodePackages.ghost
these derivations will be built:
  /nix/store/9wz121ij370r23c3yfd9qx7jajw4n10c-node-ghost-0.5.3.drv
  /nix/store/f16mzkpaskc947w9l246mf10cif22hp1-node-sqlite3-2.2.7.drv
building path(s) `/nix/store/fg548w24qilw4kv61w363mbbswx2ghwp-node-sqlite3-2.2.7'
[pbuilding /nix/store/fg548w24qilw4kv61w363mbbswx2ghwp-node-sqlite3-2.2.7
[punpacking sources
[q[ppatching sources
[q[pconfiguring
'node_modules/nan' -> '/nix/store/f3qj913s1qg8zhg6zp4fp8izlhx53pxc-node-nan-1.1.2/lib/node_modules/nan'
'node_modules/node-pre-gyp' -> '/nix/store/dijsy9scbj8dxi13knlbcqipskasx641-bin-node-pre-gyp-0.5.22/lib/node_modules/node-pre-gyp'
'node_modules/set-immediate' -> '/nix/store/rchkc2xjrrcmc01rj8fzqda44h575s3b-node-set-immediate-0.1.1/lib/node_modules/set-immediate'
[q[pbuilding

> sqlite3@2.2.7 install /tmp/nix-build-node-sqlite3-2.2.7.drv-0/node_modules/sqlite3
> node-pre-gyp install --fallback-to-build

sh: /tmp/nix-build-node-sqlite3-2.2.7.drv-0/node_modules/sqlite3/node_modules/.bin/node-pre-gyp: /usr/bin/env: bad interpreter: No such file or directory

npm ERR! sqlite3@2.2.7 install: `node-pre-gyp install --fallback-to-build`
npm ERR! Exit status 126
npm ERR! 
npm ERR! Failed at the sqlite3@2.2.7 install script.
npm ERR! This is most likely a problem with the sqlite3 package,
npm ERR! not with npm itself.
npm ERR! Tell the author that this fails on your system:
npm ERR!     node-pre-gyp install --fallback-to-build
npm ERR! You can get their info via:
npm ERR!     npm owner ls sqlite3
npm ERR! There is likely additional logging output above.
npm ERR! System Linux 3.13.0-24-generic
npm ERR! command "/nix/store/ncah8lc9bknp3pvfvb1d8yc22g779brp-nodejs-0.10.32/bin/node" "/nix/store/ncah8lc9bknp3pvfvb1d8yc22g779brp-nodejs-0.10.32/bin/npm" "--registry" "http://www.example.com" "--nodedir=/nix/store/8s9m2mn5cidrc51z3f15ncbnhfxh4ajw-node-sources" "install" "/nix/store/78lvjclnnpkq71dyrish370dwwbmd2fq-sqlite3-2.2.7.tgz"
npm ERR! cwd /tmp/nix-build-node-sqlite3-2.2.7.drv-0
npm ERR! node -v v0.10.32
npm ERR! npm -v 1.4.28
npm ERR! code ELIFECYCLE
npm ERR! not ok code 0
[q[qbuilder for `/nix/store/f16mzkpaskc947w9l246mf10cif22hp1-node-sqlite3-2.2.7.drv' failed with exit code 1
cannot build derivation `/nix/store/9wz121ij370r23c3yfd9qx7jajw4n10c-node-ghost-0.5.3.drv': 1 dependencies couldn't be built
error: build of `/nix/store/9wz121ij370r23c3yfd9qx7jajw4n10c-node-ghost-0.5.3.drv' failed
```

cc @svanderburg

---
GitHub: https://github.com/NixOS/nixpkgs/issues/4842
