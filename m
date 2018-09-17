From: "waynr" <waynr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: future painpoints in building nix packages from source
Date: Mon, 17 Sep 2018 01:19:30 +0000
Message-ID: <46764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/46764
X-GitHub-Login: waynr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

A few months ago I ran into a problem in which a github pull request commit was referenced by a nix package as a patch that should applied at build time. Not surprisingly, someone ended up force pushing their PR branch and effectively wiping out the patch, leading to pain when i attempted to build (I think it was Python3) from source.

I happen to be waiting for another build at the moment so I thought I would see whether this problem remains. It does:
```
<wayne@decay:~/projects/NixOS/nixpkgs>
zsh/2 1933  (git)-[release-18.09]-% egrep -rn "github.*pull.*.patch"
pkgs/os-specific/linux/acpi-call/default.nix:14:      url = "https://github.com/mkottman/acpi_call/pull/67.patch";
pkgs/os-specific/linux/bbswitch/default.nix:19:    url = "https://github.com/Bumblebee-Project/bbswitch/pull/102.patch";
pkgs/applications/audio/clementine/default.nix:26:      url = "https://github.com/clementine-player/Clementine/pull/5630.patch";
pkgs/applications/science/logic/vampire/default.nix:25:      url = https://github.com/vprover/vampire/pull/54.patch;
pkgs/applications/science/logic/vampire/default.nix:31:      url = https://github.com/vprover/vampire/pull/55.patch;
pkgs/applications/science/logic/vampire/default.nix:37:      url = https://github.com/vprover/vampire/pull/56.patch;
pkgs/applications/misc/mqtt-bench/default.nix:19:      url = "https://patch-diff.githubusercontent.com/raw/takanorig/mqtt-bench/pull/13.patch";
pkgs/applications/misc/qsyncthingtray/default.nix:29:    url = "https://patch-diff.githubusercontent.com/raw/sieren/QSyncthingTray/pull/225.patch";
pkgs/applications/misc/volnoti/default.nix:20:      url = "https://github.com/davidbrazdil/volnoti/pull/10.patch";
pkgs/applications/networking/sync/lsyncd/default.nix:19:      url = "https://github.com/axkibe/lsyncd/pull/500/commits/0af99d8d5ba35118e8799684a2d4a8ea4b0c6957.patch";
pkgs/servers/samba/4.x.nix:39:        url = "https://patch-diff.githubusercontent.com/raw/samba-team/samba/pull/107.patch";
pkgs/servers/slimserver/default.nix:14:    url = "https://github.com/Logitech/slimserver/pull/204.patch";
pkgs/development/python-modules/pycaption/default.nix:26:        url = "https://github.com/pbs/pycaption/pull/161.patch";
pkgs/development/python-modules/rocket-errbot/default.nix:14:    url = "https://github.com/errbotio/rocket/pull/1.patch";
pkgs/development/python-modules/grip/default.nix:31:      url = https://github.com/joeyespo/grip/pull/249.patch;
pkgs/development/python-modules/blinkstick/default.nix:18:      url = https://github.com/arvydas/blinkstick-python/pull/54.patch;
pkgs/development/libraries/jemalloc/default.nix:7:    url = "https://patch-diff.githubusercontent.com/raw/jemalloc/jemalloc/pull/1035.patch";
pkgs/development/libraries/czmq/4.x.nix:14:      url = https://patch-diff.githubusercontent.com/raw/zeromq/czmq/pull/1618.patch;
pkgs/development/libraries/bootil/default.nix:23:    url = https://github.com/garrynewman/bootil/pull/22.patch;
pkgs/development/libraries/bootil/default.nix:24:    name = "github-pull-request-22.patch";
pkgs/development/libraries/science/math/planarity/default.nix:28:      url = "https://github.com/graph-algorithms/edge-addition-planarity-suite/pull/3.patch";
pkgs/development/libraries/science/math/lcalc/default.nix:63:    #   url = "https://github.com/dimpase/lcalc/pull/1/commits/0500c67b6aa1f492715591669f6647c8f7a3ea59.patch";
pkgs/development/haskell-modules/configuration-ghc-8.2.x.nix:55:    url = "https://patch-diff.githubusercontent.com/raw/bmillwood/applicative-quoters/pull/7.patch";
pkgs/development/haskell-modules/configuration-ghc-8.2.x.nix:80:          { url = https://github.com/NICTA/coordinate/pull/4.patch;
pkgs/development/haskell-modules/configuration-common.nix:917:          { url = https://github.com/EduardSergeev/monad-memo/pull/4.patch;
pkgs/development/haskell-modules/configuration-common.nix:1103:    url = "https://github.com/guillaume-nargeot/hpc-coveralls/pull/73/commits/344217f513b7adfb9037f73026f5d928be98d07f.patch";
pkgs/development/haskell-modules/configuration-ghc-8.0.x.nix:47:    url = "https://patch-diff.githubusercontent.com/raw/bmillwood/applicative-quoters/pull/7.patch";
pkgs/development/haskell-modules/configuration-halvm-2.4.0.nix:46:    url = "https://patch-diff.githubusercontent.com/raw/bmillwood/applicative-quoters/pull/7.patch";
pkgs/development/compilers/elm/default.nix:97:                  url = "https://github.com/elm/compiler/pull/1784/commits/78d2d8eab310552b1b877a3e90e1e57e7a09ddec.patch";
pkgs/development/tools/nrpl/default.nix:18:      url    = https://patch-diff.githubusercontent.com/raw/wheineman/nrpl/pull/12.patch;
pkgs/tools/misc/youtube-dl/default.nix:30:      url = "https://github.com/rg3/youtube-dl/pull/17464/commits/6d7359775ae4eef1d1213aae81e092467a2c675c.patch";
pkgs/tools/misc/ostree/default.nix:38:      url = https://github.com/ostreedev/ostree/pull/1633.patch;
pkgs/tools/networking/ngrep/default.nix:16:      url = "https://patch-diff.githubusercontent.com/raw/jpr5/ngrep/pull/11.patch";
pkgs/top-level/python-packages.nix:1133:        url = "https://patch-diff.githubusercontent.com/raw/aquynh/capstone/pull/783/commits/23fe9f36622573c747e2bab6119ff245437bf276.patch";
pkgs/top-level/python-packages.nix:7160:        url = "https://github.com/wnielson/markdown-macros/pull/1.patch";
```
### Steps to reproduce

`egrep -rn "github.*pull.*.patch"` from root of this git repo

## Technical details

Eventually those PRs or their branches are going to change or go away. Patches used during builds should be stored directly in this git repo to reduce the likelihood of build failures. Future PRs should be rejected if they include references to transient VCS commits.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/46764
