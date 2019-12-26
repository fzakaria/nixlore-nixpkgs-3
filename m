From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: texlab won't build on macOS
Date: Thu, 26 Dec 2019 01:42:04 +0000
Message-ID: <76520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/76520
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
When I try to install `texlab` on macOS 10.15 with `nix-darwin`, I got the following error:
```
...............] \ : info lifecycle core-js@2.6.11~postinstall: core-js@2.6[0m
> fsevents@1.2.11 install /nix/store/722inglv8pcrz2wgal76rg47zp2153mz-node_citeproc-0.1.0/lib/node_modules/citeproc/node_modules/fsevents
> node-gyp rebuild

make: Entering directory '/nix/store/722inglv8pcrz2wgal76rg47zp2153mz-node_citeproc-0.1.0/lib/node_modules/citeproc/node_modules/fsevents/build'
  SOLINK_MODULE(target) Release/.node
  CXX(target) Release/obj.target/fse/fsevents.o
../fsevents.cc:10:10: fatal error: 'CoreServices/CoreServices.h' file not found
#include "CoreServices/CoreServices.h"
         ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~
1 error generated.
make: *** [fse.target.mk:123: Release/obj.target/fse/fsevents.o] Error 1
make: Leaving directory '/nix/store/722inglv8pcrz2wgal76rg47zp2153mz-node_citeproc-0.1.0/lib/node_modules/citeproc/node_modules/fsevents/build'

```

**To Reproduce**
Steps to reproduce the behavior:
1. List `texlab` in `environment.systemPackages`
2. `darwin-rebuild switch`

**Metadata**
Please run `nix run nixpkgs.nix-info -c nix-info -m` and paste the result.
```
 - system: `"x86_64-darwin"`
 - host os: `Darwin 19.2.0, macOS 10.15.2`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.3.1`
 - channels(syp): `""`
 - channels(root): `"darwin, nixpkgs-20.03pre206486.a8fc904c7c0"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixpkgs`
```

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/76520
