From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Switch Nixpkgs to using more NetBSD stuff for MUSL
Date: Wed, 06 Jun 2018 02:43:22 +0000
Message-ID: <41320.c394922277@nixpkgs.nixlore.dev>
In-Reply-To: <41320@nixpkgs.nixlore.dev>
References: <41320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41320#issuecomment-394922277
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This has broken all packages that depend on libbsd, and the reason is obvious if you compare the `include` files that they install:
```
# freedesktop libbsd      # netbsd compat
└── bsd                   ├── cdbr.h
    ├── bitstring.h       ├── cdbw.h
    ├── bsd.h             ├── compat_defs.h
    ├── err.h             ├── db.h
    ├── getopt.h          ├── machine
    ├── inttypes.h        │   ├── bswap.h
    ├── libutil.h         │   └── endian.h
    ├── md5.h             ├── md5.h
    ├── netinet           ├── nbtool_config.h
    │   └── ip_icmp.h     ├── netconfig.h
    ├── nlist.h           ├── rmd160.h
    ├── readpassphrase.h  ├── rpc
    ├── stdio.h           │   └── types.h
    ├── stdlib.h          ├── sha1.h
    ├── string.h          ├── sha2.h
    ├── stringlist.h      ├── sys
    ├── sys               │   ├── bswap.h
    │   ├── bitstring.h   │   ├── endian.h
    │   ├── cdefs.h       │   ├── featuretest.h
    │   ├── endian.h      │   ├── queue.h
    │   ├── poll.h        │   └── tree.h
    │   ├── queue.h       ├── tzfile.h
    │   ├── time.h        ├── util.h
    │   └── tree.h        ├── utmpx.h
    ├── timeconv.h        └── vis.h
    ├── unistd.h
    ├── vis.h
    └── wchar.h
```
[acme-client](https://hydra.nixos.org/build/75436483):
```
config.h:21:12: fatal error: bsd/stdlib.h: No such file or directory
```
[hfsprogs](https://hydra.nixos.org/build/75438460):
```
/build/diskdev_cmds-332.25/include/missing.h:9:10: fatal error: bsd/string.h: No such file or directory
```
[radiotray-ng](https://hydra.nixos.org/build/75427147):
```
-- Checking for one of the modules 'libbsd'
CMake Error at /nix/store/5adacq979k95wi13q6fzhdddgxbqnpz0-cmake-3.11.2/share/cmake-3.11/Modules/FindPkgConfig.cmake:640 (message):
  None of the required 'libbsd' found
```
where `radiotray-ng` `CMakeLists.txt` contains
```
if (NOT APPLE)
    pkg_search_module(LIBBSD  REQUIRED libbsd)
endif(NOT APPLE)
```
Clearly nbcompat can not replace libbsd.
